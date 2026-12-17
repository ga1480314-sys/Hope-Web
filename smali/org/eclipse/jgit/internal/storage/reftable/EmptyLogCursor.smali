###### Class org.eclipse.jgit.internal.storage.reftable.EmptyLogCursor (org.eclipse.jgit.internal.storage.reftable.EmptyLogCursor)
.class Lorg/eclipse/jgit/internal/storage/reftable/EmptyLogCursor;
.super Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
.source "EmptyLogCursor.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public getRefName()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getReflogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getUpdateIndex()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public next()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return v0
.end method
