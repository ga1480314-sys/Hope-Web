###### Class org.eclipse.jgit.internal.storage.file.InfoAttributesNode (org.eclipse.jgit.internal.storage.file.InfoAttributesNode)
.class public Lorg/eclipse/jgit/internal/storage/file/InfoAttributesNode;
.super Lorg/eclipse/jgit/attributes/AttributesNode;
.source "InfoAttributesNode.java"


# instance fields
.field final repository:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>()V

    .line 34
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/InfoAttributesNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method


# virtual methods
.method public load()Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    new-instance v0, Lorg/eclipse/jgit/attributes/AttributesNode;

    invoke-direct {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>()V

    .line 46
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/InfoAttributesNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    .line 48
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/InfoAttributesNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "info/attributes"

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 50
    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->loadRulesFromFile(Lorg/eclipse/jgit/attributes/AttributesNode;Ljava/io/File;)V

    .line 52
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;->getRules()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_25

    const/4 v0, 0x0

    :cond_25
    return-object v0
.end method
