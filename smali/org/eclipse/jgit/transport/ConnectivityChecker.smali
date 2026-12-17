###### Class org.eclipse.jgit.transport.ConnectivityChecker (org.eclipse.jgit.transport.ConnectivityChecker)
.class public interface abstract Lorg/eclipse/jgit/transport/ConnectivityChecker;
.super Ljava/lang/Object;
.source "ConnectivityChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;
    }
.end annotation


# virtual methods
.method public abstract checkConnectivity(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Ljava/util/Set;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.ConnectivityChecker.ConnectivityCheckInfo (org.eclipse.jgit.transport.ConnectivityChecker$ConnectivityCheckInfo)
.class public Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;
.super Ljava/lang/Object;
.source "ConnectivityChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ConnectivityChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConnectivityCheckInfo"
.end annotation


# instance fields
.field private checkObjects:Z

.field private commands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation
.end field

.field private parser:Lorg/eclipse/jgit/transport/PackParser;

.field private repository:Lorg/eclipse/jgit/lib/Repository;

.field private walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommands()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->commands:Ljava/util/List;

    return-object v0
.end method

.method public getParser()Lorg/eclipse/jgit/transport/PackParser;
    .registers 2

    .line 81
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->parser:Lorg/eclipse/jgit/transport/PackParser;

    return-object v0
.end method

.method public getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method public getWalk()Lorg/eclipse/jgit/revwalk/RevWalk;
    .registers 2

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-object v0
.end method

.method public isCheckObjects()Z
    .registers 2

    .line 96
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->checkObjects:Z

    return v0
.end method

.method public setCheckObjects(Z)V
    .registers 2

    .line 105
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->checkObjects:Z

    return-void
.end method

.method public setCommands(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->commands:Ljava/util/List;

    return-void
.end method

.method public setParser(Lorg/eclipse/jgit/transport/PackParser;)V
    .registers 2

    .line 89
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->parser:Lorg/eclipse/jgit/transport/PackParser;

    return-void
.end method

.method public setRepository(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 74
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

.method public setWalk(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 2

    .line 128
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method
