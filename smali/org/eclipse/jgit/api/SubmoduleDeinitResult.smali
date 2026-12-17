###### Class org.eclipse.jgit.api.SubmoduleDeinitResult (org.eclipse.jgit.api.SubmoduleDeinitResult)
.class public Lorg/eclipse/jgit/api/SubmoduleDeinitResult;
.super Ljava/lang/Object;
.source "SubmoduleDeinitResult.java"


# instance fields
.field private path:Ljava/lang/String;

.field private status:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;)V
    .registers 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitResult;->path:Ljava/lang/String;

    .line 32
    iput-object p2, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitResult;->status:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    return-void
.end method


# virtual methods
.method public getPath()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitResult;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    .registers 2

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitResult;->status:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    return-object v0
.end method

.method public setPath(Ljava/lang/String;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitResult;->path:Ljava/lang/String;

    return-void
.end method

.method public setStatus(Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitResult;->status:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    return-void
.end method
