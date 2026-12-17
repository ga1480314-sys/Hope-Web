package com.sun.mail.pop3;

import com.sun.mail.auth.Ntlm;
import com.sun.mail.util.ASCIIUtility;
import com.sun.mail.util.BASE64DecoderStream;
import com.sun.mail.util.BASE64EncoderStream;
import com.sun.mail.util.LineInputStream;
import com.sun.mail.util.MailLogger;
import com.sun.mail.util.PropUtil;
import com.sun.mail.util.SharedByteArrayOutputStream;
import com.sun.mail.util.SocketFetcher;
import com.sun.mail.util.TraceInputStream;
import com.sun.mail.util.TraceOutputStream;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.ByteArrayOutputStream;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.io.UnsupportedEncodingException;
import java.net.InetAddress;
import java.net.Socket;
import java.net.SocketException;
import java.net.UnknownHostException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Properties;
import java.util.StringTokenizer;
import java.util.logging.Level;
import javax.net.ssl.SSLSocket;
import kotlin.UByte;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;
import org.apache.commons.lang3.StringUtils;
import org.eclipse.jgit.lib.ConfigConstants;

/* JADX INFO: loaded from: classes.dex */
class Protocol {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final String CRLF = "\r\n";
    private static final int POP3_PORT = 110;
    private static final int SLOP = 128;
    private static char[] digits = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};
    private String apopChallenge;
    private String defaultAuthenticationMechanisms;
    private String host;
    private BufferedReader input;
    private String localHostName;
    private MailLogger logger;
    private boolean noauthdebug;
    private PrintWriter output;
    private boolean pipelining;
    private String prefix;
    private Properties props;
    private Socket socket;
    private TraceInputStream traceInput;
    private MailLogger traceLogger;
    private TraceOutputStream traceOutput;
    private boolean traceSuspended;
    private Map<String, String> capabilities = null;
    private Map<String, Authenticator> authenticators = new HashMap();

    private void batchCommandContinue(String str) {
    }

    private void batchCommandEnd() {
    }

    private void batchCommandStart(String str) {
    }

    private void multilineCommandEnd() {
    }

    private void multilineCommandStart(String str) {
    }

    private void simpleCommandEnd() {
    }

    private void simpleCommandStart(String str) {
    }

    Protocol(String str, int i, MailLogger mailLogger, Properties properties, String str2, boolean z) throws IOException {
        this.apopChallenge = null;
        this.noauthdebug = true;
        this.host = str;
        this.props = properties;
        this.prefix = str2;
        this.logger = mailLogger;
        this.traceLogger = mailLogger.getSubLogger(ConfigConstants.CONFIG_PROTOCOL_SECTION, null);
        this.noauthdebug = !PropUtil.getBooleanProperty(properties, "mail.debug.auth", false);
        boolean boolProp = getBoolProp(properties, str2 + ".apop.enable");
        boolean boolProp2 = getBoolProp(properties, str2 + ".disablecapa");
        i = i == -1 ? 110 : i;
        try {
            if (mailLogger.isLoggable(Level.FINE)) {
                mailLogger.fine("connecting to host \"" + str + "\", port " + i + ", isSSL " + z);
            }
            this.socket = SocketFetcher.getSocket(str, i, properties, str2, z);
            initStreams();
            Response responseSimpleCommand = simpleCommand(null);
            if (!responseSimpleCommand.ok) {
                throw cleanupAndThrow(this.socket, new IOException("Connect failed"));
            }
            if (boolProp && responseSimpleCommand.data != null) {
                int iIndexOf = responseSimpleCommand.data.indexOf(60);
                int iIndexOf2 = responseSimpleCommand.data.indexOf(62, iIndexOf);
                if (iIndexOf != -1 && iIndexOf2 != -1) {
                    this.apopChallenge = responseSimpleCommand.data.substring(iIndexOf, iIndexOf2 + 1);
                }
                mailLogger.log(Level.FINE, "APOP challenge: {0}", this.apopChallenge);
            }
            if (!boolProp2) {
                setCapabilities(capa());
            }
            boolean z2 = hasCapability("PIPELINING") || PropUtil.getBooleanProperty(properties, new StringBuilder().append(str2).append(".pipelining").toString(), false);
            this.pipelining = z2;
            if (z2) {
                mailLogger.config("PIPELINING enabled");
            }
            Authenticator[] authenticatorArr = {new LoginAuthenticator(), new PlainAuthenticator(), new NtlmAuthenticator(), new OAuth2Authenticator()};
            StringBuilder sb = new StringBuilder();
            for (int i2 = 0; i2 < 4; i2++) {
                this.authenticators.put(authenticatorArr[i2].getMechanism(), authenticatorArr[i2]);
                sb.append(authenticatorArr[i2].getMechanism()).append(' ');
            }
            this.defaultAuthenticationMechanisms = sb.toString();
        } catch (IOException e) {
            throw cleanupAndThrow(this.socket, e);
        }
    }

    private static IOException cleanupAndThrow(Socket socket, IOException iOException) {
        try {
            socket.close();
        } catch (Throwable th) {
            if (isRecoverable(th)) {
                iOException.addSuppressed(th);
            } else {
                th.addSuppressed(iOException);
                if (th instanceof Error) {
                    throw ((Error) th);
                }
                if (th instanceof RuntimeException) {
                    throw ((RuntimeException) th);
                }
                throw new RuntimeException("unexpected exception", th);
            }
        }
        return iOException;
    }

    private static boolean isRecoverable(Throwable th) {
        return (th instanceof Exception) || (th instanceof LinkageError);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final synchronized boolean getBoolProp(Properties properties, String str) {
        boolean booleanProperty;
        booleanProperty = PropUtil.getBooleanProperty(properties, str, false);
        if (this.logger.isLoggable(Level.CONFIG)) {
            this.logger.config(str + ": " + booleanProperty);
        }
        return booleanProperty;
    }

    private void initStreams() throws IOException {
        boolean booleanProperty = PropUtil.getBooleanProperty(this.props, "mail.debug.quote", false);
        TraceInputStream traceInputStream = new TraceInputStream(this.socket.getInputStream(), this.traceLogger);
        this.traceInput = traceInputStream;
        traceInputStream.setQuote(booleanProperty);
        TraceOutputStream traceOutputStream = new TraceOutputStream(this.socket.getOutputStream(), this.traceLogger);
        this.traceOutput = traceOutputStream;
        traceOutputStream.setQuote(booleanProperty);
        this.input = new BufferedReader(new InputStreamReader(this.traceInput, "iso-8859-1"));
        this.output = new PrintWriter(new BufferedWriter(new OutputStreamWriter(this.traceOutput, "iso-8859-1")));
    }

    protected void finalize() throws Throwable {
        try {
            if (this.socket != null) {
                quit();
            }
        } finally {
            super.finalize();
        }
    }

    synchronized void setCapabilities(InputStream inputStream) {
        BufferedReader bufferedReader = null;
        if (inputStream == null) {
            this.capabilities = null;
            return;
        }
        this.capabilities = new HashMap(10);
        try {
            bufferedReader = new BufferedReader(new InputStreamReader(inputStream, "us-ascii"));
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    int iIndexOf = line.indexOf(32);
                    this.capabilities.put((iIndexOf > 0 ? line.substring(0, iIndexOf) : line).toUpperCase(Locale.ENGLISH), line);
                } catch (IOException unused) {
                } catch (Throwable th) {
                    try {
                        inputStream.close();
                    } catch (IOException unused2) {
                    }
                    throw th;
                }
            }
        } catch (UnsupportedEncodingException unused3) {
        }
        inputStream.close();
        try {
            inputStream.close();
        } catch (IOException unused4) {
        }
    }

    synchronized boolean hasCapability(String str) {
        Map<String, String> map;
        map = this.capabilities;
        return map != null && map.containsKey(str.toUpperCase(Locale.ENGLISH));
    }

    synchronized Map<String, String> getCapabilities() {
        return this.capabilities;
    }

    boolean supportsMechanism(String str) {
        return this.authenticators.containsKey(str.toUpperCase(Locale.ENGLISH));
    }

    String getDefaultMechanisms() {
        return this.defaultAuthenticationMechanisms;
    }

    boolean isMechanismEnabled(String str) {
        Authenticator authenticator = this.authenticators.get(str.toUpperCase(Locale.ENGLISH));
        return authenticator != null && authenticator.enabled();
    }

    synchronized String authenticate(String str, String str2, String str3, String str4, String str5) {
        Authenticator authenticator = this.authenticators.get(str.toUpperCase(Locale.ENGLISH));
        if (authenticator == null) {
            return "No such authentication mechanism: " + str;
        }
        try {
            if (authenticator.authenticate(str2, str3, str4, str5)) {
                return null;
            }
            return "login failed";
        } catch (IOException e) {
            return e.getMessage();
        }
    }

    synchronized boolean supportsAuthentication(String str) {
        if (str.equals("LOGIN")) {
            return true;
        }
        Map<String, String> map = this.capabilities;
        if (map == null) {
            return false;
        }
        String str2 = map.get("SASL");
        if (str2 == null) {
            return false;
        }
        StringTokenizer stringTokenizer = new StringTokenizer(str2);
        while (true) {
            if (!stringTokenizer.hasMoreTokens()) {
                return false;
            }
            if (stringTokenizer.nextToken().equalsIgnoreCase(str)) {
                return true;
            }
        }
    }

    synchronized String login(String str, String str2) throws IOException {
        Response responseSimpleCommand;
        boolean z = this.pipelining && (this.socket instanceof SSLSocket);
        try {
            if (this.noauthdebug && isTracing()) {
                this.logger.fine("authentication command trace suppressed");
                suspendTracing();
            }
            String digest = this.apopChallenge != null ? getDigest(str2) : null;
            if (this.apopChallenge != null && digest != null) {
                responseSimpleCommand = simpleCommand("APOP " + str + StringUtils.SPACE + digest);
            } else if (z) {
                String str3 = "USER " + str;
                batchCommandStart(str3);
                issueCommand(str3);
                String str4 = "PASS " + str2;
                batchCommandContinue(str4);
                issueCommand(str4);
                Response response = readResponse();
                if (!response.ok) {
                    String str5 = response.data != null ? response.data : "USER command failed";
                    readResponse();
                    batchCommandEnd();
                    resumeTracing();
                    return str5;
                }
                responseSimpleCommand = readResponse();
                batchCommandEnd();
            } else {
                Response responseSimpleCommand2 = simpleCommand("USER " + str);
                if (!responseSimpleCommand2.ok) {
                    String str6 = responseSimpleCommand2.data != null ? responseSimpleCommand2.data : "USER command failed";
                    resumeTracing();
                    return str6;
                }
                responseSimpleCommand = simpleCommand("PASS " + str2);
            }
            if (this.noauthdebug && isTracing()) {
                this.logger.log(Level.FINE, "authentication command {0}", responseSimpleCommand.ok ? "succeeded" : "failed");
            }
            if (responseSimpleCommand.ok) {
                resumeTracing();
                return null;
            }
            String str7 = responseSimpleCommand.data != null ? responseSimpleCommand.data : "login failed";
            resumeTracing();
            return str7;
        } catch (Throwable th) {
            resumeTracing();
            throw th;
        }
    }

    private String getDigest(String str) {
        try {
            return toHex(MessageDigest.getInstance(MessageDigestAlgorithms.MD5).digest((this.apopChallenge + str).getBytes("iso-8859-1")));
        } catch (UnsupportedEncodingException | NoSuchAlgorithmException unused) {
            return null;
        }
    }

    private abstract class Authenticator {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private final boolean enabled;
        private final String mech;
        protected Response resp;

        abstract void doAuth(String str, String str2, String str3, String str4) throws IOException;

        String getInitialResponse(String str, String str2, String str3, String str4) throws IOException {
            return null;
        }

        Authenticator(Protocol protocol, String str) {
            this(str, true);
        }

        Authenticator(String str, boolean z) {
            this.mech = str.toUpperCase(Locale.ENGLISH);
            this.enabled = z;
        }

        String getMechanism() {
            return this.mech;
        }

        boolean enabled() {
            return this.enabled;
        }

        protected void runAuthenticationCommand(String str, String str2) throws IOException {
            if (Protocol.this.logger.isLoggable(Level.FINE)) {
                Protocol.this.logger.fine(str + " using one line authentication format");
            }
            if (str2 == null) {
                this.resp = Protocol.this.simpleCommand(str);
                return;
            }
            Protocol protocol = Protocol.this;
            StringBuilder sbAppend = new StringBuilder().append(str).append(StringUtils.SPACE);
            if (str2.length() == 0) {
                str2 = "=";
            }
            this.resp = protocol.simpleCommand(sbAppend.append(str2).toString());
        }

        boolean authenticate(String str, String str2, String str3, String str4) throws IOException {
            try {
                try {
                    try {
                        String initialResponse = getInitialResponse(str, str2, str3, str4);
                        if (Protocol.this.noauthdebug && Protocol.this.isTracing()) {
                            Protocol.this.logger.fine("AUTH " + this.mech + " command trace suppressed");
                            Protocol.this.suspendTracing();
                        }
                        runAuthenticationCommand("AUTH " + this.mech, initialResponse);
                        if (this.resp.cont) {
                            doAuth(str, str2, str3, str4);
                        }
                        if (Protocol.this.noauthdebug && Protocol.this.isTracing()) {
                            Protocol.this.logger.fine("AUTH " + this.mech + StringUtils.SPACE + (this.resp.ok ? "succeeded" : "failed"));
                        }
                        Protocol.this.resumeTracing();
                        if (this.resp.ok) {
                            return true;
                        }
                        Protocol.this.close();
                        throw new EOFException(this.resp.data != null ? this.resp.data : "authentication failed");
                    } catch (Throwable th) {
                        Protocol.this.logger.log(Level.FINE, "AUTH " + this.mech + " failed", (Throwable) th);
                        if (Protocol.this.noauthdebug && Protocol.this.isTracing()) {
                            Protocol.this.logger.fine("AUTH " + this.mech + StringUtils.SPACE + (this.resp.ok ? "succeeded" : "failed"));
                        }
                        Protocol.this.resumeTracing();
                        if (this.resp.ok) {
                            return true;
                        }
                        Protocol.this.close();
                        if (th instanceof Error) {
                            throw th;
                        }
                        if (!(th instanceof Exception)) {
                            throw new EOFException(this.resp.data != null ? this.resp.data : "authentication failed");
                        }
                        EOFException eOFException = new EOFException(this.resp.data != null ? this.resp.data : "authentication failed");
                        eOFException.initCause(th);
                        throw eOFException;
                    }
                } catch (IOException e) {
                    Protocol.this.logger.log(Level.FINE, "AUTH " + this.mech + " failed", (Throwable) e);
                    if (Protocol.this.noauthdebug && Protocol.this.isTracing()) {
                        Protocol.this.logger.fine("AUTH " + this.mech + StringUtils.SPACE + (this.resp.ok ? "succeeded" : "failed"));
                    }
                    Protocol.this.resumeTracing();
                    if (this.resp.ok) {
                        return true;
                    }
                    Protocol.this.close();
                    throw new EOFException(this.resp.data != null ? this.resp.data : "authentication failed");
                }
            } catch (Throwable th2) {
                if (Protocol.this.noauthdebug && Protocol.this.isTracing()) {
                    Protocol.this.logger.fine("AUTH " + this.mech + StringUtils.SPACE + (this.resp.ok ? "succeeded" : "failed"));
                }
                Protocol.this.resumeTracing();
                if (this.resp.ok) {
                    throw th2;
                }
                Protocol.this.close();
                throw new EOFException(this.resp.data != null ? this.resp.data : "authentication failed");
            }
        }
    }

    private class LoginAuthenticator extends Authenticator {
        LoginAuthenticator() {
            super(Protocol.this, "LOGIN");
        }

        @Override // com.sun.mail.pop3.Protocol.Authenticator
        boolean authenticate(String str, String str2, String str3, String str4) throws IOException {
            String strLogin = Protocol.this.login(str3, str4);
            if (strLogin == null) {
                return true;
            }
            throw new EOFException(strLogin);
        }

        @Override // com.sun.mail.pop3.Protocol.Authenticator
        void doAuth(String str, String str2, String str3, String str4) throws IOException {
            throw new EOFException("LOGIN asked for more");
        }
    }

    private class PlainAuthenticator extends Authenticator {
        PlainAuthenticator() {
            super(Protocol.this, "PLAIN");
        }

        @Override // com.sun.mail.pop3.Protocol.Authenticator
        String getInitialResponse(String str, String str2, String str3, String str4) throws IOException {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            BASE64EncoderStream bASE64EncoderStream = new BASE64EncoderStream(byteArrayOutputStream, Integer.MAX_VALUE);
            if (str2 != null) {
                bASE64EncoderStream.write(str2.getBytes(StandardCharsets.UTF_8));
            }
            bASE64EncoderStream.write(0);
            bASE64EncoderStream.write(str3.getBytes(StandardCharsets.UTF_8));
            bASE64EncoderStream.write(0);
            bASE64EncoderStream.write(str4.getBytes(StandardCharsets.UTF_8));
            bASE64EncoderStream.flush();
            return ASCIIUtility.toString(byteArrayOutputStream.toByteArray());
        }

        @Override // com.sun.mail.pop3.Protocol.Authenticator
        void doAuth(String str, String str2, String str3, String str4) throws IOException {
            throw new EOFException("PLAIN asked for more");
        }
    }

    private class NtlmAuthenticator extends Authenticator {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        private Ntlm ntlm;

        NtlmAuthenticator() {
            super(Protocol.this, "NTLM");
        }

        @Override // com.sun.mail.pop3.Protocol.Authenticator
        String getInitialResponse(String str, String str2, String str3, String str4) throws IOException {
            this.ntlm = new Ntlm(Protocol.this.props.getProperty(Protocol.this.prefix + ".auth.ntlm.domain"), Protocol.this.getLocalHost(), str3, str4, Protocol.this.logger);
            return this.ntlm.generateType1Msg(PropUtil.getIntProperty(Protocol.this.props, Protocol.this.prefix + ".auth.ntlm.flags", 0), PropUtil.getBooleanProperty(Protocol.this.props, Protocol.this.prefix + ".auth.ntlm.v2", true));
        }

        @Override // com.sun.mail.pop3.Protocol.Authenticator
        void doAuth(String str, String str2, String str3, String str4) throws IOException {
            this.resp = Protocol.this.simpleCommand(this.ntlm.generateType3Msg(this.resp.data.substring(4).trim()));
        }
    }

    private class OAuth2Authenticator extends Authenticator {
        OAuth2Authenticator() {
            super("XOAUTH2", false);
        }

        @Override // com.sun.mail.pop3.Protocol.Authenticator
        String getInitialResponse(String str, String str2, String str3, String str4) throws IOException {
            return ASCIIUtility.toString(BASE64EncoderStream.encode(("user=" + str3 + "\u0001auth=Bearer " + str4 + "\u0001\u0001").getBytes(StandardCharsets.UTF_8)));
        }

        @Override // com.sun.mail.pop3.Protocol.Authenticator
        protected void runAuthenticationCommand(String str, String str2) throws IOException {
            Protocol protocol = Protocol.this;
            if (Boolean.valueOf(protocol.getBoolProp(protocol.props, Protocol.this.prefix + ".auth.xoauth2.two.line.authentication.format")).booleanValue()) {
                if (Protocol.this.logger.isLoggable(Level.FINE)) {
                    Protocol.this.logger.fine(str + " using two line authentication format");
                }
                Protocol protocol2 = Protocol.this;
                if (str2.length() == 0) {
                    str2 = "=";
                }
                this.resp = protocol2.twoLinesCommand(str, str2);
                return;
            }
            super.runAuthenticationCommand(str, str2);
        }

        @Override // com.sun.mail.pop3.Protocol.Authenticator
        void doAuth(String str, String str2, String str3, String str4) throws IOException {
            throw new EOFException("OAUTH2 authentication failed: ".concat(this.resp.data != null ? new String(BASE64DecoderStream.decode(this.resp.data.getBytes(StandardCharsets.UTF_8)), StandardCharsets.UTF_8) : ""));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized String getLocalHost() {
        Socket socket;
        try {
            String str = this.localHostName;
            if (str == null || str.length() == 0) {
                InetAddress localHost = InetAddress.getLocalHost();
                String canonicalHostName = localHost.getCanonicalHostName();
                this.localHostName = canonicalHostName;
                if (canonicalHostName == null) {
                    this.localHostName = "[" + localHost.getHostAddress() + "]";
                }
            }
        } catch (UnknownHostException unused) {
        }
        String str2 = this.localHostName;
        if ((str2 == null || str2.length() <= 0) && (socket = this.socket) != null && socket.isBound()) {
            InetAddress localAddress = this.socket.getLocalAddress();
            String canonicalHostName2 = localAddress.getCanonicalHostName();
            this.localHostName = canonicalHostName2;
            if (canonicalHostName2 == null) {
                this.localHostName = "[" + localAddress.getHostAddress() + "]";
            }
        }
        return this.localHostName;
    }

    private static String toHex(byte[] bArr) {
        char[] cArr = new char[bArr.length * 2];
        int i = 0;
        for (byte b : bArr) {
            int i2 = b & UByte.MAX_VALUE;
            int i3 = i + 1;
            char[] cArr2 = digits;
            cArr[i] = cArr2[i2 >> 4];
            i = i3 + 1;
            cArr[i3] = cArr2[i2 & 15];
        }
        return new String(cArr);
    }

    synchronized boolean quit() throws IOException {
        boolean z;
        try {
            z = simpleCommand("QUIT").ok;
            close();
        } catch (Throwable th) {
            close();
            throw th;
        }
        return z;
    }

    /* JADX WARN: Multi-variable type inference failed */
    void close() {
        try {
            Socket socket = this.socket;
            if (socket != null) {
                socket.close();
            }
        } catch (IOException unused) {
        } finally {
            this.socket = null;
            this.input = null;
            this.output = null;
        }
    }

    synchronized Status stat() throws IOException {
        Status status;
        Response responseSimpleCommand = simpleCommand("STAT");
        status = new Status();
        if (!responseSimpleCommand.ok) {
            throw new IOException("STAT command failed: " + responseSimpleCommand.data);
        }
        if (responseSimpleCommand.data != null) {
            try {
                StringTokenizer stringTokenizer = new StringTokenizer(responseSimpleCommand.data);
                status.total = Integer.parseInt(stringTokenizer.nextToken());
                status.size = Integer.parseInt(stringTokenizer.nextToken());
            } catch (RuntimeException unused) {
            }
        }
        return status;
    }

    synchronized int list(int i) throws IOException {
        int i2;
        Response responseSimpleCommand = simpleCommand("LIST " + i);
        if (!responseSimpleCommand.ok || responseSimpleCommand.data == null) {
            i2 = -1;
        } else {
            try {
                StringTokenizer stringTokenizer = new StringTokenizer(responseSimpleCommand.data);
                stringTokenizer.nextToken();
                i2 = Integer.parseInt(stringTokenizer.nextToken());
            } catch (RuntimeException unused) {
                i2 = -1;
            }
        }
        return i2;
    }

    synchronized InputStream list() throws IOException {
        return multilineCommand("LIST", 128).bytes;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0019  */
    synchronized InputStream retr(int i, int i2) throws IOException {
        boolean z;
        Response response;
        if (i2 == 0) {
            try {
                if (this.pipelining) {
                    z = true;
                } else {
                    z = false;
                }
            } catch (Throwable th) {
                throw th;
            }
        } else {
            z = false;
        }
        if (z) {
            String str = "LIST " + i;
            batchCommandStart(str);
            issueCommand(str);
            String str2 = "RETR " + i;
            batchCommandContinue(str2);
            issueCommand(str2);
            Response response2 = readResponse();
            if (response2.ok && response2.data != null) {
                try {
                    StringTokenizer stringTokenizer = new StringTokenizer(response2.data);
                    stringTokenizer.nextToken();
                    int i3 = Integer.parseInt(stringTokenizer.nextToken());
                    if (i3 > 1073741824 || i3 < 0) {
                        i2 = 0;
                    } else {
                        try {
                            if (this.logger.isLoggable(Level.FINE)) {
                                this.logger.fine("pipeline message size " + i3);
                            }
                            i3 += 128;
                        } catch (RuntimeException unused) {
                        }
                        i2 = i3;
                    }
                } catch (RuntimeException unused2) {
                }
            }
            response = readResponse();
            if (response.ok) {
                response.bytes = readMultilineResponse(i2 + 128);
            }
            batchCommandEnd();
        } else {
            String str3 = "RETR " + i;
            multilineCommandStart(str3);
            issueCommand(str3);
            response = readResponse();
            if (!response.ok) {
                multilineCommandEnd();
                return null;
            }
            if (i2 <= 0 && response.data != null) {
                try {
                    StringTokenizer stringTokenizer2 = new StringTokenizer(response.data);
                    String strNextToken = stringTokenizer2.nextToken();
                    if (stringTokenizer2.nextToken().equals("octets")) {
                        i2 = Integer.parseInt(strNextToken);
                        if (i2 > 1073741824 || i2 < 0) {
                            i2 = 0;
                        } else {
                            if (this.logger.isLoggable(Level.FINE)) {
                                this.logger.fine("guessing message size: " + i2);
                            }
                            i2 += 128;
                        }
                    }
                } catch (RuntimeException unused3) {
                }
            }
            response.bytes = readMultilineResponse(i2);
            multilineCommandEnd();
        }
        if (response.ok && i2 > 0 && this.logger.isLoggable(Level.FINE)) {
            this.logger.fine("got message size " + response.bytes.available());
        }
        return response.bytes;
    }

    synchronized boolean retr(int i, OutputStream outputStream) throws IOException {
        int i2;
        String str = "RETR " + i;
        multilineCommandStart(str);
        issueCommand(str);
        if (!readResponse().ok) {
            multilineCommandEnd();
            return false;
        }
        Throwable e = null;
        int i3 = 10;
        while (true) {
            try {
                i2 = this.input.read();
                if (i2 < 0) {
                    break;
                }
                if (i3 == 10 && i2 == 46) {
                    i3 = this.input.read();
                    if (i3 == 13) {
                        i2 = this.input.read();
                        break;
                    }
                } else {
                    i3 = i2;
                }
                if (e == null) {
                    try {
                        outputStream.write(i3);
                    } catch (IOException e2) {
                        e = e2;
                        this.logger.log(Level.FINE, "exception while streaming", e);
                    } catch (RuntimeException e3) {
                        e = e3;
                        this.logger.log(Level.FINE, "exception while streaming", e);
                    }
                }
            } catch (InterruptedIOException e4) {
                try {
                    this.socket.close();
                } catch (IOException unused) {
                }
                throw e4;
            }
        }
        if (i2 < 0) {
            throw new EOFException("EOF on socket");
        }
        if (e != null) {
            if (e instanceof IOException) {
                throw ((IOException) e);
            }
            if (e instanceof RuntimeException) {
                throw ((RuntimeException) e);
            }
        }
        multilineCommandEnd();
        return true;
    }

    synchronized InputStream top(int i, int i2) throws IOException {
        return multilineCommand("TOP " + i + StringUtils.SPACE + i2, 0).bytes;
    }

    synchronized boolean dele(int i) throws IOException {
        return simpleCommand("DELE " + i).ok;
    }

    synchronized String uidl(int i) throws IOException {
        Response responseSimpleCommand = simpleCommand("UIDL " + i);
        if (!responseSimpleCommand.ok) {
            return null;
        }
        int iIndexOf = responseSimpleCommand.data.indexOf(32);
        if (iIndexOf <= 0) {
            return null;
        }
        return responseSimpleCommand.data.substring(iIndexOf + 1);
    }

    synchronized boolean uidl(String[] strArr) throws IOException {
        int i;
        Response responseMultilineCommand = multilineCommand("UIDL", strArr.length * 15);
        if (!responseMultilineCommand.ok) {
            return false;
        }
        LineInputStream lineInputStream = new LineInputStream(responseMultilineCommand.bytes);
        while (true) {
            String line = lineInputStream.readLine();
            if (line != null) {
                int iIndexOf = line.indexOf(32);
                if (iIndexOf >= 1 && iIndexOf < line.length() && (i = Integer.parseInt(line.substring(0, iIndexOf))) > 0 && i <= strArr.length) {
                    strArr[i - 1] = line.substring(iIndexOf + 1);
                }
            } else {
                try {
                    break;
                } catch (IOException unused) {
                }
            }
        }
        responseMultilineCommand.bytes.close();
        return true;
    }

    synchronized boolean noop() throws IOException {
        return simpleCommand("NOOP").ok;
    }

    synchronized boolean rset() throws IOException {
        return simpleCommand("RSET").ok;
    }

    synchronized boolean stls() throws IOException {
        if (this.socket instanceof SSLSocket) {
            return true;
        }
        Response responseSimpleCommand = simpleCommand("STLS");
        if (responseSimpleCommand.ok) {
            try {
                this.socket = SocketFetcher.startTLS(this.socket, this.host, this.props, this.prefix);
                initStreams();
            } catch (IOException e) {
                try {
                    this.socket.close();
                    this.socket = null;
                    this.input = null;
                    this.output = null;
                    IOException iOException = new IOException("Could not convert socket to TLS");
                    iOException.initCause(e);
                    throw iOException;
                } catch (Throwable th) {
                    this.socket = null;
                    this.input = null;
                    this.output = null;
                    throw th;
                }
            }
        }
        return responseSimpleCommand.ok;
    }

    synchronized boolean isSSL() {
        return this.socket instanceof SSLSocket;
    }

    synchronized InputStream capa() throws IOException {
        Response responseMultilineCommand = multilineCommand("CAPA", 128);
        if (!responseMultilineCommand.ok) {
            return null;
        }
        return responseMultilineCommand.bytes;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Response simpleCommand(String str) throws IOException {
        simpleCommandStart(str);
        issueCommand(str);
        Response response = readResponse();
        simpleCommandEnd();
        return response;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Response twoLinesCommand(String str, String str2) throws IOException {
        String str3 = str + StringUtils.SPACE + str2;
        batchCommandStart(str3);
        simpleCommand(str);
        batchCommandContinue(str3);
        Response responseSimpleCommand = simpleCommand(str2);
        batchCommandEnd();
        return responseSimpleCommand;
    }

    private void issueCommand(String str) throws IOException {
        if (this.socket == null) {
            throw new IOException("Folder is closed");
        }
        if (str != null) {
            this.output.print(str + "\r\n");
            this.output.flush();
        }
    }

    private Response readResponse() throws IOException {
        try {
            String line = this.input.readLine();
            if (line == null) {
                this.traceLogger.finest("<EOF>");
                throw new EOFException("EOF on socket");
            }
            Response response = new Response();
            if (line.startsWith("+OK")) {
                response.ok = true;
            } else if (line.startsWith("+ ")) {
                response.ok = true;
                response.cont = true;
            } else if (line.startsWith("-ERR")) {
                response.ok = false;
            } else {
                throw new IOException("Unexpected response: " + line);
            }
            int iIndexOf = line.indexOf(32);
            if (iIndexOf >= 0) {
                response.data = line.substring(iIndexOf + 1);
            }
            return response;
        } catch (InterruptedIOException e) {
            try {
                this.socket.close();
            } catch (IOException unused) {
            }
            throw new EOFException(e.getMessage());
        } catch (SocketException e2) {
            try {
                this.socket.close();
            } catch (IOException unused2) {
            }
            throw new EOFException(e2.getMessage());
        }
    }

    private Response multilineCommand(String str, int i) throws IOException {
        multilineCommandStart(str);
        issueCommand(str);
        Response response = readResponse();
        if (!response.ok) {
            multilineCommandEnd();
            return response;
        }
        response.bytes = readMultilineResponse(i);
        multilineCommandEnd();
        return response;
    }

    private InputStream readMultilineResponse(int i) throws IOException {
        int i2;
        SharedByteArrayOutputStream sharedByteArrayOutputStream = new SharedByteArrayOutputStream(i);
        int i3 = 10;
        while (true) {
            try {
                i2 = this.input.read();
                if (i2 < 0) {
                    break;
                }
                if (i3 == 10 && i2 == 46) {
                    i3 = this.input.read();
                    if (i3 == 13) {
                        i2 = this.input.read();
                        break;
                    }
                } else {
                    i3 = i2;
                }
                sharedByteArrayOutputStream.write(i3);
            } catch (InterruptedIOException e) {
                try {
                    this.socket.close();
                } catch (IOException unused) {
                }
                throw e;
            }
        }
        if (i2 < 0) {
            throw new EOFException("EOF on socket");
        }
        return sharedByteArrayOutputStream.toStream();
    }

    protected boolean isTracing() {
        return this.traceLogger.isLoggable(Level.FINEST);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void suspendTracing() {
        if (this.traceLogger.isLoggable(Level.FINEST)) {
            this.traceInput.setTrace(false);
            this.traceOutput.setTrace(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void resumeTracing() {
        if (this.traceLogger.isLoggable(Level.FINEST)) {
            this.traceInput.setTrace(true);
            this.traceOutput.setTrace(true);
        }
    }
}
