###### Class org.eclipse.jgit.revwalk.AbstractRevQueue (org.eclipse.jgit.revwalk.AbstractRevQueue)
.class abstract Lorg/eclipse/jgit/revwalk/AbstractRevQueue;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "AbstractRevQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/AbstractRevQueue$AlwaysEmptyQueue;
    }
.end annotation


# static fields
.field static final EMPTY_QUEUE:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;


# instance fields
.field outputType:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 14
    new-instance v0, Lorg/eclipse/jgit/revwalk/AbstractRevQueue$AlwaysEmptyQueue;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue$AlwaysEmptyQueue;-><init>(Lorg/eclipse/jgit/revwalk/AbstractRevQueue$AlwaysEmptyQueue;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;->EMPTY_QUEUE:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    return-void
.end method

.method constructor <init>(Z)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    return-void
.end method

.method protected static describe(Ljava/lang/StringBuilder;Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 2

    .line 112
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    .line 113
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public abstract add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
.end method

.method public final add(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 4

    .line 49
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 50
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 51
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    :cond_c
    return-void
.end method

.method public final addParents(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 5

    .line 69
    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez p1, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 73
    :goto_6
    array-length v1, p1

    if-lt v0, v1, :cond_a

    goto :goto_10

    .line 74
    :cond_a
    iget-boolean v1, p0, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;->firstParent:Z

    if-eqz v1, :cond_11

    if-lez v0, :cond_11

    :goto_10
    return-void

    .line 77
    :cond_11
    aget-object v1, p1, v0

    invoke-virtual {p0, v1, p2}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevFlag;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6
.end method

.method abstract anybodyHasFlag(I)Z
.end method

.method public abstract clear()V
.end method

.method abstract everbodyHasFlag(I)Z
.end method

.method public abstract next()Lorg/eclipse/jgit/revwalk/RevCommit;
.end method

.method outputType()I
    .registers 2

    .line 100
    iget v0, p0, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;->outputType:I

    return v0
.end method

###### Class org.eclipse.jgit.revwalk.AbstractRevQueue.AlwaysEmptyQueue (org.eclipse.jgit.revwalk.AbstractRevQueue$AlwaysEmptyQueue)
.class Lorg/eclipse/jgit/revwalk/AbstractRevQueue$AlwaysEmptyQueue;
.super Lorg/eclipse/jgit/revwalk/AbstractRevQueue;
.source "AbstractRevQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/AbstractRevQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AlwaysEmptyQueue"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 118
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;-><init>(Z)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/AbstractRevQueue$AlwaysEmptyQueue;)V
    .registers 2

    .line 117
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue$AlwaysEmptyQueue;-><init>()V

    return-void
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 2

    .line 123
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method anybodyHasFlag(I)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public clear()V
    .registers 1

    return-void
.end method

.method everbodyHasFlag(I)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method
