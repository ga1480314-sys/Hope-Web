###### Class org.eclipse.jgit.errors.CorruptObjectException (org.eclipse.jgit.errors.CorruptObjectException)
.class public Lorg/eclipse/jgit/errors/CorruptObjectException;
.super Ljava/io/IOException;
.source "CorruptObjectException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private errorType:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 85
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 99
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
    .registers 6

    .line 61
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->objectIsCorrupt:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
    .registers 8

    .line 46
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->objectIsCorrupt3:Ljava/lang/String;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 47
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->getMessageId()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    const/4 p2, 0x2

    aput-object p3, v1, p2

    .line 46
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 48
    iput-object p1, p0, Lorg/eclipse/jgit/errors/CorruptObjectException;->errorType:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V
    .registers 6

    .line 74
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->objectIsCorrupt:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getErrorType()Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/errors/CorruptObjectException;->errorType:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    return-object v0
.end method
