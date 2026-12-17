###### Class org.eclipse.jgit.revwalk.DelayRevQueue (org.eclipse.jgit.revwalk.DelayRevQueue)
.class final Lorg/eclipse/jgit/revwalk/DelayRevQueue;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "DelayRevQueue.java"


# static fields
.field private static final OVER_SCAN:I = 0x6


# instance fields
.field private final delay:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

.field private final pending:Lorg/eclipse/jgit/revwalk/Generator;

.field private size:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 3

    .line 40
    iget-boolean v0, p1, Lorg/eclipse/jgit/revwalk/Generator;->firstParent:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    .line 41
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    .line 42
    new-instance p1, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-direct {p1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->delay:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    return-void
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->size:I

    const/4 v1, 0x6

    if-lt v0, v1, :cond_6

    goto :goto_e

    .line 54
    :cond_6
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_1f

    .line 61
    :goto_e
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->delay:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_18

    const/4 v0, 0x0

    return-object v0

    .line 64
    :cond_18
    iget v1, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->size:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->size:I

    return-object v0

    .line 57
    :cond_1f
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->delay:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 58
    iget v0, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->size:I

    goto :goto_0
.end method

.method outputType()I
    .registers 2

    .line 47
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/DelayRevQueue;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v0

    return v0
.end method
