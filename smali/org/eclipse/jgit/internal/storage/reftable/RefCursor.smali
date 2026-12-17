###### Class org.eclipse.jgit.internal.storage.reftable.RefCursor (org.eclipse.jgit.internal.storage.reftable.RefCursor)
.class public abstract Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
.super Ljava/lang/Object;
.source "RefCursor.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract close()V
.end method

.method public abstract getRef()Lorg/eclipse/jgit/lib/Ref;
.end method

.method public abstract next()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract seekPastPrefix(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public wasDeleted()Z
    .registers 4

    .line 57
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 58
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-ne v1, v2, :cond_14

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method
