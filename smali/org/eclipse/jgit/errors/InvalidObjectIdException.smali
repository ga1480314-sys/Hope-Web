###### Class org.eclipse.jgit.errors.InvalidObjectIdException (org.eclipse.jgit.errors.InvalidObjectIdException)
.class public Lorg/eclipse/jgit/errors/InvalidObjectIdException;
.super Ljava/lang/IllegalArgumentException;
.source "InvalidObjectIdException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 46
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidId:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>([BII)V
    .registers 4

    .line 35
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/errors/InvalidObjectIdException;->msg([BII)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static msg([BII)Ljava/lang/String;
    .registers 7

    .line 52
    :try_start_0
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidId:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 53
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, p1, p2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/4 p0, 0x0

    aput-object v2, v1, p0

    .line 51
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_17} :catch_18

    return-object p0

    .line 55
    :catch_18
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->invalidId0:Ljava/lang/String;

    return-object p0
.end method
