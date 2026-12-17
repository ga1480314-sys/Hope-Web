###### Class org.eclipse.jgit.internal.storage.reftable.LogCursor (org.eclipse.jgit.internal.storage.reftable.LogCursor)
.class public abstract Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
.super Ljava/lang/Object;
.source "LogCursor.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract close()V
.end method

.method public abstract getRefName()Ljava/lang/String;
.end method

.method public abstract getReflogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end method

.method public abstract getUpdateIndex()J
.end method

.method public abstract next()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
