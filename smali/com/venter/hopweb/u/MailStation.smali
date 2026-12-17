###### Class com.venter.hopweb.u.MailStation (com.venter.hopweb.u.MailStation)
.class public final Lcom/venter/hopweb/u/MailStation;
.super Ljava/lang/Object;
.source "MailStation.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/u/MailStation$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/venter/hopweb/u/MailStation;",
        "",
        "()V",
        "Companion",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/venter/hopweb/u/MailStation$Companion;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/venter/hopweb/u/MailStation$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/venter/hopweb/u/MailStation$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/venter/hopweb/u/MailStation;->Companion:Lcom/venter/hopweb/u/MailStation$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.venter.hopweb.u.MailStation.Companion (com.venter.hopweb.u.MailStation$Companion)
.class public final Lcom/venter/hopweb/u/MailStation$Companion;
.super Ljava/lang/Object;
.source "MailStation.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/u/MailStation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/venter/hopweb/u/MailStation$Companion;",
        "",
        "()V",
        "sendMail",
        "",
        "title",
        "",
        "article",
        "file",
        "Ljava/io/File;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/venter/hopweb/u/MailStation$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final sendMail(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .registers 9

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "article"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    new-instance v0, Lcom/venter/hopweb/u/MailStation$Companion$sendMail$authenticator$1;

    invoke-direct {v0}, Lcom/venter/hopweb/u/MailStation$Companion$sendMail$authenticator$1;-><init>()V

    check-cast v0, Ljavax/mail/Authenticator;

    .line 24
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    .line 25
    move-object v2, v1

    check-cast v2, Ljava/util/Map;

    const-string v3, "mail.smtp.host"

    const-string v4, "smtp.office365.com"

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "mail.smtp.port"

    const-string v4, "587"

    .line 26
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "mail.transport.protocol"

    const-string v4, "smtp"

    .line 27
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "mail.smtp.auth"

    const-string v4, "true"

    .line 28
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "mail.smtp.starttls.enable"

    .line 29
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    invoke-static {v1, v0}, Ljavax/mail/Session;->getDefaultInstance(Ljava/util/Properties;Ljavax/mail/Authenticator;)Ljavax/mail/Session;

    move-result-object v0

    .line 34
    new-instance v1, Ljavax/mail/internet/MimeMessage;

    invoke-direct {v1, v0}, Ljavax/mail/internet/MimeMessage;-><init>(Ljavax/mail/Session;)V

    check-cast v1, Ljavax/mail/Message;

    .line 35
    new-instance v0, Ljavax/mail/internet/InternetAddress;

    const-string v2, "ideasky_sender@outlook.com"

    invoke-direct {v0, v2}, Ljavax/mail/internet/InternetAddress;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljavax/mail/Address;

    .line 36
    invoke-virtual {v1, v0}, Ljavax/mail/Message;->setFrom(Ljavax/mail/Address;)V

    .line 37
    new-instance v0, Ljavax/mail/internet/InternetAddress;

    const-string/jumbo v2, "venter_feedback@outlook.com"

    invoke-direct {v0, v2}, Ljavax/mail/internet/InternetAddress;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljavax/mail/Address;

    .line 38
    sget-object v2, Ljavax/mail/Message$RecipientType;->TO:Ljavax/mail/Message$RecipientType;

    invoke-virtual {v1, v2, v0}, Ljavax/mail/Message;->setRecipient(Ljavax/mail/Message$RecipientType;Ljavax/mail/Address;)V

    .line 39
    invoke-virtual {v1, p1}, Ljavax/mail/Message;->setSubject(Ljava/lang/String;)V

    .line 40
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, p1}, Ljavax/mail/Message;->setSentDate(Ljava/util/Date;)V

    .line 42
    new-instance p1, Ljavax/mail/internet/MimeMultipart;

    invoke-direct {p1}, Ljavax/mail/internet/MimeMultipart;-><init>()V

    check-cast p1, Ljavax/mail/Multipart;

    .line 43
    new-instance v0, Ljavax/mail/internet/MimeBodyPart;

    invoke-direct {v0}, Ljavax/mail/internet/MimeBodyPart;-><init>()V

    const-string v2, "text/html; charset=utf-8"

    .line 44
    invoke-virtual {v0, p2, v2}, Ljavax/mail/internet/MimeBodyPart;->setContent(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    check-cast v0, Ljavax/mail/BodyPart;

    invoke-virtual {p1, v0}, Ljavax/mail/Multipart;->addBodyPart(Ljavax/mail/BodyPart;)V

    .line 47
    new-instance p2, Ljavax/mail/internet/MimeBodyPart;

    invoke-direct {p2}, Ljavax/mail/internet/MimeBodyPart;-><init>()V

    .line 48
    new-instance v0, Ljavax/activation/FileDataSource;

    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v0, p3}, Ljavax/activation/FileDataSource;-><init>(Ljava/lang/String;)V

    .line 49
    new-instance p3, Ljavax/activation/DataHandler;

    check-cast v0, Ljavax/activation/DataSource;

    invoke-direct {p3, v0}, Ljavax/activation/DataHandler;-><init>(Ljavax/activation/DataSource;)V

    invoke-virtual {p2, p3}, Ljavax/mail/internet/MimeBodyPart;->setDataHandler(Ljavax/activation/DataHandler;)V

    const-string p3, "res.zip"

    .line 50
    invoke-virtual {p2, p3}, Ljavax/mail/internet/MimeBodyPart;->setFileName(Ljava/lang/String;)V

    .line 51
    check-cast p2, Ljavax/mail/BodyPart;

    invoke-virtual {p1, p2}, Ljavax/mail/Multipart;->addBodyPart(Ljavax/mail/BodyPart;)V

    .line 52
    invoke-virtual {v1, p1}, Ljavax/mail/Message;->setContent(Ljavax/mail/Multipart;)V

    .line 54
    invoke-static {v1}, Ljavax/mail/Transport;->send(Ljavax/mail/Message;)V

    return-void
.end method

###### Class com.venter.hopweb.u.MailStation$Companion$sendMail$authenticator$1 (com.venter.hopweb.u.MailStation$Companion$sendMail$authenticator$1)
.class public final Lcom/venter/hopweb/u/MailStation$Companion$sendMail$authenticator$1;
.super Ljavax/mail/Authenticator;
.source "MailStation.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/u/MailStation$Companion;->sendMail(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0014\u00a8\u0006\u0004"
    }
    d2 = {
        "com/venter/hopweb/u/MailStation$Companion$sendMail$authenticator$1",
        "Ljavax/mail/Authenticator;",
        "getPasswordAuthentication",
        "Ljavax/mail/PasswordAuthentication;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljavax/mail/Authenticator;-><init>()V

    return-void
.end method


# virtual methods
.method protected getPasswordAuthentication()Ljavax/mail/PasswordAuthentication;
    .registers 4

    .line 19
    new-instance v0, Ljavax/mail/PasswordAuthentication;

    const-string v1, "ideasky_sender@outlook.com"

    const-string/jumbo v2, "yaryksjnzsmiqbmv"

    invoke-direct {v0, v1, v2}, Ljavax/mail/PasswordAuthentication;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
