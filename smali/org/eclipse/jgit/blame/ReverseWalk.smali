###### Class org.eclipse.jgit.blame.ReverseWalk (org.eclipse.jgit.blame.ReverseWalk)
.class final Lorg/eclipse/jgit/blame/ReverseWalk;
.super Lorg/eclipse/jgit/revwalk/RevWalk;
.source "ReverseWalk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;
    }
.end annotation


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 24
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method


# virtual methods
.method protected createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 42
    new-instance v0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    const/4 v1, 0x0

    .line 34
    :goto_b
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->getParentCount()I

    move-result v2

    if-lt v1, v2, :cond_12

    return-object v0

    .line 35
    :cond_12
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->addChild(Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_b
.end method

.method public bridge synthetic next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/ReverseWalk;->next()Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.blame.ReverseWalk.ReverseCommit (org.eclipse.jgit.blame.ReverseWalk$ReverseCommit)
.class final Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;
.super Lorg/eclipse/jgit/revwalk/RevCommit;
.source "ReverseWalk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/blame/ReverseWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ReverseCommit"
.end annotation


# static fields
.field private static final NO_CHILDREN:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;


# instance fields
.field private children:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    .line 46
    sput-object v0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->NO_CHILDREN:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 51
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 48
    sget-object p1, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->NO_CHILDREN:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    iput-object p1, p0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->children:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    return-void
.end method


# virtual methods
.method addChild(Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;)V
    .registers 7

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->children:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_21

    if-eq v1, v3, :cond_15

    add-int/lit8 v4, v1, 0x1

    .line 70
    new-array v4, v4, [Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    .line 71
    aput-object p1, v4, v2

    .line 72
    invoke-static {v0, v2, v4, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 73
    iput-object v4, p0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->children:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    goto :goto_27

    :cond_15
    const/4 v1, 0x2

    new-array v1, v1, [Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    aput-object p1, v1, v2

    .line 67
    aget-object p1, v0, v2

    aput-object p1, v1, v3

    iput-object v1, p0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->children:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    goto :goto_27

    :cond_21
    new-array v0, v3, [Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    aput-object p1, v0, v2

    .line 64
    iput-object v0, p0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->children:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    :goto_27
    return-void
.end method

.method getChild(I)Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;
    .registers 3

    .line 83
    iget-object v0, p0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->children:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    aget-object p1, v0, p1

    return-object p1
.end method

.method getChildCount()I
    .registers 2

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->children:[Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    array-length v0, v0

    return v0
.end method
