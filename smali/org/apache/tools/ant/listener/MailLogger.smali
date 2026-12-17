###### Class org.apache.tools.ant.listener.MailLogger (org.apache.tools.ant.listener.MailLogger)
.class public Lorg/apache/tools/ant/listener/MailLogger;
.super Lorg/apache/tools/ant/DefaultLogger;
.source "MailLogger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/listener/MailLogger$Values;
    }
.end annotation


# static fields
.field private static final DEFAULT_MIME_TYPE:Ljava/lang/String; = "text/plain"


# instance fields
.field private buffer:Ljava/lang/StringBuffer;


# direct methods
.method public static synthetic $r8$lambda$lPLC6SNumYQw_Y_RjEgi35P9wz8()Ljava/util/Vector;
    .registers 1

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    return-object v0
.end method

.method public constructor <init>()V
    .registers 2

    .line 97
    invoke-direct {p0}, Lorg/apache/tools/ant/DefaultLogger;-><init>()V

    .line 101
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger;->buffer:Ljava/lang/StringBuffer;

    return-void
.end method

.method private getMailerImplementation()Ljava/lang/String;
    .registers 3

    :try_start_0
    const-string v0, "jakarta.activation.DataHandler"

    .line 434
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "jakarta.mail.internet.MimeMessage"

    .line 435
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "org.apache.tools.ant.taskdefs.email.JakartaMimeMailer"
    :try_end_c
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    :catch_d
    move-exception v0

    .line 439
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    const-string v0, "Could not find Jakarta MIME mail: "

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/listener/MailLogger;->logBuildException(Ljava/lang/String;Lorg/apache/tools/ant/BuildException;)V

    :try_start_18
    const-string v0, "javax.activation.DataHandler"

    .line 444
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "javax.mail.internet.MimeMessage"

    .line 445
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "org.apache.tools.ant.taskdefs.email.MimeMailer"
    :try_end_24
    .catch Ljava/lang/ClassNotFoundException; {:try_start_18 .. :try_end_24} :catch_25

    return-object v0

    :catch_25
    move-exception v0

    .line 449
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    const-string v0, "Could not find MIME mail: "

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/listener/MailLogger;->logBuildException(Ljava/lang/String;Lorg/apache/tools/ant/BuildException;)V

    const-string v0, "org.apache.tools.ant.taskdefs.email.Mailer"

    return-object v0
.end method

.method private getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MailLogger."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 328
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_18

    goto :goto_19

    :cond_18
    move-object p3, p1

    :goto_19
    if-eqz p3, :cond_1c

    return-object p3

    .line 335
    :cond_1c
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Missing required parameter: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$buildFinished$0(Ljava/util/Map;Lorg/apache/tools/ant/Project;Ljava/util/Properties;Ljava/lang/String;)V
    .registers 4

    .line 132
    invoke-virtual {p2, p3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private logBuildException(Ljava/lang/String;Lorg/apache/tools/ant/BuildException;)V
    .registers 5

    .line 457
    invoke-virtual {p2}, Lorg/apache/tools/ant/BuildException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_b

    :cond_7
    invoke-virtual {p2}, Lorg/apache/tools/ant/BuildException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    :goto_b
    const/4 v0, 0x1

    .line 458
    iget v1, p0, Lorg/apache/tools/ant/listener/MailLogger;->msgOutputLevel:I

    if-gt v0, v1, :cond_28

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/listener/MailLogger;->log(Ljava/lang/String;)V

    :cond_28
    return-void
.end method

.method private sendMail(Lorg/apache/tools/ant/listener/MailLogger$Values;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 349
    new-instance v0, Lorg/apache/tools/mail/MailMessage;

    .line 350
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->mailhost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->port()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/mail/MailMessage;-><init>(Ljava/lang/String;I)V

    const-string v1, "Date"

    .line 351
    invoke-static {}, Lorg/apache/tools/ant/util/DateUtils;->getDateForHeader()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/mail/MailMessage;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->from()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/mail/MailMessage;->from(Ljava/lang/String;)V

    .line 354
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->replytoList()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, ", "

    if-nez v1, :cond_41

    .line 355
    new-instance v1, Ljava/util/StringTokenizer;

    .line 356
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->replytoList()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4, v3, v2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 357
    :goto_33
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v4

    if-eqz v4, :cond_41

    .line 358
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/apache/tools/mail/MailMessage;->replyto(Ljava/lang/String;)V

    goto :goto_33

    .line 361
    :cond_41
    new-instance v1, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->toList()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4, v3, v2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 362
    :goto_4a
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v2

    if-eqz v2, :cond_58

    .line 363
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/mail/MailMessage;->to(Ljava/lang/String;)V

    goto :goto_4a

    .line 366
    :cond_58
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->subject()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/mail/MailMessage;->setSubject(Ljava/lang/String;)V

    .line 368
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->charset()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "Content-Type"

    if-eqz v1, :cond_73

    .line 369
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->mimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/apache/tools/mail/MailMessage;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9b

    .line 371
    :cond_73
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->mimeType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "; charset=\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 372
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->charset()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 371
    invoke-virtual {v0, v2, v1}, Lorg/apache/tools/mail/MailMessage;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    :goto_9b
    invoke-virtual {v0}, Lorg/apache/tools/mail/MailMessage;->getPrintStream()Ljava/io/PrintStream;

    move-result-object v1

    .line 376
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->body()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_aa

    goto :goto_ae

    :cond_aa
    invoke-virtual {p1}, Lorg/apache/tools/ant/listener/MailLogger$Values;->body()Ljava/lang/String;

    move-result-object p2

    :goto_ae
    invoke-virtual {v1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 378
    invoke-virtual {v0}, Lorg/apache/tools/mail/MailMessage;->sendAndClose()V

    return-void
.end method

.method private sendMimeMail(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/listener/MailLogger$Values;Ljava/lang/String;)V
    .registers 8

    .line 389
    :try_start_0
    invoke-direct {p0}, Lorg/apache/tools/ant/listener/MailLogger;->getMailerImplementation()Ljava/lang/String;

    move-result-object v0

    const-class v1, Lorg/apache/tools/ant/listener/MailLogger;

    .line 390
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-class v2, Lorg/apache/tools/ant/taskdefs/email/Mailer;

    .line 389
    invoke-static {v0, v1, v2}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/email/Mailer;
    :try_end_12
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_12} :catch_c0

    .line 396
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->replytoList()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/listener/MailLogger;->splitEmailAddresses(Ljava/lang/String;)Ljava/util/Vector;

    move-result-object v1

    .line 397
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->mailhost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setHost(Ljava/lang/String;)V

    .line 398
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->port()I

    move-result v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setPort(I)V

    .line 399
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->user()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setUser(Ljava/lang/String;)V

    .line 400
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->password()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setPassword(Ljava/lang/String;)V

    .line 401
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->ssl()Z

    move-result v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setSSL(Z)V

    .line 402
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->starttls()Z

    move-result v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setEnableStartTLS(Z)V

    .line 403
    new-instance v2, Lorg/apache/tools/ant/taskdefs/email/Message;

    .line 404
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->body()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_54

    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->body()Ljava/lang/String;

    move-result-object p3

    :cond_54
    invoke-direct {v2, p3}, Lorg/apache/tools/ant/taskdefs/email/Message;-><init>(Ljava/lang/String;)V

    .line 405
    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/taskdefs/email/Message;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 406
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->mimeType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/taskdefs/email/Message;->setMimeType(Ljava/lang/String;)V

    .line 407
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->charset()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_72

    .line 408
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->charset()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/taskdefs/email/Message;->setCharset(Ljava/lang/String;)V

    .line 410
    :cond_72
    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setMessage(Lorg/apache/tools/ant/taskdefs/email/Message;)V

    .line 411
    new-instance p1, Lorg/apache/tools/ant/taskdefs/email/EmailAddress;

    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->from()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p3}, Lorg/apache/tools/ant/taskdefs/email/EmailAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setFrom(Lorg/apache/tools/ant/taskdefs/email/EmailAddress;)V

    .line 412
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setReplyToList(Ljava/util/Vector;)V

    .line 413
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->toList()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/listener/MailLogger;->splitEmailAddresses(Ljava/lang/String;)Ljava/util/Vector;

    move-result-object p1

    .line 414
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setToList(Ljava/util/Vector;)V

    .line 415
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->toCcList()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/listener/MailLogger;->splitEmailAddresses(Ljava/lang/String;)Ljava/util/Vector;

    move-result-object p1

    .line 416
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setCcList(Ljava/util/Vector;)V

    .line 417
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->toBccList()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/listener/MailLogger;->splitEmailAddresses(Ljava/lang/String;)Ljava/util/Vector;

    move-result-object p1

    .line 418
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setBccList(Ljava/util/Vector;)V

    .line 419
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setFiles(Ljava/util/Vector;)V

    .line 420
    invoke-virtual {p2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->subject()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setSubject(Ljava/lang/String;)V

    .line 421
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->setHeaders(Ljava/util/Vector;)V

    .line 422
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/email/Mailer;->send()V

    return-void

    :catch_c0
    move-exception p1

    const-string p2, "Failed to initialise MIME mail: "

    .line 392
    invoke-direct {p0, p2, p1}, Lorg/apache/tools/ant/listener/MailLogger;->logBuildException(Ljava/lang/String;Lorg/apache/tools/ant/BuildException;)V

    return-void
.end method

.method private splitEmailAddresses(Ljava/lang/String;)Ljava/util/Vector;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Vector<",
            "Lorg/apache/tools/ant/taskdefs/email/EmailAddress;",
            ">;"
        }
    .end annotation

    const-string v0, ","

    .line 426
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda2;-><init>()V

    .line 427
    invoke-static {v0}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Vector;

    return-object p1
.end method


# virtual methods
.method public buildFinished(Lorg/apache/tools/ant/BuildEvent;)V
    .registers 18

    move-object/from16 v1, p0

    const-string v0, "off"

    const-string v2, ""

    const-string v3, ".subject"

    const-string v4, ".body"

    const-string v5, ".bcc"

    const-string v6, ".cc"

    const-string v7, ".to"

    const-string v8, ".notify"

    .line 110
    invoke-super/range {p0 .. p1}, Lorg/apache/tools/ant/DefaultLogger;->buildFinished(Lorg/apache/tools/ant/BuildEvent;)V

    .line 112
    invoke-virtual/range {p1 .. p1}, Lorg/apache/tools/ant/BuildEvent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v9

    .line 113
    invoke-virtual {v9}, Lorg/apache/tools/ant/Project;->getProperties()Ljava/util/Hashtable;

    move-result-object v10

    .line 117
    new-instance v11, Ljava/util/Properties;

    invoke-direct {v11}, Ljava/util/Properties;-><init>()V

    const-string v12, "MailLogger.properties.file"

    .line 118
    invoke-interface {v10, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    const/4 v13, 0x0

    const/4 v14, 0x0

    if-eqz v12, :cond_4a

    :try_start_2e
    new-array v15, v14, [Ljava/lang/String;

    .line 122
    invoke-static {v12, v15}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v12

    new-array v15, v14, [Ljava/nio/file/OpenOption;

    invoke-static {v12, v15}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v12
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_3a} :catch_46
    .catchall {:try_start_2e .. :try_end_3a} :catchall_41

    .line 123
    :try_start_3a
    invoke-virtual {v11, v12}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3d} :catch_47
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3e

    goto :goto_47

    :catchall_3e
    move-exception v0

    move-object v13, v12

    goto :goto_42

    :catchall_41
    move-exception v0

    .line 127
    :goto_42
    invoke-static {v13}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 128
    throw v0

    :catch_46
    move-object v12, v13

    .line 127
    :catch_47
    :goto_47
    invoke-static {v12}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 131
    :cond_4a
    invoke-virtual {v11}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object v12

    new-instance v15, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda0;

    invoke-direct {v15, v10, v9, v11}, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;Lorg/apache/tools/ant/Project;Ljava/util/Properties;)V

    .line 132
    invoke-interface {v12, v15}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 134
    invoke-virtual/range {p1 .. p1}, Lorg/apache/tools/ant/BuildEvent;->getException()Ljava/lang/Throwable;

    move-result-object v9

    if-nez v9, :cond_5e

    const/4 v9, 0x1

    goto :goto_5f

    :cond_5e
    move v9, v14

    :goto_5f
    if-eqz v9, :cond_64

    const-string v11, "success"

    goto :goto_66

    :cond_64
    const-string v11, "failure"

    .line 138
    :goto_66
    :try_start_66
    invoke-virtual {v11, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v12, "on"

    invoke-direct {v1, v10, v8, v12}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_77

    return-void

    .line 144
    :cond_77
    new-instance v8, Lorg/apache/tools/ant/listener/MailLogger$Values;

    invoke-direct {v8, v13}, Lorg/apache/tools/ant/listener/MailLogger$Values;-><init>(Lorg/apache/tools/ant/listener/MailLogger$1;)V

    const-string v12, "mailhost"

    const-string v15, "localhost"

    .line 145
    invoke-direct {v1, v10, v12, v15}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Lorg/apache/tools/ant/listener/MailLogger$Values;->mailhost(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v8

    const-string v12, "port"

    const/16 v15, 0x19

    .line 149
    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    .line 147
    invoke-direct {v1, v10, v12, v15}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 146
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v8, v12}, Lorg/apache/tools/ant/listener/MailLogger$Values;->port(I)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v8

    const-string v12, "user"

    .line 150
    invoke-direct {v1, v10, v12, v2}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Lorg/apache/tools/ant/listener/MailLogger$Values;->user(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v8

    const-string v12, "password"

    .line 151
    invoke-direct {v1, v10, v12, v2}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Lorg/apache/tools/ant/listener/MailLogger$Values;->password(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v8

    const-string v12, "ssl"

    .line 152
    invoke-direct {v1, v10, v12, v0}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v12

    invoke-virtual {v8, v12}, Lorg/apache/tools/ant/listener/MailLogger$Values;->ssl(Z)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v8

    const-string v12, "starttls.enable"

    .line 154
    invoke-direct {v1, v10, v12, v0}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {v8, v0}, Lorg/apache/tools/ant/listener/MailLogger$Values;->starttls(Z)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    const-string v8, "from"

    .line 156
    invoke-direct {v1, v10, v8, v13}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lorg/apache/tools/ant/listener/MailLogger$Values;->from(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    const-string v8, "replyto"

    .line 157
    invoke-direct {v1, v10, v8, v2}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lorg/apache/tools/ant/listener/MailLogger$Values;->replytoList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    invoke-virtual {v11, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 158
    invoke-direct {v1, v10, v7, v13}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lorg/apache/tools/ant/listener/MailLogger$Values;->toList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    invoke-virtual {v11, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 159
    invoke-direct {v1, v10, v6, v2}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lorg/apache/tools/ant/listener/MailLogger$Values;->toCcList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    invoke-virtual {v11, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 160
    invoke-direct {v1, v10, v5, v2}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/apache/tools/ant/listener/MailLogger$Values;->toBccList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    const-string v5, "mimeType"

    const-string v6, "text/plain"

    .line 161
    invoke-direct {v1, v10, v5, v6}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/apache/tools/ant/listener/MailLogger$Values;->mimeType(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    const-string v5, "charset"

    .line 162
    invoke-direct {v1, v10, v5, v2}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/apache/tools/ant/listener/MailLogger$Values;->charset(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    invoke-virtual {v11, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 163
    invoke-direct {v1, v10, v4, v2}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->body(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    invoke-virtual {v11, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v9, :cond_12f

    const-string v3, "Build Success"

    goto :goto_131

    :cond_12f
    const-string v3, "Build Failure"

    .line 164
    :goto_131
    invoke-direct {v1, v10, v2, v3}, Lorg/apache/tools/ant/listener/MailLogger;->getValue(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/listener/MailLogger$Values;->subject(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;

    move-result-object v0

    .line 167
    invoke-virtual {v0}, Lorg/apache/tools/ant/listener/MailLogger$Values;->user()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_163

    .line 168
    invoke-virtual {v0}, Lorg/apache/tools/ant/listener/MailLogger$Values;->password()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_163

    .line 169
    invoke-virtual {v0}, Lorg/apache/tools/ant/listener/MailLogger$Values;->ssl()Z

    move-result v2

    if-nez v2, :cond_163

    invoke-virtual {v0}, Lorg/apache/tools/ant/listener/MailLogger$Values;->starttls()Z

    move-result v2

    if-nez v2, :cond_163

    .line 170
    iget-object v2, v1, Lorg/apache/tools/ant/listener/MailLogger;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/listener/MailLogger;->sendMail(Lorg/apache/tools/ant/listener/MailLogger$Values;Ljava/lang/String;)V

    goto :goto_17e

    .line 173
    :cond_163
    invoke-virtual/range {p1 .. p1}, Lorg/apache/tools/ant/BuildEvent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    iget-object v3, v1, Lorg/apache/tools/ant/listener/MailLogger;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 172
    invoke-direct {v1, v2, v0, v3}, Lorg/apache/tools/ant/listener/MailLogger;->sendMimeMail(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/listener/MailLogger$Values;Ljava/lang/String;)V
    :try_end_170
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_170} :catch_171

    goto :goto_17e

    :catch_171
    move-exception v0

    .line 176
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "MailLogger failed to send e-mail!"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 177
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V

    :goto_17e
    return-void
.end method

.method protected log(Ljava/lang/String;)V
    .registers 3

    .line 311
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger;->buffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->lineSeparator()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

###### Class org.apache.tools.ant.listener.MailLogger.AnonymousClass1 (org.apache.tools.ant.listener.MailLogger$1)
.class synthetic Lorg/apache/tools/ant/listener/MailLogger$1;
.super Ljava/lang/Object;
.source "MailLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/listener/MailLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.tools.ant.listener.MailLogger.Values (org.apache.tools.ant.listener.MailLogger$Values)
.class Lorg/apache/tools/ant/listener/MailLogger$Values;
.super Ljava/lang/Object;
.source "MailLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/listener/MailLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Values"
.end annotation


# instance fields
.field private body:Ljava/lang/String;

.field private charset:Ljava/lang/String;

.field private from:Ljava/lang/String;

.field private mailhost:Ljava/lang/String;

.field private mimeType:Ljava/lang/String;

.field private password:Ljava/lang/String;

.field private port:I

.field private replytoList:Ljava/lang/String;

.field private ssl:Z

.field private starttls:Z

.field private subject:Ljava/lang/String;

.field private toBccList:Ljava/lang/String;

.field private toCcList:Ljava/lang/String;

.field private toList:Ljava/lang/String;

.field private user:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/listener/MailLogger$1;)V
    .registers 2

    .line 181
    invoke-direct {p0}, Lorg/apache/tools/ant/listener/MailLogger$Values;-><init>()V

    return-void
.end method


# virtual methods
.method public body()Ljava/lang/String;
    .registers 2

    .line 288
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->body:Ljava/lang/String;

    return-object v0
.end method

.method public body(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 291
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->body:Ljava/lang/String;

    return-object p0
.end method

.method public charset()Ljava/lang/String;
    .registers 2

    .line 272
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->charset:Ljava/lang/String;

    return-object v0
.end method

.method public charset(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 275
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->charset:Ljava/lang/String;

    return-object p0
.end method

.method public from()Ljava/lang/String;
    .registers 2

    .line 224
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->from:Ljava/lang/String;

    return-object v0
.end method

.method public from(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 227
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->from:Ljava/lang/String;

    return-object p0
.end method

.method public mailhost()Ljava/lang/String;
    .registers 2

    .line 184
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->mailhost:Ljava/lang/String;

    return-object v0
.end method

.method public mailhost(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 187
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->mailhost:Ljava/lang/String;

    return-object p0
.end method

.method public mimeType()Ljava/lang/String;
    .registers 2

    .line 280
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public mimeType(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 283
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->mimeType:Ljava/lang/String;

    return-object p0
.end method

.method public password()Ljava/lang/String;
    .registers 2

    .line 208
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->password:Ljava/lang/String;

    return-object v0
.end method

.method public password(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 211
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->password:Ljava/lang/String;

    return-object p0
.end method

.method public port()I
    .registers 2

    .line 192
    iget v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->port:I

    return v0
.end method

.method public port(I)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 195
    iput p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->port:I

    return-object p0
.end method

.method public replytoList()Ljava/lang/String;
    .registers 2

    .line 232
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->replytoList:Ljava/lang/String;

    return-object v0
.end method

.method public replytoList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 235
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->replytoList:Ljava/lang/String;

    return-object p0
.end method

.method public ssl(Z)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 219
    iput-boolean p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->ssl:Z

    return-object p0
.end method

.method public ssl()Z
    .registers 2

    .line 216
    iget-boolean v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->ssl:Z

    return v0
.end method

.method public starttls(Z)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 299
    iput-boolean p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->starttls:Z

    return-object p0
.end method

.method public starttls()Z
    .registers 2

    .line 296
    iget-boolean v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->starttls:Z

    return v0
.end method

.method public subject()Ljava/lang/String;
    .registers 2

    .line 264
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->subject:Ljava/lang/String;

    return-object v0
.end method

.method public subject(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 267
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->subject:Ljava/lang/String;

    return-object p0
.end method

.method public toBccList()Ljava/lang/String;
    .registers 2

    .line 256
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->toBccList:Ljava/lang/String;

    return-object v0
.end method

.method public toBccList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 259
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->toBccList:Ljava/lang/String;

    return-object p0
.end method

.method public toCcList()Ljava/lang/String;
    .registers 2

    .line 248
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->toCcList:Ljava/lang/String;

    return-object v0
.end method

.method public toCcList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 251
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->toCcList:Ljava/lang/String;

    return-object p0
.end method

.method public toList()Ljava/lang/String;
    .registers 2

    .line 240
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->toList:Ljava/lang/String;

    return-object v0
.end method

.method public toList(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 243
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->toList:Ljava/lang/String;

    return-object p0
.end method

.method public user()Ljava/lang/String;
    .registers 2

    .line 200
    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->user:Ljava/lang/String;

    return-object v0
.end method

.method public user(Ljava/lang/String;)Lorg/apache/tools/ant/listener/MailLogger$Values;
    .registers 2

    .line 203
    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$Values;->user:Ljava/lang/String;

    return-object p0
.end method

###### Class org.apache.tools.ant.listener.MailLogger$$ExternalSyntheticLambda0 (org.apache.tools.ant.listener.MailLogger$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;

.field public final synthetic f$1:Lorg/apache/tools/ant/Project;

.field public final synthetic f$2:Ljava/util/Properties;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;Lorg/apache/tools/ant/Project;Ljava/util/Properties;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    iput-object p2, p0, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda0;->f$1:Lorg/apache/tools/ant/Project;

    iput-object p3, p0, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda0;->f$2:Ljava/util/Properties;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    iget-object v1, p0, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda0;->f$1:Lorg/apache/tools/ant/Project;

    iget-object v2, p0, Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda0;->f$2:Ljava/util/Properties;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lorg/apache/tools/ant/listener/MailLogger;->lambda$buildFinished$0(Ljava/util/Map;Lorg/apache/tools/ant/Project;Ljava/util/Properties;Ljava/lang/String;)V

    return-void
.end method

###### Class org.apache.tools.ant.listener.MailLogger$$ExternalSyntheticLambda1 (org.apache.tools.ant.listener.MailLogger$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/apache/tools/ant/taskdefs/email/EmailAddress;

    check-cast p1, Ljava/lang/String;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/taskdefs/email/EmailAddress;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

###### Class org.apache.tools.ant.listener.MailLogger$$ExternalSyntheticLambda2 (org.apache.tools.ant.listener.MailLogger$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/listener/MailLogger$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/listener/MailLogger;->$r8$lambda$lPLC6SNumYQw_Y_RjEgi35P9wz8()Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method
