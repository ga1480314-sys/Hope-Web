###### Class org.eclipse.jgit.revwalk.MergeBaseGenerator (org.eclipse.jgit.revwalk.MergeBaseGenerator)
.class Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "MergeBaseGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;
    }
.end annotation


# static fields
.field private static final CONTINUE:I = 0x0

.field private static final CONTINUE_ON_STACK:I = 0x2

.field private static final HAVE_ALL:I = 0x1

.field private static final IN_PENDING:I = 0x2

.field private static final MERGE_BASE:I = 0x8

.field private static final PARSED:I = 0x1

.field private static final POPPED:I = 0x10


# instance fields
.field private branchMask:I

.field private mergeBaseAncestor:I

.field private final pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

.field private recarryMask:I

.field private recarryTest:I

.field private ret:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation
.end field

.field private stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

.field private final walker:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 3

    .line 55
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->isFirstParent()Z

    move-result v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    const/4 v0, -0x1

    .line 49
    iput v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->mergeBaseAncestor:I

    .line 50
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->ret:Ljava/util/LinkedList;

    .line 56
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 57
    new-instance p1, Lorg/eclipse/jgit/revwalk/DateRevQueue;

    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->firstParent:Z

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/revwalk/DateRevQueue;-><init>(Z)V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    return-void
.end method

.method private _next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 117
    :cond_a
    iget-object v2, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_f
    const/4 v6, 0x1

    if-lt v5, v3, :cond_41

    .line 126
    iget v2, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget v3, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->branchMask:I

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_1a

    move v4, v6

    :cond_1a
    const/16 v3, 0x8

    if-eqz v4, :cond_22

    .line 133
    iget v5, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->mergeBaseAncestor:I

    or-int/2addr v5, v3

    or-int/2addr v2, v5

    .line 135
    :cond_22
    invoke-direct {p0, v0, v2}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->carryOntoHistory(Lorg/eclipse/jgit/revwalk/RevCommit;I)V

    .line 137
    iget v2, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_33

    .line 143
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->everbodyHasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object v1

    .line 147
    :cond_33
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    if-eqz v4, :cond_0

    .line 150
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/2addr v1, v3

    iput v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    return-object v0

    .line 117
    :cond_41
    aget-object v7, v2, v5

    .line 118
    iget v8, v7, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v8, v8, 0x2

    if-eqz v8, :cond_4a

    goto :goto_5f

    .line 120
    :cond_4a
    iget v8, v7, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v6, v8

    if-nez v6, :cond_54

    .line 121
    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v7, v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 122
    :cond_54
    iget v6, v7, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/lit8 v6, v6, 0x2

    iput v6, v7, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 123
    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    :goto_5f
    add-int/lit8 v5, v5, 0x1

    goto :goto_f
.end method

.method private add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 6

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->allocFlag()I

    move-result v0

    .line 92
    iget v1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->branchMask:I

    or-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->branchMask:I

    .line 93
    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget v2, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->branchMask:I

    and-int/2addr v1, v2

    if-nez v1, :cond_1d

    .line 100
    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/2addr v0, v1

    iput v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-void

    .line 98
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->staleRevFlagsOn:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private carryOntoHistory(Lorg/eclipse/jgit/revwalk/RevCommit;I)V
    .registers 4

    const/4 v0, 0x0

    .line 169
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    .line 171
    :goto_3
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->carryOntoHistoryInnerLoop(Lorg/eclipse/jgit/revwalk/RevCommit;I)V

    .line 172
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    if-nez p1, :cond_b

    return-void

    .line 175
    :cond_b
    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;->c:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 176
    iget-object p2, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    iget p2, p2, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;->carry:I

    .line 177
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;->prev:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    goto :goto_3
.end method

.method private carryOntoHistoryInnerLoop(Lorg/eclipse/jgit/revwalk/RevCommit;I)V
    .registers 8

    .line 183
    :cond_0
    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz p1, :cond_2b

    .line 184
    array-length v0, p1

    if-nez v0, :cond_8

    goto :goto_2b

    .line 188
    :cond_8
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_c
    if-lt v1, v0, :cond_17

    .line 200
    aget-object p1, p1, v0

    .line 201
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->carryOntoOne(Lorg/eclipse/jgit/revwalk/RevCommit;I)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2b

    .line 190
    :cond_17
    aget-object v2, p1, v1

    .line 191
    invoke-direct {p0, v2, p2}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->carryOntoOne(Lorg/eclipse/jgit/revwalk/RevCommit;I)I

    move-result v3

    if-nez v3, :cond_28

    .line 193
    new-instance v3, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    invoke-direct {v3, v4, v2, p2}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;-><init>(Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;Lorg/eclipse/jgit/revwalk/RevCommit;I)V

    iput-object v3, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_2b
    :goto_2b
    return-void
.end method

.method private carryOntoOne(Lorg/eclipse/jgit/revwalk/RevCommit;I)I
    .registers 5

    .line 217
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v0, p2

    if-ne v0, p2, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 218
    :goto_8
    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/2addr p2, v1

    iput p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 220
    iget p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget v1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->recarryMask:I

    and-int/2addr p2, v1

    iget v1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->recarryTest:I

    if-ne p2, v1, :cond_30

    .line 225
    iget p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 p2, p2, -0x11

    iput p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 226
    iget-object p2, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->pending:Lorg/eclipse/jgit/revwalk/DateRevQueue;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/DateRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 227
    new-instance p2, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->branchMask:I

    or-int/lit8 v1, v1, 0x8

    invoke-direct {p2, v0, p1, v1}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;-><init>(Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;Lorg/eclipse/jgit/revwalk/RevCommit;I)V

    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->stack:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    const/4 p1, 0x2

    return p1

    :cond_30
    return v0
.end method


# virtual methods
.method init(Lorg/eclipse/jgit/revwalk/AbstractRevQueue;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_31

    .line 71
    iget p1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->branchMask:I

    or-int/lit8 v0, p1, 0x10

    iput v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->recarryTest:I

    or-int/lit8 p1, p1, 0x10

    or-int/lit8 p1, p1, 0x8

    .line 72
    iput p1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->recarryMask:I

    .line 73
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->allocFlag()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->mergeBaseAncestor:I

    .line 76
    :goto_1a
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->_next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_35

    if-nez p1, :cond_2b

    .line 86
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->branchMask:I

    iget v1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->mergeBaseAncestor:I

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlag(I)V

    return-void

    .line 80
    :cond_2b
    :try_start_2b
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->ret:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 66
    :cond_31
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    :try_end_34
    .catchall {:try_start_2b .. :try_end_34} :catchall_35

    goto :goto_0

    :catchall_35
    move-exception p1

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->branchMask:I

    iget v2, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->mergeBaseAncestor:I

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlag(I)V

    .line 87
    throw p1
.end method

.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->ret:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 160
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->ret:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 161
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget v2, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;->mergeBaseAncestor:I

    and-int/2addr v1, v2

    if-nez v1, :cond_0

    return-object v0
.end method

.method outputType()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.revwalk.MergeBaseGenerator.CarryStack (org.eclipse.jgit.revwalk.MergeBaseGenerator$CarryStack)
.class Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;
.super Ljava/lang/Object;
.source "MergeBaseGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/MergeBaseGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CarryStack"
.end annotation


# instance fields
.field final c:Lorg/eclipse/jgit/revwalk/RevCommit;

.field final carry:I

.field final prev:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;Lorg/eclipse/jgit/revwalk/RevCommit;I)V
    .registers 4

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 239
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;->prev:Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;

    .line 240
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;->c:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 241
    iput p3, p0, Lorg/eclipse/jgit/revwalk/MergeBaseGenerator$CarryStack;->carry:I

    return-void
.end method
