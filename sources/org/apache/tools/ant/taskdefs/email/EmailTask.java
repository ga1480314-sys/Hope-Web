package org.apache.tools.ant.taskdefs.email;

import com.umeng.analytics.pro.bh;
import java.io.File;
import java.util.Iterator;
import java.util.StringTokenizer;
import java.util.Vector;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.util.ClasspathUtils;

/* JADX INFO: loaded from: classes2.dex */
public class EmailTask extends Task {
    public static final String AUTO = "auto";
    public static final String MIME = "mime";
    public static final String PLAIN = "plain";
    private static final int SMTP_PORT = 25;
    public static final String UU = "uu";
    private String messageFileInputEncoding;
    private String encoding = "auto";
    private String host = "localhost";
    private Integer port = null;
    private String subject = null;
    private Message message = null;
    private boolean failOnError = true;
    private boolean includeFileNames = false;
    private String messageMimeType = null;
    private EmailAddress from = null;
    private Vector<EmailAddress> replyToList = new Vector<>();
    private Vector<EmailAddress> toList = new Vector<>();
    private Vector<EmailAddress> ccList = new Vector<>();
    private Vector<EmailAddress> bccList = new Vector<>();
    private Vector<Header> headers = new Vector<>();
    private Path attachments = null;
    private String charset = null;
    private String user = null;
    private String password = null;
    private boolean ssl = false;
    private boolean starttls = false;
    private boolean ignoreInvalidRecipients = false;

    public static class Encoding extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"auto", EmailTask.MIME, EmailTask.UU, EmailTask.PLAIN};
        }
    }

    public void setUser(String str) {
        this.user = str;
    }

    public void setPassword(String str) {
        this.password = str;
    }

    public void setSSL(boolean z) {
        this.ssl = z;
    }

    public void setEnableStartTLS(boolean z) {
        this.starttls = z;
    }

    public void setEncoding(Encoding encoding) {
        this.encoding = encoding.getValue();
    }

    public void setMailport(int i) {
        this.port = Integer.valueOf(i);
    }

    public void setMailhost(String str) {
        this.host = str;
    }

    public void setSubject(String str) {
        this.subject = str;
    }

    public void setMessage(String str) {
        if (this.message != null) {
            throw new BuildException("Only one message can be sent in an email");
        }
        Message message = new Message(str);
        this.message = message;
        message.setProject(getProject());
    }

    public void setMessageFile(File file) {
        if (this.message != null) {
            throw new BuildException("Only one message can be sent in an email");
        }
        Message message = new Message(file);
        this.message = message;
        message.setProject(getProject());
    }

    public void setMessageMimeType(String str) {
        this.messageMimeType = str;
    }

    public void addMessage(Message message) throws BuildException {
        if (this.message != null) {
            throw new BuildException("Only one message can be sent in an email");
        }
        this.message = message;
    }

    public void addFrom(EmailAddress emailAddress) {
        if (this.from != null) {
            throw new BuildException("Emails can only be from one address");
        }
        this.from = emailAddress;
    }

    public void setFrom(String str) {
        if (this.from != null) {
            throw new BuildException("Emails can only be from one address");
        }
        this.from = new EmailAddress(str);
    }

    public void addReplyTo(EmailAddress emailAddress) {
        this.replyToList.add(emailAddress);
    }

    public void setReplyTo(String str) {
        this.replyToList.add(new EmailAddress(str));
    }

    public void addTo(EmailAddress emailAddress) {
        this.toList.add(emailAddress);
    }

    public void setToList(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            this.toList.add(new EmailAddress(stringTokenizer.nextToken()));
        }
    }

    public void addCc(EmailAddress emailAddress) {
        this.ccList.add(emailAddress);
    }

    public void setCcList(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            this.ccList.add(new EmailAddress(stringTokenizer.nextToken()));
        }
    }

    public void addBcc(EmailAddress emailAddress) {
        this.bccList.add(emailAddress);
    }

    public void setBccList(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        while (stringTokenizer.hasMoreTokens()) {
            this.bccList.add(new EmailAddress(stringTokenizer.nextToken()));
        }
    }

    public void setFailOnError(boolean z) {
        this.failOnError = z;
    }

    public void setFiles(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ", ");
        while (stringTokenizer.hasMoreTokens()) {
            createAttachments().add(new FileResource(getProject().resolveFile(stringTokenizer.nextToken())));
        }
    }

    public void addFileset(FileSet fileSet) {
        createAttachments().add(fileSet);
    }

    public Path createAttachments() {
        if (this.attachments == null) {
            this.attachments = new Path(getProject());
        }
        return this.attachments.createPath();
    }

    public Header createHeader() {
        Header header = new Header();
        this.headers.add(header);
        return header;
    }

    public void setIncludefilenames(boolean z) {
        this.includeFileNames = z;
    }

    public boolean getIncludeFileNames() {
        return this.includeFileNames;
    }

    public void setIgnoreInvalidRecipients(boolean z) {
        this.ignoreInvalidRecipients = z;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() {
        boolean z;
        BuildException e;
        Mailer mailer;
        BuildException e2;
        Mailer mailer2;
        Message message = this.message;
        try {
            try {
                try {
                    Mailer plainMailer = null;
                    if (MIME.equals(this.encoding) || "auto".equals(this.encoding)) {
                        try {
                            mailer = (Mailer) ClasspathUtils.newInstance(getMailerImplementation(), EmailTask.class.getClassLoader(), Mailer.class);
                            try {
                                log("Using MIME mail", 3);
                                z = true;
                            } catch (BuildException e3) {
                                e = e3;
                                z = true;
                                logBuildException("Failed to initialise MIME mail: ", e);
                            }
                        } catch (BuildException e4) {
                            z = false;
                            e = e4;
                            mailer = null;
                        }
                        plainMailer = mailer;
                    } else {
                        z = false;
                    }
                    if (!z && ((this.user != null || this.password != null) && (UU.equals(this.encoding) || PLAIN.equals(this.encoding)))) {
                        throw new BuildException("SMTP auth only possible with MIME mail");
                    }
                    if (!z && ((this.ssl || this.starttls) && (UU.equals(this.encoding) || PLAIN.equals(this.encoding)))) {
                        throw new BuildException("SSL and STARTTLS only possible with MIME mail");
                    }
                    if (UU.equals(this.encoding) || ("auto".equals(this.encoding) && !z)) {
                        try {
                            mailer2 = (Mailer) ClasspathUtils.newInstance("org.apache.tools.ant.taskdefs.email.UUMailer", EmailTask.class.getClassLoader(), Mailer.class);
                            try {
                                log("Using UU mail", 3);
                                z = true;
                            } catch (BuildException e5) {
                                e2 = e5;
                                z = true;
                                logBuildException("Failed to initialise UU mail: ", e2);
                            }
                        } catch (BuildException e6) {
                            Mailer mailer3 = plainMailer;
                            e2 = e6;
                            mailer2 = mailer3;
                        }
                        plainMailer = mailer2;
                    }
                    if (PLAIN.equals(this.encoding) || ("auto".equals(this.encoding) && !z)) {
                        plainMailer = new PlainMailer();
                        log("Using plain mail", 3);
                    }
                    if (plainMailer == null) {
                        throw new BuildException("Failed to initialise encoding: %s", this.encoding);
                    }
                    if (this.message == null) {
                        Message message2 = new Message();
                        this.message = message2;
                        message2.setProject(getProject());
                    }
                    EmailAddress emailAddress = this.from;
                    if (emailAddress == null || emailAddress.getAddress() == null) {
                        throw new BuildException("A from element is required");
                    }
                    if (this.toList.isEmpty() && this.ccList.isEmpty() && this.bccList.isEmpty()) {
                        throw new BuildException("At least one of to, cc or bcc must be supplied");
                    }
                    if (this.messageMimeType != null) {
                        if (this.message.isMimeTypeSpecified()) {
                            throw new BuildException("The mime type can only be specified in one location");
                        }
                        this.message.setMimeType(this.messageMimeType);
                    }
                    if (this.charset != null) {
                        if (this.message.getCharset() != null) {
                            throw new BuildException("The charset can only be specified in one location");
                        }
                        this.message.setCharset(this.charset);
                    }
                    this.message.setInputEncoding(this.messageFileInputEncoding);
                    Vector<File> vector = new Vector<>();
                    Path path = this.attachments;
                    if (path != null) {
                        Iterator<Resource> it = path.iterator();
                        while (it.hasNext()) {
                            vector.add(((FileProvider) it.next().as(FileProvider.class)).getFile());
                        }
                    }
                    log("Sending email: " + this.subject, 2);
                    log("From " + this.from, 3);
                    log("ReplyTo " + this.replyToList, 3);
                    log("To " + this.toList, 3);
                    log("Cc " + this.ccList, 3);
                    log("Bcc " + this.bccList, 3);
                    plainMailer.setHost(this.host);
                    Integer num = this.port;
                    if (num != null) {
                        plainMailer.setPort(num.intValue());
                        plainMailer.setPortExplicitlySpecified(true);
                    } else {
                        plainMailer.setPort(25);
                        plainMailer.setPortExplicitlySpecified(false);
                    }
                    plainMailer.setUser(this.user);
                    plainMailer.setPassword(this.password);
                    plainMailer.setSSL(this.ssl);
                    plainMailer.setEnableStartTLS(this.starttls);
                    plainMailer.setMessage(this.message);
                    plainMailer.setFrom(this.from);
                    plainMailer.setReplyToList(this.replyToList);
                    plainMailer.setToList(this.toList);
                    plainMailer.setCcList(this.ccList);
                    plainMailer.setBccList(this.bccList);
                    plainMailer.setFiles(vector);
                    plainMailer.setSubject(this.subject);
                    plainMailer.setTask(this);
                    plainMailer.setIncludeFileNames(this.includeFileNames);
                    plainMailer.setHeaders(this.headers);
                    plainMailer.setIgnoreInvalidRecipients(this.ignoreInvalidRecipients);
                    plainMailer.send();
                    int size = vector.size();
                    log("Sent email with " + size + " attachment" + (size == 1 ? "" : bh.aE), 2);
                    this.message = message;
                } catch (Throwable th) {
                    this.message = message;
                    throw th;
                }
            } catch (Exception e7) {
                log("Failed to send email: " + e7.getMessage(), 1);
                if (this.failOnError) {
                    throw new BuildException(e7);
                }
            }
        } catch (BuildException e8) {
            logBuildException("Failed to send email: ", e8);
            if (this.failOnError) {
                throw e8;
            }
        }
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
        log(str + cause2.getMessage(), 1);
    }

    public void setCharset(String str) {
        this.charset = str;
    }

    public String getCharset() {
        return this.charset;
    }

    public void setMessageFileInputEncoding(String str) {
        this.messageFileInputEncoding = str;
    }
}
