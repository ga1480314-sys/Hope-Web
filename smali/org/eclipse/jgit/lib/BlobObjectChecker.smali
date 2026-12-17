###### Class org.eclipse.jgit.lib.BlobObjectChecker (org.eclipse.jgit.lib.BlobObjectChecker)
.class public interface abstract Lorg/eclipse/jgit/lib/BlobObjectChecker;
.super Ljava/lang/Object;
.source "BlobObjectChecker.java"


# static fields
.field public static final NULL_CHECKER:Lorg/eclipse/jgit/lib/BlobObjectChecker;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Lorg/eclipse/jgit/lib/BlobObjectChecker$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/BlobObjectChecker$1;-><init>()V

    .line 25
    sput-object v0, Lorg/eclipse/jgit/lib/BlobObjectChecker;->NULL_CHECKER:Lorg/eclipse/jgit/lib/BlobObjectChecker;

    return-void
.end method


# virtual methods
.method public abstract endBlob(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation
.end method

.method public abstract update([BII)V
.end method

###### Class org.eclipse.jgit.lib.BlobObjectChecker.AnonymousClass1 (org.eclipse.jgit.lib.BlobObjectChecker$1)
.class Lorg/eclipse/jgit/lib/BlobObjectChecker$1;
.super Ljava/lang/Object;
.source "BlobObjectChecker.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/BlobObjectChecker;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/BlobObjectChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public endBlob(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    return-void
.end method

.method public update([BII)V
    .registers 4

    return-void
.end method
