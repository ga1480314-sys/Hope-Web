###### Class org.eclipse.jgit.api.ApplyResult (org.eclipse.jgit.api.ApplyResult)
.class public Lorg/eclipse/jgit/api/ApplyResult;
.super Ljava/lang/Object;
.source "ApplyResult.java"


# instance fields
.field private updatedFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/ApplyResult;->updatedFiles:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addUpdatedFile(Ljava/io/File;)Lorg/eclipse/jgit/api/ApplyResult;
    .registers 3

    .line 33
    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyResult;->updatedFiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getUpdatedFiles()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyResult;->updatedFiles:Ljava/util/List;

    return-object v0
.end method
