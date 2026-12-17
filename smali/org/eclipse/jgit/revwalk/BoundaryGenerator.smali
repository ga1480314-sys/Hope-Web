###### Class org.eclipse.jgit.revwalk.BoundaryGenerator (org.eclipse.jgit.revwalk.BoundaryGenerator)
.class Lorg/eclipse/jgit/revwalk/BoundaryGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "BoundaryGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;
    }
.end annotation


# static fields
.field static final UNINTERESTING:I = 0x4


# instance fields
.field g:Lorg/eclipse/jgit/revwalk/Generator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 4

    .line 25
    iget-boolean v0, p2, Lorg/eclipse/jgit/revwalk/Generator;->firstParent:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    .line 26
    new-instance v0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;-><init>(Lorg/eclipse/jgit/revwalk/BoundaryGenerator;Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/Generator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator;->g:Lorg/eclipse/jgit/revwalk/Generator;

    return-void
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator;->g:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0
.end method

.method outputType()I
    .registers 2

    .line 31
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator;->g:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v0

    or-int/lit8 v0, v0, 0x10

    return v0
.end method

.method shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V
    .registers 3

    .line 36
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator;->g:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/Generator;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.BoundaryGenerator.InitialGenerator (org.eclipse.jgit.revwalk.BoundaryGenerator$InitialGenerator)
.class Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "BoundaryGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/BoundaryGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InitialGenerator"
.end annotation


# static fields
.field private static final DUPLICATE:I = 0x10

.field private static final PARSED:I = 0x1


# instance fields
.field private final held:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

.field private final source:Lorg/eclipse/jgit/revwalk/Generator;

.field final synthetic this$0:Lorg/eclipse/jgit/revwalk/BoundaryGenerator;

.field private final walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/BoundaryGenerator;Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 4

    .line 56
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->this$0:Lorg/eclipse/jgit/revwalk/BoundaryGenerator;

    .line 57
    iget-boolean p1, p3, Lorg/eclipse/jgit/revwalk/Generator;->firstParent:Z

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    .line 58
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 59
    new-instance p1, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    iget-boolean p2, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->firstParent:Z

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>(Z)V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->held:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    .line 60
    iput-object p3, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->source:Lorg/eclipse/jgit/revwalk/Generator;

    .line 61
    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/revwalk/Generator;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    return-void
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->source:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-eqz v0, :cond_28

    const/4 v1, 0x0

    .line 79
    :goto_9
    iget-object v2, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v2, v2

    if-lt v1, v2, :cond_f

    goto :goto_15

    .line 80
    :cond_f
    iget-boolean v2, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->firstParent:Z

    if-eqz v2, :cond_16

    if-lez v1, :cond_16

    :goto_15
    return-object v0

    .line 83
    :cond_16
    iget-object v2, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object v2, v2, v1

    .line 84
    iget v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_25

    .line 85
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->held:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 91
    :cond_28
    new-instance v0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    iget-boolean v1, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->firstParent:Z

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>(Z)V

    .line 92
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->held:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    .line 94
    :goto_34
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->held:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    const/16 v2, 0x10

    if-nez v1, :cond_4a

    .line 104
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->removeFlag(I)V

    .line 105
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->this$0:Lorg/eclipse/jgit/revwalk/BoundaryGenerator;

    iput-object v0, v1, Lorg/eclipse/jgit/revwalk/BoundaryGenerator;->g:Lorg/eclipse/jgit/revwalk/Generator;

    .line 106
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0

    .line 97
    :cond_4a
    iget v3, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v3, v2

    if-eqz v3, :cond_50

    goto :goto_34

    .line 99
    :cond_50
    iget v3, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v3, v3, 0x1

    if-nez v3, :cond_5b

    .line 100
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 101
    :cond_5b
    iget v3, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/2addr v2, v3

    iput v2, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 102
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_34
.end method

.method outputType()I
    .registers 2

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->source:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v0

    return v0
.end method

.method shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V
    .registers 3

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BoundaryGenerator$InitialGenerator;->held:Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    return-void
.end method
