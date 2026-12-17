###### Class org.eclipse.jgit.api.PullResult (org.eclipse.jgit.api.PullResult)
.class public Lorg/eclipse/jgit/api/PullResult;
.super Ljava/lang/Object;
.source "PullResult.java"


# instance fields
.field private final fetchResult:Lorg/eclipse/jgit/transport/FetchResult;

.field private final fetchedFrom:Ljava/lang/String;

.field private final mergeResult:Lorg/eclipse/jgit/api/MergeResult;

.field private final rebaseResult:Lorg/eclipse/jgit/api/RebaseResult;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/FetchResult;Ljava/lang/String;Lorg/eclipse/jgit/api/MergeResult;)V
    .registers 4

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullResult;->fetchResult:Lorg/eclipse/jgit/transport/FetchResult;

    .line 29
    iput-object p2, p0, Lorg/eclipse/jgit/api/PullResult;->fetchedFrom:Ljava/lang/String;

    .line 30
    iput-object p3, p0, Lorg/eclipse/jgit/api/PullResult;->mergeResult:Lorg/eclipse/jgit/api/MergeResult;

    const/4 p1, 0x0

    .line 31
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullResult;->rebaseResult:Lorg/eclipse/jgit/api/RebaseResult;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/FetchResult;Ljava/lang/String;Lorg/eclipse/jgit/api/RebaseResult;)V
    .registers 4

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullResult;->fetchResult:Lorg/eclipse/jgit/transport/FetchResult;

    .line 37
    iput-object p2, p0, Lorg/eclipse/jgit/api/PullResult;->fetchedFrom:Ljava/lang/String;

    const/4 p1, 0x0

    .line 38
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullResult;->mergeResult:Lorg/eclipse/jgit/api/MergeResult;

    .line 39
    iput-object p3, p0, Lorg/eclipse/jgit/api/PullResult;->rebaseResult:Lorg/eclipse/jgit/api/RebaseResult;

    return-void
.end method


# virtual methods
.method public getFetchResult()Lorg/eclipse/jgit/transport/FetchResult;
    .registers 2

    .line 48
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullResult;->fetchResult:Lorg/eclipse/jgit/transport/FetchResult;

    return-object v0
.end method

.method public getFetchedFrom()Ljava/lang/String;
    .registers 2

    .line 76
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullResult;->fetchedFrom:Ljava/lang/String;

    return-object v0
.end method

.method public getMergeResult()Lorg/eclipse/jgit/api/MergeResult;
    .registers 2

    .line 57
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullResult;->mergeResult:Lorg/eclipse/jgit/api/MergeResult;

    return-object v0
.end method

.method public getRebaseResult()Lorg/eclipse/jgit/api/RebaseResult;
    .registers 2

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullResult;->rebaseResult:Lorg/eclipse/jgit/api/RebaseResult;

    return-object v0
.end method

.method public isSuccessful()Z
    .registers 2

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullResult;->mergeResult:Lorg/eclipse/jgit/api/MergeResult;

    if-eqz v0, :cond_d

    .line 86
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/MergeResult;->getMergeStatus()Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->isSuccessful()Z

    move-result v0

    return v0

    .line 87
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullResult;->rebaseResult:Lorg/eclipse/jgit/api/RebaseResult;

    if-eqz v0, :cond_1a

    .line 88
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/RebaseResult;->getStatus()Lorg/eclipse/jgit/api/RebaseResult$Status;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;->isSuccessful()Z

    move-result v0

    return v0

    :cond_1a
    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 97
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullResult;->fetchResult:Lorg/eclipse/jgit/transport/FetchResult;

    if-eqz v1, :cond_11

    .line 98
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_16

    :cond_11
    const-string v1, "No fetch result"

    .line 100
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_16
    const-string v1, "\n"

    .line 101
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullResult;->mergeResult:Lorg/eclipse/jgit/api/MergeResult;

    if-eqz v1, :cond_27

    .line 103
    invoke-virtual {v1}, Lorg/eclipse/jgit/api/MergeResult;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_38

    .line 104
    :cond_27
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullResult;->rebaseResult:Lorg/eclipse/jgit/api/RebaseResult;

    if-eqz v1, :cond_33

    .line 105
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_38

    :cond_33
    const-string v1, "No update result"

    .line 107
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    :goto_38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
