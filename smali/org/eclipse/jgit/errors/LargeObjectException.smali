###### Class org.eclipse.jgit.errors.LargeObjectException (org.eclipse.jgit.errors.LargeObjectException)
.class public Lorg/eclipse/jgit/errors/LargeObjectException;
.super Ljava/lang/RuntimeException;
.source "LargeObjectException.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;,
        Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;,
        Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private objectId:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 42
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/errors/LargeObjectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 52
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 53
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/errors/LargeObjectException;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .registers 5

    .line 90
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->largeObjectException:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 91
    invoke-virtual {p0}, Lorg/eclipse/jgit/errors/LargeObjectException;->getObjectName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 90
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/errors/LargeObjectException;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method protected getObjectName()Ljava/lang/String;
    .registers 2

    .line 71
    invoke-virtual {p0}, Lorg/eclipse/jgit/errors/LargeObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 72
    invoke-virtual {p0}, Lorg/eclipse/jgit/errors/LargeObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 73
    :cond_f
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unknownObject:Ljava/lang/String;

    return-object v0
.end method

.method public setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 83
    iget-object v0, p0, Lorg/eclipse/jgit/errors/LargeObjectException;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    if-nez v0, :cond_a

    .line 84
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/errors/LargeObjectException;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    :cond_a
    return-void
.end method

###### Class org.eclipse.jgit.errors.LargeObjectException.ExceedsByteArrayLimit (org.eclipse.jgit.errors.LargeObjectException$ExceedsByteArrayLimit)
.class public Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;
.super Lorg/eclipse/jgit/errors/LargeObjectException;
.source "LargeObjectException.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/errors/LargeObjectException;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExceedsByteArrayLimit"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 116
    invoke-direct {p0}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>()V

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .registers 5

    .line 122
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->largeObjectExceedsByteArray:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 123
    invoke-virtual {p0}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;->getObjectName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 122
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.errors.LargeObjectException.ExceedsLimit (org.eclipse.jgit.errors.LargeObjectException$ExceedsLimit)
.class public Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;
.super Lorg/eclipse/jgit/errors/LargeObjectException;
.source "LargeObjectException.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/errors/LargeObjectException;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExceedsLimit"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final limit:J

.field private final size:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 5

    .line 143
    invoke-direct {p0}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>()V

    .line 144
    iput-wide p1, p0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;->limit:J

    .line 145
    iput-wide p3, p0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;->size:J

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .registers 5

    .line 150
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->largeObjectExceedsLimit:Ljava/lang/String;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 151
    invoke-virtual {p0}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;->getObjectName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    iget-wide v2, p0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;->limit:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-wide v2, p0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;->size:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 150
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.errors.LargeObjectException.OutOfMemory (org.eclipse.jgit.errors.LargeObjectException$OutOfMemory)
.class public Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;
.super Lorg/eclipse/jgit/errors/LargeObjectException;
.source "LargeObjectException.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/errors/LargeObjectException;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OutOfMemory"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/OutOfMemoryError;)V
    .registers 2

    .line 104
    invoke-direct {p0}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>()V

    .line 105
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .registers 5

    .line 110
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->largeObjectOutOfMemory:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 111
    invoke-virtual {p0}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;->getObjectName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 110
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
