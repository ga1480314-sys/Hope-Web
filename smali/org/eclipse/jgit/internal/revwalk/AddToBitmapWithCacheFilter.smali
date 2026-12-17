###### Class org.eclipse.jgit.internal.revwalk.AddToBitmapWithCacheFilter (org.eclipse.jgit.internal.revwalk.AddToBitmapWithCacheFilter)
.class public Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "AddToBitmapWithCacheFilter.java"


# instance fields
.field private final bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

.field private final cachedBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

.field private final cachedCommit:Lorg/eclipse/jgit/lib/AnyObjectId;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)V
    .registers 4

    .line 48
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    .line 51
    iput-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->cachedCommit:Lorg/eclipse/jgit/lib/AnyObjectId;

    .line 52
    iput-object p2, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->cachedBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

    .line 53
    iput-object p3, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public final clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 82
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 7

    .line 61
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {p1, p2}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_31

    .line 63
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object p1

    .line 64
    invoke-interface {p1, p2}, Lorg/eclipse/jgit/lib/BitmapIndex;->getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

    move-result-object p1

    if-eqz p1, :cond_1a

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    goto :goto_31

    .line 66
    :cond_1a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->cachedCommit:Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_2a

    .line 67
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->cachedBitmap:Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;

    invoke-interface {p1, v0}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    goto :goto_31

    .line 69
    :cond_2a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/revwalk/AddToBitmapWithCacheFilter;->bitmap:Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->addObject(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    return v0

    .line 73
    :cond_31
    :goto_31
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    array-length p2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_38
    if-lt v1, p2, :cond_3b

    return v0

    :cond_3b
    aget-object v2, p1, v1

    .line 74
    sget-object v3, Lorg/eclipse/jgit/revwalk/RevFlag;->SEEN:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_38
.end method

.method public final requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
