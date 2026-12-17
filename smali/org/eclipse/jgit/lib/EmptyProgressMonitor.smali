###### Class org.eclipse.jgit.lib.EmptyProgressMonitor (org.eclipse.jgit.lib.EmptyProgressMonitor)
.class public abstract Lorg/eclipse/jgit/lib/EmptyProgressMonitor;
.super Ljava/lang/Object;
.source "EmptyProgressMonitor.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/ProgressMonitor;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public beginTask(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public endTask()V
    .registers 1

    return-void
.end method

.method public isCancelled()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public start(I)V
    .registers 2

    return-void
.end method

.method public update(I)V
    .registers 2

    return-void
.end method
