###### Class org.eclipse.jgit.internal.storage.file.BasePackBitmapIndex (org.eclipse.jgit.internal.storage.file.BasePackBitmapIndex)
.class abstract Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;
.super Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
.source "BasePackBitmapIndex.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;,
        Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;
    }
.end annotation


# instance fields
.field private final bitmaps:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;",
            ">;)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;-><init>()V

    .line 25
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;->bitmaps:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    return-void
.end method


# virtual methods
.method public getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 3

    .line 31
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;->bitmaps:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    if-eqz p1, :cond_f

    .line 32
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->getBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    return-object p1
.end method

.method getBitmaps()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;",
            ">;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;->bitmaps:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.BasePackBitmapIndex.StoredBitmap (org.eclipse.jgit.internal.storage.file.BasePackBitmapIndex$StoredBitmap)
.class final Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "BasePackBitmapIndex.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StoredBitmap"
.end annotation


# instance fields
.field private volatile bitmapContainer:Ljava/lang/Object;

.field private final flags:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;I)V
    .registers 5

    .line 49
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    if-nez p3, :cond_6

    goto :goto_c

    .line 52
    :cond_6
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;

    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;)V

    move-object p2, p1

    .line 50
    :goto_c
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->bitmapContainer:Ljava/lang/Object;

    .line 53
    iput p4, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->flags:I

    return-void
.end method


# virtual methods
.method getBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 62
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->getBitmapWithoutCaching()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    .line 64
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->bitmapContainer:Ljava/lang/Object;

    return-object v0
.end method

.method getBitmapWithoutCaching()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->bitmapContainer:Ljava/lang/Object;

    .line 78
    instance-of v1, v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    if-eqz v1, :cond_9

    .line 79
    check-cast v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object v0

    .line 82
    :cond_9
    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;

    .line 83
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 85
    :goto_d
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;->xorBitmap:Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->bitmapContainer:Ljava/lang/Object;

    .line 86
    instance-of v2, v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    if-eqz v2, :cond_1f

    .line 87
    check-cast v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->trim()V

    return-object v0

    .line 91
    :cond_1f
    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;

    .line 92
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v1, v2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v1

    goto :goto_d
.end method

.method getFlags()I
    .registers 2

    .line 98
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->flags:I

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.BasePackBitmapIndex.XorCompressedBitmap (org.eclipse.jgit.internal.storage.file.BasePackBitmapIndex$XorCompressedBitmap)
.class final Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;
.super Ljava/lang/Object;
.source "BasePackBitmapIndex.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "XorCompressedBitmap"
.end annotation


# instance fields
.field final bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field final xorBitmap:Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;)V
    .registers 3

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 108
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$XorCompressedBitmap;->xorBitmap:Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    return-void
.end method
