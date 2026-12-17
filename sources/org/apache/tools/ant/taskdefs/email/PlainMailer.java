package org.apache.tools.ant.taskdefs.email;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintStream;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.util.Iterator;
import java.util.Objects;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.mail.MailMessage;
import org.eclipse.jgit.util.HttpSupport;

/* JADX INFO: loaded from: classes2.dex */
class PlainMailer extends Mailer {
    PlainMailer() {
    }

    @Override // org.apache.tools.ant.taskdefs.email.Mailer
    public void send() {
        try {
            final MailMessage mailMessage = new MailMessage(this.host, this.port);
            mailMessage.from(this.from.toString());
            Stream map = this.replyToList.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.email.PlainMailer$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return ((EmailAddress) obj).toString();
                }
            });
            Objects.requireNonNull(mailMessage);
            map.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.email.PlainMailer$$ExternalSyntheticLambda1
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    mailMessage.replyto((String) obj);
                }
            });
            boolean z = false;
            for (EmailAddress emailAddress : this.toList) {
                try {
                    mailMessage.to(emailAddress.toString());
                    z = true;
                } catch (IOException e) {
                    badRecipient(emailAddress, e);
                }
            }
            for (EmailAddress emailAddress2 : this.ccList) {
                try {
                    mailMessage.cc(emailAddress2.toString());
                    z = true;
                } catch (IOException e2) {
                    badRecipient(emailAddress2, e2);
                }
            }
            for (EmailAddress emailAddress3 : this.bccList) {
                try {
                    mailMessage.bcc(emailAddress3.toString());
                    z = true;
                } catch (IOException e3) {
                    badRecipient(emailAddress3, e3);
                }
            }
            if (!z) {
                throw new BuildException("Couldn't reach any recipient");
            }
            if (this.subject != null) {
                mailMessage.setSubject(this.subject);
            }
            mailMessage.setHeader(HttpSupport.HDR_DATE, getDate());
            if (this.message.getCharset() != null) {
                mailMessage.setHeader("Content-Type", this.message.getMimeType() + "; charset=\"" + this.message.getCharset() + "\"");
            } else {
                mailMessage.setHeader("Content-Type", this.message.getMimeType());
            }
            if (this.headers != null) {
                for (Header header : this.headers) {
                    mailMessage.setHeader(header.getName(), header.getValue());
                }
            }
            PrintStream printStream = mailMessage.getPrintStream();
            this.message.print(printStream);
            if (this.files != null) {
                Iterator<File> it = this.files.iterator();
                while (it.hasNext()) {
                    attach(it.next(), printStream);
                }
            }
            mailMessage.sendAndClose();
        } catch (IOException e4) {
            throw new BuildException("IO error sending mail", e4);
        }
    }

    /* JADX WARN: Code duplicated, block: B:39:0x0061 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    protected void attach(File file, PrintStream printStream) throws IOException {
        if (!file.exists() || !file.canRead()) {
            throw new BuildException("File \"%s\" does not exist or is not readable.", file.getAbsolutePath());
        }
        if (this.includeFileNames) {
            printStream.println();
            String name = file.getName();
            int length = name.length();
            printStream.println(name);
            for (int i = 0; i < length; i++) {
                printStream.print('=');
            }
            printStream.println();
        }
        byte[] bArr = new byte[1024];
        InputStream inputStreamNewInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
        try {
            BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStreamNewInputStream, 1024);
            while (true) {
                try {
                    int i2 = bufferedInputStream.read(bArr);
                    if (i2 == -1) {
                        break;
                    } else {
                        printStream.write(bArr, 0, i2);
                    }
                } catch (Throwable th) {
                    try {
                        bufferedInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
                if (inputStreamNewInputStream != null) {
                    try {
                        inputStreamNewInputStream.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                }
                throw th;
            }
            bufferedInputStream.close();
            if (inputStreamNewInputStream != null) {
                inputStreamNewInputStream.close();
            }
        } catch (Throwable th4) {
            if (inputStreamNewInputStream != null) {
                inputStreamNewInputStream.close();
            }
            throw th4;
        }
    }

    private void badRecipient(EmailAddress emailAddress, IOException iOException) {
        String str = "Failed to send mail to " + emailAddress;
        if (shouldIgnoreInvalidRecipients()) {
            String str2 = str + " because of :" + iOException.getMessage();
            if (this.task != null) {
                this.task.log(str2, 1);
                return;
            } else {
                System.err.println(str2);
                return;
            }
        }
        throw new BuildException(str, iOException);
    }
}
