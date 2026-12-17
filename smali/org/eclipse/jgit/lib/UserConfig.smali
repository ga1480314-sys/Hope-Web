###### Class org.eclipse.jgit.lib.UserConfig (org.eclipse.jgit.lib.UserConfig)
.class public Lorg/eclipse/jgit/lib/UserConfig;
.super Ljava/lang/Object;
.source "UserConfig.java"


# static fields
.field public static final KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/lib/UserConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private authorEmail:Ljava/lang/String;

.field private authorName:Ljava/lang/String;

.field private committerEmail:Ljava/lang/String;

.field private committerName:Ljava/lang/String;

.field private isAuthorEmailImplicit:Z

.field private isAuthorNameImplicit:Z

.field private isCommitterEmailImplicit:Z

.field private isCommitterNameImplicit:Z


# direct methods
.method public static synthetic $r8$lambda$iqebl7XM-dBsdX3fSy0JmoZbpzs(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/lib/UserConfig;
    .registers 2

    new-instance v0, Lorg/eclipse/jgit/lib/UserConfig;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/UserConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 23
    new-instance v0, Lorg/eclipse/jgit/lib/UserConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/UserConfig$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/lib/UserConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 4

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GIT_AUTHOR_NAME"

    .line 42
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/UserConfig;->getNameInternal(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->authorName:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_16

    .line 44
    invoke-static {}, Lorg/eclipse/jgit/lib/UserConfig;->getDefaultUserName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->authorName:Ljava/lang/String;

    .line 45
    iput-boolean v1, p0, Lorg/eclipse/jgit/lib/UserConfig;->isAuthorNameImplicit:Z

    :cond_16
    const-string v0, "GIT_AUTHOR_EMAIL"

    .line 47
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/UserConfig;->getEmailInternal(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->authorEmail:Ljava/lang/String;

    if-nez v0, :cond_28

    .line 49
    invoke-static {}, Lorg/eclipse/jgit/lib/UserConfig;->getDefaultEmail()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->authorEmail:Ljava/lang/String;

    .line 50
    iput-boolean v1, p0, Lorg/eclipse/jgit/lib/UserConfig;->isAuthorEmailImplicit:Z

    :cond_28
    const-string v0, "GIT_COMMITTER_NAME"

    .line 53
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/UserConfig;->getNameInternal(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->committerName:Ljava/lang/String;

    if-nez v0, :cond_3a

    .line 55
    invoke-static {}, Lorg/eclipse/jgit/lib/UserConfig;->getDefaultUserName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->committerName:Ljava/lang/String;

    .line 56
    iput-boolean v1, p0, Lorg/eclipse/jgit/lib/UserConfig;->isCommitterNameImplicit:Z

    :cond_3a
    const-string v0, "GIT_COMMITTER_EMAIL"

    .line 58
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/UserConfig;->getEmailInternal(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/UserConfig;->committerEmail:Ljava/lang/String;

    if-nez p1, :cond_4c

    .line 60
    invoke-static {}, Lorg/eclipse/jgit/lib/UserConfig;->getDefaultEmail()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/UserConfig;->committerEmail:Ljava/lang/String;

    .line 61
    iput-boolean v1, p0, Lorg/eclipse/jgit/lib/UserConfig;->isCommitterEmailImplicit:Z

    :cond_4c
    return-void
.end method

.method private static getDefaultEmail()Ljava/lang/String;
    .registers 2

    .line 205
    invoke-static {}, Lorg/eclipse/jgit/lib/UserConfig;->getDefaultUserName()Ljava/lang/String;

    move-result-object v0

    .line 206
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "@"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lorg/eclipse/jgit/lib/UserConfig;->system()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/SystemReader;->getHostname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getDefaultUserName()Ljava/lang/String;
    .registers 2

    .line 177
    invoke-static {}, Lorg/eclipse/jgit/lib/UserConfig;->system()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "user.name"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    const-string v0, "unknown-user"

    :cond_e
    return-object v0
.end method

.method private static getEmailInternal(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 185
    invoke-static {}, Lorg/eclipse/jgit/lib/UserConfig;->system()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_13

    const/4 p1, 0x0

    const-string v0, "email"

    const-string v1, "user"

    .line 189
    invoke-virtual {p0, v1, p1, v0}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 192
    :cond_13
    invoke-static {p1}, Lorg/eclipse/jgit/lib/UserConfig;->stripInvalidCharacters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getNameInternal(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 160
    invoke-static {}, Lorg/eclipse/jgit/lib/UserConfig;->system()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_13

    const/4 p1, 0x0

    const-string v0, "name"

    const-string v1, "user"

    .line 165
    invoke-virtual {p0, v1, p1, v0}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 168
    :cond_13
    invoke-static {p1}, Lorg/eclipse/jgit/lib/UserConfig;->stripInvalidCharacters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stripInvalidCharacters(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_c

    :cond_4
    const-string v0, "<|>|\n"

    const-string v1, ""

    .line 196
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_c
    return-object p0
.end method

.method private static system()Lorg/eclipse/jgit/util/SystemReader;
    .registers 1

    .line 210
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getAuthorEmail()Ljava/lang/String;
    .registers 2

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->authorEmail:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthorName()Ljava/lang/String;
    .registers 2

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->authorName:Ljava/lang/String;

    return-object v0
.end method

.method public getCommitterEmail()Ljava/lang/String;
    .registers 2

    .line 107
    iget-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->committerEmail:Ljava/lang/String;

    return-object v0
.end method

.method public getCommitterName()Ljava/lang/String;
    .registers 2

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->committerName:Ljava/lang/String;

    return-object v0
.end method

.method public isAuthorEmailImplicit()Z
    .registers 2

    .line 131
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->isAuthorEmailImplicit:Z

    return v0
.end method

.method public isAuthorNameImplicit()Z
    .registers 2

    .line 119
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->isAuthorNameImplicit:Z

    return v0
.end method

.method public isCommitterEmailImplicit()Z
    .registers 2

    .line 155
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->isCommitterEmailImplicit:Z

    return v0
.end method

.method public isCommitterNameImplicit()Z
    .registers 2

    .line 143
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/UserConfig;->isCommitterNameImplicit:Z

    return v0
.end method

###### Class org.eclipse.jgit.lib.UserConfig$$ExternalSyntheticLambda0 (org.eclipse.jgit.lib.UserConfig$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/lib/UserConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$SectionParser;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/eclipse/jgit/lib/UserConfig;->$r8$lambda$iqebl7XM-dBsdX3fSy0JmoZbpzs(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/lib/UserConfig;

    move-result-object p1

    return-object p1
.end method
