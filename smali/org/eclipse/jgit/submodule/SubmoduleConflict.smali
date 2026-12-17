###### Class org.eclipse.jgit.submodule.SubmoduleConflict (org.eclipse.jgit.submodule.SubmoduleConflict)
.class public Lorg/eclipse/jgit/submodule/SubmoduleConflict;
.super Lorg/eclipse/jgit/diff/Sequence;
.source "SubmoduleConflict.java"


# instance fields
.field private final objectId:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 2

    .line 62
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/Sequence;-><init>()V

    .line 63
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleConflict;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method


# virtual methods
.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleConflict;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
