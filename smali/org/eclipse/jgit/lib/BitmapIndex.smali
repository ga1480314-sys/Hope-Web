###### Class org.eclipse.jgit.lib.BitmapIndex (org.eclipse.jgit.lib.BitmapIndex)
.class public interface abstract Lorg/eclipse/jgit/lib/BitmapIndex;
.super Ljava/lang/Object;
.source "BitmapIndex.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;,
        Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
    }
.end annotation


# virtual methods
.method public abstract getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
.end method

.method public abstract newBitmapBuilder()Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
.end method

###### Class org.eclipse.jgit.lib.BitmapIndex.Bitmap (org.eclipse.jgit.lib.BitmapIndex$Bitmap)
.class public interface abstract Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
.super Ljava/lang/Object;
.source "BitmapIndex.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/BitmapIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Bitmap"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/lib/BitmapObject;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
.end method

.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/lib/BitmapObject;",
            ">;"
        }
    .end annotation
.end method

.method public abstract or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
.end method

.method public abstract retrieveCompressed()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
.end method

.method public abstract xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
.end method

###### Class org.eclipse.jgit.lib.BitmapIndex.BitmapBuilder (org.eclipse.jgit.lib.BitmapIndex$BitmapBuilder)
.class public interface abstract Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
.super Ljava/lang/Object;
.source "BitmapIndex.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/BitmapIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "BitmapBuilder"
.end annotation


# virtual methods
.method public abstract addObject(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
.end method

.method public bridge synthetic andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-interface {p0, p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p1

    return-object p1
.end method

.method public abstract andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
.end method

.method public abstract build()Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
.end method

.method public abstract cardinality()I
.end method

.method public abstract contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
.end method

.method public abstract getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;
.end method

.method public bridge synthetic or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-interface {p0, p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p1

    return-object p1
.end method

.method public abstract or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
.end method

.method public abstract remove(Lorg/eclipse/jgit/lib/AnyObjectId;)V
.end method

.method public abstract removeAllOrNone(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)Z
.end method

.method public bridge synthetic xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-interface {p0, p1}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;

    move-result-object p1

    return-object p1
.end method

.method public abstract xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
.end method
