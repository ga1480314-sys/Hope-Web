###### Class org.eclipse.jgit.lib.GitmoduleEntry (org.eclipse.jgit.lib.GitmoduleEntry)
.class public final Lorg/eclipse/jgit/lib/GitmoduleEntry;
.super Ljava/lang/Object;
.source "GitmoduleEntry.java"


# instance fields
.field private final blobId:Lorg/eclipse/jgit/lib/AnyObjectId;

.field private final treeId:Lorg/eclipse/jgit/lib/AnyObjectId;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/GitmoduleEntry;->treeId:Lorg/eclipse/jgit/lib/AnyObjectId;

    .line 35
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/GitmoduleEntry;->blobId:Lorg/eclipse/jgit/lib/AnyObjectId;

    return-void
.end method


# virtual methods
.method public getBlobId()Lorg/eclipse/jgit/lib/AnyObjectId;
    .registers 2

    .line 42
    iget-object v0, p0, Lorg/eclipse/jgit/lib/GitmoduleEntry;->blobId:Lorg/eclipse/jgit/lib/AnyObjectId;

    return-object v0
.end method

.method public getTreeId()Lorg/eclipse/jgit/lib/AnyObjectId;
    .registers 2

    .line 49
    iget-object v0, p0, Lorg/eclipse/jgit/lib/GitmoduleEntry;->treeId:Lorg/eclipse/jgit/lib/AnyObjectId;

    return-object v0
.end method
