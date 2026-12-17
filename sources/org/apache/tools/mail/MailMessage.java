package org.apache.tools.mail;

import java.io.BufferedOutputStream;
import java.io.IOException;
import java.io.PrintStream;
import java.net.InetAddress;
import java.net.Socket;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Vector;
import java.util.function.BiConsumer;
import kotlin.UByte$$ExternalSyntheticBackport0;
import org.apache.tools.ant.taskdefs.Manifest;

/* JADX INFO: loaded from: classes2.dex */
public class MailMessage {
    public static final String DEFAULT_HOST = "localhost";
    public static final int DEFAULT_PORT = 25;
    private static final int OK_DATA = 354;
    private static final int OK_DOT = 250;
    private static final int OK_FROM = 250;
    private static final int OK_HELO = 250;
    private static final int OK_QUIT = 221;
    private static final int OK_RCPT_1 = 250;
    private static final int OK_RCPT_2 = 251;
    private static final int OK_READY = 220;
    private final Vector<String> cc;
    private String from;
    private final Map<String, String> headers;
    private String host;
    private SmtpResponseReader in;
    private MailPrintStream out;
    private int port;
    private final Vector<String> replyto;
    private Socket socket;
    private final Vector<String> to;

    public MailMessage() throws IOException {
        this("localhost", 25);
    }

    public MailMessage(String str) throws IOException {
        this(str, 25);
    }

    public MailMessage(String str, int i) throws IOException {
        this.port = 25;
        this.replyto = new Vector<>();
        this.to = new Vector<>();
        this.cc = new Vector<>();
        this.headers = new LinkedHashMap();
        this.port = i;
        this.host = str;
        connect();
        sendHelo();
    }

    public void setPort(int i) {
        this.port = i;
    }

    public void from(String str) throws IOException {
        sendFrom(str);
        this.from = str;
    }

    public void replyto(String str) {
        this.replyto.addElement(str);
    }

    public void to(String str) throws IOException {
        sendRcpt(str);
        this.to.addElement(str);
    }

    public void cc(String str) throws IOException {
        sendRcpt(str);
        this.cc.addElement(str);
    }

    public void bcc(String str) throws IOException {
        sendRcpt(str);
    }

    public void setSubject(String str) {
        setHeader("Subject", str);
    }

    public void setHeader(String str, String str2) {
        this.headers.put(str, str2);
    }

    public PrintStream getPrintStream() throws IOException {
        setFromHeader();
        setReplyToHeader();
        setToHeader();
        setCcHeader();
        setHeader("X-Mailer", "org.apache.tools.mail.MailMessage (ant.apache.org)");
        sendData();
        flushHeaders();
        return this.out;
    }

    void setFromHeader() {
        setHeader(Manifest.ATTRIBUTE_FROM, this.from);
    }

    void setReplyToHeader() {
        if (this.replyto.isEmpty()) {
            return;
        }
        setHeader("Reply-To", vectorToList(this.replyto));
    }

    void setToHeader() {
        if (this.to.isEmpty()) {
            return;
        }
        setHeader("To", vectorToList(this.to));
    }

    void setCcHeader() {
        if (this.cc.isEmpty()) {
            return;
        }
        setHeader("Cc", vectorToList(this.cc));
    }

    String vectorToList(Vector<String> vector) {
        return UByte$$ExternalSyntheticBackport0.m(", ", vector);
    }

    void flushHeaders() throws IOException {
        this.headers.forEach(new BiConsumer() { // from class: org.apache.tools.mail.MailMessage$$ExternalSyntheticLambda0
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                this.f$0.m2158lambda$flushHeaders$0$orgapachetoolsmailMailMessage((String) obj, (String) obj2);
            }
        });
        this.out.println();
        this.out.flush();
    }

    /* JADX INFO: renamed from: lambda$flushHeaders$0$org-apache-tools-mail-MailMessage, reason: not valid java name */
    /* synthetic */ void m2158lambda$flushHeaders$0$orgapachetoolsmailMailMessage(String str, String str2) {
        this.out.printf("%s: %s%n", str, str2);
    }

    public void sendAndClose() throws IOException {
        try {
            sendDot();
            sendQuit();
        } finally {
            disconnect();
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0020 A[PHI: r4
      0x0020: PHI (r4v2 int) = (r4v1 int), (r4v3 int) binds: [B:16:0x0027, B:12:0x001e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:8:0x0016 A[PHI: r4
      0x0016: PHI (r4v5 int) = (r4v1 int), (r4v6 int) binds: [B:20:0x002e, B:7:0x0014] A[DONT_GENERATE, DONT_INLINE]] */
    static String sanitizeAddress(String str) {
        int length = str.length();
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        for (int i4 = 0; i4 < length; i4++) {
            char cCharAt = str.charAt(i4);
            if (cCharAt == '(') {
                i3++;
                if (i2 == 0) {
                    i = i4;
                }
            } else if (cCharAt == ')') {
                i3--;
                if (i == 0) {
                    i2 = i4 + 1;
                }
            } else if (i3 == 0 && cCharAt == '<') {
                i2 = i4 + 1;
            } else if (i3 == 0 && cCharAt == '>') {
                i = i4;
            }
        }
        if (i != 0) {
            length = i;
        }
        return str.substring(i2, length);
    }

    void connect() throws IOException {
        this.socket = new Socket(this.host, this.port);
        this.out = new MailPrintStream(new BufferedOutputStream(this.socket.getOutputStream()));
        this.in = new SmtpResponseReader(this.socket.getInputStream());
        getReady();
    }

    void getReady() throws IOException {
        String response = this.in.getResponse();
        if (!isResponseOK(response, new int[]{OK_READY})) {
            throw new IOException("Didn't get introduction from server: " + response);
        }
    }

    void sendHelo() throws IOException {
        send("HELO " + InetAddress.getLocalHost().getCanonicalHostName(), new int[]{250});
    }

    void sendFrom(String str) throws IOException {
        send("MAIL FROM: <" + sanitizeAddress(str) + ">", new int[]{250});
    }

    void sendRcpt(String str) throws IOException {
        send("RCPT TO: <" + sanitizeAddress(str) + ">", new int[]{250, 251});
    }

    void sendData() throws IOException {
        send("DATA", new int[]{OK_DATA});
    }

    void sendDot() throws IOException {
        send("\r\n.", new int[]{250});
    }

    void sendQuit() throws IOException {
        try {
            send("QUIT", new int[]{OK_QUIT});
        } catch (IOException e) {
            throw new ErrorInQuitException(e);
        }
    }

    void send(String str, int[] iArr) throws IOException {
        this.out.rawPrint(str + Manifest.EOL);
        String response = this.in.getResponse();
        if (!isResponseOK(response, iArr)) {
            throw new IOException("Unexpected reply to command: " + str + ": " + response);
        }
    }

    boolean isResponseOK(String str, int[] iArr) {
        for (int i : iArr) {
            if (str.startsWith("" + i)) {
                return true;
            }
        }
        return false;
    }

    void disconnect() throws IOException {
        MailPrintStream mailPrintStream = this.out;
        if (mailPrintStream != null) {
            mailPrintStream.close();
        }
        SmtpResponseReader smtpResponseReader = this.in;
        if (smtpResponseReader != null) {
            try {
                smtpResponseReader.close();
            } catch (IOException unused) {
            }
        }
        Socket socket = this.socket;
        if (socket != null) {
            try {
                socket.close();
            } catch (IOException unused2) {
            }
        }
    }
}
