###### Class org.eclipse.jgit.lib.CommitConfig (org.eclipse.jgit.lib.CommitConfig)
.class public Lorg/eclipse/jgit/lib/CommitConfig;
.super Ljava/lang/Object;
.source "CommitConfig.java"


# static fields
.field private static final DEFAULT_COMMIT_MESSAGE_ENCODING:Ljava/nio/charset/Charset;

.field public static final KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/lib/CommitConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private commitTemplatePath:Ljava/lang/String;

.field private i18nCommitEncoding:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$Mo-SsXjg18QW3giHMc2AGIWOtMg(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/lib/CommitConfig;
    .registers 2

    new-instance v0, Lorg/eclipse/jgit/lib/CommitConfig;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/CommitConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 38
    new-instance v0, Lorg/eclipse/jgit/lib/CommitConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/CommitConfig$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/lib/CommitConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    .line 40
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    sput-object v0, Lorg/eclipse/jgit/lib/CommitConfig;->DEFAULT_COMMIT_MESSAGE_ENCODING:Ljava/nio/charset/Charset;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 5

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "template"

    const-string v1, "commit"

    const/4 v2, 0x0

    .line 47
    invoke-virtual {p1, v1, v2, v0}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/CommitConfig;->commitTemplatePath:Ljava/lang/String;

    const-string v0, "i18n"

    const-string v1, "commitEncoding"

    .line 49
    invoke-virtual {p1, v0, v2, v1}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/CommitConfig;->i18nCommitEncoding:Ljava/lang/String;

    return-void
.end method

.method private getEncoding()Ljava/nio/charset/Charset;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CommitConfig;->i18nCommitEncoding:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 118
    :cond_6
    :try_start_6
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0
    :try_end_a
    .catch Ljava/nio/charset/IllegalCharsetNameException; {:try_start_6 .. :try_end_a} :catch_d
    .catch Ljava/nio/charset/UnsupportedCharsetException; {:try_start_6 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    goto :goto_e

    :catch_d
    move-exception v0

    .line 120
    :goto_e
    new-instance v1, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    .line 121
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidEncoding:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Lorg/eclipse/jgit/lib/CommitConfig;->i18nCommitEncoding:Ljava/lang/String;

    aput-object v5, v3, v4

    .line 120
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public getCommitEncoding()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 72
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CommitConfig;->i18nCommitEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getCommitTemplateContent()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 92
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CommitConfig;->commitTemplatePath:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    const-string v2, "~/"

    .line 97
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 98
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    sget-object v1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/FS;->userHome()Ljava/io/File;

    move-result-object v1

    .line 99
    iget-object v2, p0, Lorg/eclipse/jgit/lib/CommitConfig;->commitTemplatePath:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 98
    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    goto :goto_2a

    .line 101
    :cond_22
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    iget-object v2, p0, Lorg/eclipse/jgit/lib/CommitConfig;->commitTemplatePath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 104
    :goto_2a
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/CommitConfig;->getEncoding()Ljava/nio/charset/Charset;

    move-result-object v1

    .line 106
    invoke-static {v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object v0

    .line 105
    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCommitTemplatePath()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CommitConfig;->commitTemplatePath:Ljava/lang/String;

    return-object v0
.end method

###### Class org.eclipse.jgit.lib.CommitConfig$$ExternalSyntheticLambda0 (org.eclipse.jgit.lib.CommitConfig$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/lib/CommitConfig$$ExternalSyntheticLambda0;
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

    invoke-static {p1}, Lorg/eclipse/jgit/lib/CommitConfig;->$r8$lambda$Mo-SsXjg18QW3giHMc2AGIWOtMg(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/lib/CommitConfig;

    move-result-object p1

    return-object p1
.end method
