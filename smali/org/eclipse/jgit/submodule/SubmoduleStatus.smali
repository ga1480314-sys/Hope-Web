###### Class org.eclipse.jgit.submodule.SubmoduleStatus (org.eclipse.jgit.submodule.SubmoduleStatus)
.class public Lorg/eclipse/jgit/submodule/SubmoduleStatus;
.super Ljava/lang/Object;
.source "SubmoduleStatus.java"


# instance fields
.field private final headId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final indexId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final path:Ljava/lang/String;

.field private final type:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/submodule/SubmoduleStatusType;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/submodule/SubmoduleStatus;-><init>(Lorg/eclipse/jgit/submodule/SubmoduleStatusType;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/submodule/SubmoduleStatusType;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lorg/eclipse/jgit/submodule/SubmoduleStatus;->type:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    .line 59
    iput-object p2, p0, Lorg/eclipse/jgit/submodule/SubmoduleStatus;->path:Ljava/lang/String;

    .line 60
    iput-object p3, p0, Lorg/eclipse/jgit/submodule/SubmoduleStatus;->indexId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 61
    iput-object p4, p0, Lorg/eclipse/jgit/submodule/SubmoduleStatus;->headId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method


# virtual methods
.method public getHeadId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleStatus;->headId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getIndexId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleStatus;->indexId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleStatus;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lorg/eclipse/jgit/submodule/SubmoduleStatusType;
    .registers 2

    .line 70
    iget-object v0, p0, Lorg/eclipse/jgit/submodule/SubmoduleStatus;->type:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    return-object v0
.end method
