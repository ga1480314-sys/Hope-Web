###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackCompactor$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.dfs.DfsPackCompactor$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object p1

    return-object p1
.end method
