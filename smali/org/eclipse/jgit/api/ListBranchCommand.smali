###### Class org.eclipse.jgit.api.ListBranchCommand (org.eclipse.jgit.api.ListBranchCommand)
.class public Lorg/eclipse/jgit/api/ListBranchCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "ListBranchCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/List<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;>;"
    }
.end annotation


# instance fields
.field private containsCommitish:Ljava/lang/String;

.field private listMode:Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 73
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method

.method private filterRefs(Ljava/util/Collection;)Ljava/util/Collection;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    iget-object v0, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->containsCommitish:Ljava/lang/String;

    if-nez v0, :cond_5

    return-object p1

    :cond_5
    const/4 v0, 0x0

    .line 114
    :try_start_6
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_41

    .line 115
    :try_start_d
    iget-object v2, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->containsCommitish:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_23

    .line 120
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    .line 121
    invoke-static {v2, v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalkUtils;->findBranchesReachableFrom(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_d .. :try_end_1f} :catchall_3b

    .line 123
    :try_start_1f
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_41

    return-object p1

    .line 117
    :cond_23
    :try_start_23
    new-instance p1, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 118
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->containsCommitish:Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 117
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3b
    .catchall {:try_start_23 .. :try_end_3b} :catchall_3b

    :catchall_3b
    move-exception p1

    move-object v0, p1

    .line 123
    :try_start_3d
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_41

    :catchall_41
    move-exception p1

    if-eqz v0, :cond_4a

    if-eq v0, p1, :cond_49

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_49
    move-object p1, v0

    :cond_4a
    throw p1
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I
    .registers 2

    .line 104
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ListBranchCommand;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    const-string v0, "HEAD"

    .line 79
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ListBranchCommand;->checkCallable()V

    .line 82
    :try_start_5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 85
    iget-object v2, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_23

    .line 86
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 87
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 90
    :cond_23
    iget-object v0, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->listMode:Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_25} :catch_72

    const-string v2, "refs/heads/"

    if-nez v0, :cond_37

    .line 91
    :try_start_29
    iget-object v0, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    goto :goto_5c

    .line 92
    :cond_37
    sget-object v3, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;->REMOTE:Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_39} :catch_72

    const-string v4, "refs/remotes/"

    if-ne v0, v3, :cond_4b

    .line 93
    :try_start_3d
    iget-object v0, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    goto :goto_5c

    .line 95
    :cond_4b
    iget-object v0, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    .line 96
    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v2

    .line 95
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefsByPrefix([Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    .line 98
    :goto_5c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/api/ListBranchCommand;->filterRefs(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_65} :catch_72

    .line 104
    new-instance v1, Lorg/eclipse/jgit/api/ListBranchCommand$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/api/ListBranchCommand$$ExternalSyntheticLambda0;-><init>()V

    .line 103
    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v1, 0x0

    .line 105
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/api/ListBranchCommand;->setCallable(Z)V

    return-object v0

    :catch_72
    move-exception v0

    .line 100
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setContains(Ljava/lang/String;)Lorg/eclipse/jgit/api/ListBranchCommand;
    .registers 2

    .line 150
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ListBranchCommand;->checkCallable()V

    .line 151
    iput-object p1, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->containsCommitish:Ljava/lang/String;

    return-object p0
.end method

.method public setListMode(Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;)Lorg/eclipse/jgit/api/ListBranchCommand;
    .registers 2

    .line 135
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ListBranchCommand;->checkCallable()V

    .line 136
    iput-object p1, p0, Lorg/eclipse/jgit/api/ListBranchCommand;->listMode:Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    return-object p0
.end method

###### Class org.eclipse.jgit.api.ListBranchCommand.ListMode (org.eclipse.jgit.api.ListBranchCommand$ListMode)
.class public final enum Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;
.super Ljava/lang/Enum;
.source "ListBranchCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/ListBranchCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ListMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ALL:Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

.field public static final enum REMOTE:Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 56
    new-instance v0, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    const-string v1, "ALL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;-><init>(Ljava/lang/String;I)V

    .line 59
    sput-object v0, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;->ALL:Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    .line 60
    new-instance v1, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    const-string v3, "REMOTE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;-><init>(Ljava/lang/String;I)V

    .line 63
    sput-object v1, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;->REMOTE:Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 55
    sput-object v3, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;->ENUM$VALUES:[Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 55
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;->ENUM$VALUES:[Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/ListBranchCommand$ListMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.api.ListBranchCommand$$ExternalSyntheticLambda0 (org.eclipse.jgit.api.ListBranchCommand$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/api/ListBranchCommand$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/api/ListBranchCommand;->lambda$0(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I

    move-result p1

    return p1
.end method
