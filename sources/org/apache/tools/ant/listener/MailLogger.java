package org.apache.tools.ant.listener;

import java.io.IOException;
import java.io.InputStream;
import java.io.PrintStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Paths;
import java.util.Hashtable;
import java.util.Map;
import java.util.Properties;
import java.util.StringTokenizer;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Supplier;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildEvent;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.DefaultLogger;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.taskdefs.email.EmailAddress;
import org.apache.tools.ant.taskdefs.email.Mailer;
import org.apache.tools.ant.taskdefs.email.Message;
import org.apache.tools.ant.util.ClasspathUtils;
import org.apache.tools.ant.util.DateUtils;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.mail.MailMessage;
import org.eclipse.jgit.transport.AmazonS3;
import org.eclipse.jgit.util.HttpSupport;

/* JADX INFO: loaded from: classes2.dex */
public class MailLogger extends DefaultLogger {
    private static final String DEFAULT_MIME_TYPE = "text/plain";
    private StringBuffer buffer = new StringBuffer();

    public static /* synthetic */ Vector $r8$lambda$lPLC6SNumYQw_Y_RjEgi35P9wz8() {
        return new Vector();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // org.apache.tools.ant.DefaultLogger, org.apache.tools.ant.BuildListener
    public void buildFinished(BuildEvent buildEvent) throws Throwable {
        InputStream inputStreamNewInputStream;
        super.buildFinished(buildEvent);
        final Project project = buildEvent.getProject();
        final Hashtable<String, Object> properties = project.getProperties();
        final Properties properties2 = new Properties();
        String str = (String) properties.get("MailLogger.properties.file");
        InputStream inputStream = null;
        Object[] objArr = 0;
        if (str != null) {
            try {
                inputStreamNewInputStream = Files.newInputStream(Paths.get(str, new String[0]), new OpenOption[0]);
                try {
                    properties2.load(inputStreamNewInputStream);
                } catch (IOException unused) {
                } catch (Throwable th) {
                    th = th;
                    inputStream = inputStreamNewInputStream;
                    FileUtils.close(inputStream);
                    throw th;
                }
            } catch (IOException unused2) {
                inputStreamNewInputStream = null;
            } catch (Throwable th2) {
                th = th2;
            }
            FileUtils.close(inputStreamNewInputStream);
        }
        properties2.stringPropertyNames().forEach(new Consumer() { // from class: org.apache.tools.ant.listener.MailLogger$$ExternalSyntheticLambda0
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                String str2 = (String) obj;
                properties.put(str2, project.replaceProperties(properties2.getProperty(str2)));
            }
        });
        boolean z = buildEvent.getException() == null;
        String str2 = z ? "success" : "failure";
        try {
            if (Project.toBoolean(getValue(properties, str2.concat(".notify"), "on"))) {
                Values valuesSubject = new Values().mailhost(getValue(properties, "mailhost", "localhost")).port(Integer.parseInt(getValue(properties, "port", String.valueOf(25)))).user(getValue(properties, "user", "")).password(getValue(properties, AmazonS3.Keys.PASSWORD, "")).ssl(Project.toBoolean(getValue(properties, "ssl", "off"))).starttls(Project.toBoolean(getValue(properties, "starttls.enable", "off"))).from(getValue(properties, "from", null)).replytoList(getValue(properties, "replyto", "")).toList(getValue(properties, str2.concat(".to"), null)).toCcList(getValue(properties, str2.concat(".cc"), "")).toBccList(getValue(properties, str2.concat(".bcc"), "")).mimeType(getValue(properties, "mimeType", "text/plain")).charset(getValue(properties, "charset", "")).body(getValue(properties, str2.concat(".body"), "")).subject(getValue(properties, str2.concat(".subject"), z ? "Build Success" : "Build Failure"));
                if (valuesSubject.user().isEmpty() && valuesSubject.password().isEmpty() && !valuesSubject.ssl() && !valuesSubject.starttls()) {
                    sendMail(valuesSubject, this.buffer.substring(0));
                } else {
                    sendMimeMail(buildEvent.getProject(), valuesSubject, this.buffer.substring(0));
                }
            }
        } catch (Exception e) {
            System.out.println("MailLogger failed to send e-mail!");
            e.printStackTrace(System.err);
        }
    }

    private static class Values {
        private String body;
        private String charset;
        private String from;
        private String mailhost;
        private String mimeType;
        private String password;
        private int port;
        private String replytoList;
        private boolean ssl;
        private boolean starttls;
        private String subject;
        private String toBccList;
        private String toCcList;
        private String toList;
        private String user;

        private Values() {
        }

        public String mailhost() {
            return this.mailhost;
        }

        public Values mailhost(String str) {
            this.mailhost = str;
            return this;
        }

        public int port() {
            return this.port;
        }

        public Values port(int i) {
            this.port = i;
            return this;
        }

        public String user() {
            return this.user;
        }

        public Values user(String str) {
            this.user = str;
            return this;
        }

        public String password() {
            return this.password;
        }

        public Values password(String str) {
            this.password = str;
            return this;
        }

        public boolean ssl() {
            return this.ssl;
        }

        public Values ssl(boolean z) {
            this.ssl = z;
            return this;
        }

        public String from() {
            return this.from;
        }

        public Values from(String str) {
            this.from = str;
            return this;
        }

        public String replytoList() {
            return this.replytoList;
        }

        public Values replytoList(String str) {
            this.replytoList = str;
            return this;
        }

        public String toList() {
            return this.toList;
        }

        public Values toList(String str) {
            this.toList = str;
            return this;
        }

        public String toCcList() {
            return this.toCcList;
        }

        public Values toCcList(String str) {
            this.toCcList = str;
            return this;
        }

        public String toBccList() {
            return this.toBccList;
        }

        public Values toBccList(String str) {
            this.toBccList = str;
            return this;
        }

        public String subject() {
            return this.subject;
        }

        public Values subject(String str) {
            this.subject = str;
            return this;
        }

        public String charset() {
            return this.charset;
        }

        public Values charset(String str) {
            this.charset = str;
            return this;
        }

        public String mimeType() {
            return this.mimeType;
        }

        public Values mimeType(String str) {
            this.mimeType = str;
            return this;
        }

        public String body() {
            return this.body;
        }

        public Values body(String str) {
            this.body = str;
            return this;
        }

        public boolean starttls() {
            return this.starttls;
        }

        public Values starttls(boolean z) {
            this.starttls = z;
            return this;
        }
    }

    @Override // org.apache.tools.ant.DefaultLogger
    protected void log(String str) {
        this.buffer.append(str).append(System.lineSeparator());
    }

    private String getValue(Map<String, Object> map, String str, String str2) {
        String str3 = "MailLogger." + str;
        String str4 = (String) map.get(str3);
        if (str4 != null) {
            str2 = str4;
        }
        if (str2 != null) {
            return str2;
        }
        throw new RuntimeException("Missing required parameter: " + str3);
    }

    private void sendMail(Values values, String str) throws IOException {
        MailMessage mailMessage = new MailMessage(values.mailhost(), values.port());
        mailMessage.setHeader(HttpSupport.HDR_DATE, DateUtils.getDateForHeader());
        mailMessage.from(values.from());
        if (!values.replytoList().isEmpty()) {
            StringTokenizer stringTokenizer = new StringTokenizer(values.replytoList(), ", ", false);
            while (stringTokenizer.hasMoreTokens()) {
                mailMessage.replyto(stringTokenizer.nextToken());
            }
        }
        StringTokenizer stringTokenizer2 = new StringTokenizer(values.toList(), ", ", false);
        while (stringTokenizer2.hasMoreTokens()) {
            mailMessage.to(stringTokenizer2.nextToken());
        }
        mailMessage.setSubject(values.subject());
        if (values.charset().isEmpty()) {
            mailMessage.setHeader("Content-Type", values.mimeType());
        } else {
            mailMessage.setHeader("Content-Type", values.mimeType() + "; charset=\"" + values.charset() + "\"");
        }
        PrintStream printStream = mailMessage.getPrintStream();
        if (!values.body().isEmpty()) {
            str = values.body();
        }
        printStream.println(str);
        mailMessage.sendAndClose();
    }

    private void sendMimeMail(Project project, Values values, String str) {
        try {
            Mailer mailer = (Mailer) ClasspathUtils.newInstance(getMailerImplementation(), MailLogger.class.getClassLoader(), Mailer.class);
            Vector<EmailAddress> vectorSplitEmailAddresses = splitEmailAddresses(values.replytoList());
            mailer.setHost(values.mailhost());
            mailer.setPort(values.port());
            mailer.setUser(values.user());
            mailer.setPassword(values.password());
            mailer.setSSL(values.ssl());
            mailer.setEnableStartTLS(values.starttls());
            if (!values.body().isEmpty()) {
                str = values.body();
            }
            Message message = new Message(str);
            message.setProject(project);
            message.setMimeType(values.mimeType());
            if (!values.charset().isEmpty()) {
                message.setCharset(values.charset());
            }
            mailer.setMessage(message);
            mailer.setFrom(new EmailAddress(values.from()));
            mailer.setReplyToList(vectorSplitEmailAddresses);
            mailer.setToList(splitEmailAddresses(values.toList()));
            mailer.setCcList(splitEmailAddresses(values.toCcList()));
            mailer.setBccList(splitEmailAddresses(values.toBccList()));
            mailer.setFiles(new Vector<>());
            mailer.setSubject(values.subject());
            mailer.setHeaders(new Vector<>());
            mailer.send();
        } catch (BuildException e) {
            logBuildException("Failed to initialise MIME mail: ", e);
        }
    }

    private Vector<EmailAddress> splitEmailAddresses(String str) {
        return (Vector) Stream.of((Object[]) str.split(",")).map(new Function() { // from class: org.apache.tools.ant.listener.MailLogger$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return new EmailAddress((String) obj);
            }
        }).collect(Collectors.toCollection(new Supplier() { // from class: org.apache.tools.ant.listener.MailLogger$$ExternalSyntheticLambda2
            @Override // java.util.function.Supplier
            public final Object get() {
                return MailLogger.$r8$lambda$lPLC6SNumYQw_Y_RjEgi35P9wz8();
            }
        }));
    }

    private String getMailerImplementation() {
        try {
            Class.forName("jakarta.activation.DataHandler");
            Class.forName("jakarta.mail.internet.MimeMessage");
            return "org.apache.tools.ant.taskdefs.email.JakartaMimeMailer";
        } catch (ClassNotFoundException e) {
            logBuildException("Could not find Jakarta MIME mail: ", new BuildException(e));
            try {
                Class.forName("javax.activation.DataHandler");
                Class.forName("javax.mail.internet.MimeMessage");
                return "org.apache.tools.ant.taskdefs.email.MimeMailer";
            } catch (ClassNotFoundException e2) {
                logBuildException("Could not find MIME mail: ", new BuildException(e2));
                return "org.apache.tools.ant.taskdefs.email.Mailer";
            }
        }
    }

    private void logBuildException(String str, BuildException buildException) {
        Throwable cause = buildException.getCause();
        BuildException cause2 = buildException;
        if (cause != null) {
            cause2 = buildException.getCause();
        }
        if (1 <= this.msgOutputLevel) {
            log(str + cause2.getMessage());
        }
    }
}
