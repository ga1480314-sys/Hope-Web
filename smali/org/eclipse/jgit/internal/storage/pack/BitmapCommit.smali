###### Class org.eclipse.jgit.internal.storage.pack.BitmapCommit (org.eclipse.jgit.internal.storage.pack.BitmapCommit)
.class public final Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;
.super Lorg/eclipse/jgit/lib/ObjectId;
.source "BitmapCommit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;
    }
.end annotation


# instance fields
.field private final addToIndex:Z

.field private final flags:I

.field private final reuseWalker:Z


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;ZI)V
    .registers 4

    .line 27
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 28
    iput-boolean p2, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->reuseWalker:Z

    .line 29
    iput p3, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->flags:I

    const/4 p1, 0x0

    .line 30
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->addToIndex:Z

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;ZIZ)V
    .registers 5

    .line 35
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 36
    iput-boolean p2, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->reuseWalker:Z

    .line 37
    iput p3, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->flags:I

    .line 38
    iput-boolean p4, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->addToIndex:Z

    return-void
.end method

.method public static copyFrom(Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;
    .registers 3

    .line 80
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;-><init>(Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;)V

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->setId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object v0

    .line 81
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->isReuseWalker()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->setReuseWalker(Z)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object v0

    .line 82
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->getFlags()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->setFlags(I)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object v0

    .line 83
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->isAddToIndex()Z

    move-result p0

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->setAddToIndex(Z)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static newBuilder(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;
    .registers 3

    .line 67
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;-><init>(Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;)V

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->setId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method getFlags()I
    .registers 2

    .line 46
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->flags:I

    return v0
.end method

.method public isAddToIndex()Z
    .registers 2

    .line 56
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->addToIndex:Z

    return v0
.end method

.method isReuseWalker()Z
    .registers 2

    .line 42
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->reuseWalker:Z

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.BitmapCommit.Builder (org.eclipse.jgit.internal.storage.pack.BitmapCommit$Builder)
.class public Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;
.super Ljava/lang/Object;
.source "BitmapCommit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private addToIndex:Z

.field private flags:I

.field private objectId:Lorg/eclipse/jgit/lib/AnyObjectId;

.field private reuseWalker:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;)V
    .registers 2

    .line 99
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;
    .registers 6

    .line 159
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->objectId:Lorg/eclipse/jgit/lib/AnyObjectId;

    iget-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->reuseWalker:Z

    iget v3, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->flags:I

    .line 160
    iget-boolean v4, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->addToIndex:Z

    .line 159
    invoke-direct {v0, v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;ZIZ)V

    return-object v0
.end method

.method public setAddToIndex(Z)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;
    .registers 2

    .line 149
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->addToIndex:Z

    return-object p0
.end method

.method public setFlags(I)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;
    .registers 2

    .line 135
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->flags:I

    return-object p0
.end method

.method public setId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;
    .registers 2

    .line 110
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->objectId:Lorg/eclipse/jgit/lib/AnyObjectId;

    return-object p0
.end method

.method public setReuseWalker(Z)Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;
    .registers 2

    .line 123
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit$Builder;->reuseWalker:Z

    return-object p0
.end method
