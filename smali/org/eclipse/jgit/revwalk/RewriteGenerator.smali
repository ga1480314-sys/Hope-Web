###### Class org.eclipse.jgit.revwalk.RewriteGenerator (org.eclipse.jgit.revwalk.RewriteGenerator)
.class Lorg/eclipse/jgit/revwalk/RewriteGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "RewriteGenerator.java"


# static fields
.field private static final DUPLICATE:I = 0x10

.field private static final REWRITE:I = 0x8


# instance fields
.field private final source:Lorg/eclipse/jgit/revwalk/Generator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 3

    .line 47
    iget-boolean v0, p1, Lorg/eclipse/jgit/revwalk/Generator;->firstParent:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    .line 48
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RewriteGenerator;->source:Lorg/eclipse/jgit/revwalk/Generator;

    return-void
.end method

.method private cleanup([Lorg/eclipse/jgit/revwalk/RevCommit;)[Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 133
    :goto_3
    array-length v3, p1

    if-lt v1, v3, :cond_31

    .line 145
    array-length v1, p1

    if-ne v2, v1, :cond_18

    .line 146
    array-length v1, p1

    :goto_a
    if-lt v0, v1, :cond_d

    return-object p1

    :cond_d
    aget-object v2, p1, v0

    .line 147
    iget v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v3, v3, -0x11

    iput v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 151
    :cond_18
    new-array v3, v2, [Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 153
    array-length v4, p1

    move v1, v0

    :goto_1c
    if-lt v0, v4, :cond_1f

    return-object v3

    :cond_1f
    aget-object v2, p1, v0

    if-eqz v2, :cond_2e

    add-int/lit8 v5, v1, 0x1

    .line 155
    aput-object v2, v3, v1

    .line 156
    iget v1, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    move v1, v5

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 134
    :cond_31
    aget-object v3, p1, v1

    if-nez v3, :cond_36

    goto :goto_48

    .line 137
    :cond_36
    iget v4, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v4, v4, 0x10

    if-eqz v4, :cond_40

    const/4 v3, 0x0

    .line 138
    aput-object v3, p1, v1

    goto :goto_48

    .line 141
    :cond_40
    iget v4, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/lit8 v4, v4, 0x10

    iput v4, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    add-int/lit8 v2, v2, 0x1

    :goto_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method

.method private rewrite(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 5

    .line 95
    :goto_0
    iget-object v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 96
    array-length v1, v0

    const/4 v2, 0x1

    if-le v1, v2, :cond_7

    return-object p1

    .line 102
    :cond_7
    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_e

    return-object p1

    .line 109
    :cond_e
    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v1, v1, 0x8

    if-nez v1, :cond_15

    return-object p1

    .line 116
    :cond_15
    array-length p1, v0

    if-nez p1, :cond_1a

    const/4 p1, 0x0

    return-object p1

    :cond_1a
    const/4 p1, 0x0

    .line 123
    aget-object p1, v0, p1

    goto :goto_0
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RewriteGenerator;->source:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 69
    :cond_a
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 70
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_10
    if-lt v4, v2, :cond_1b

    if-eqz v5, :cond_1a

    .line 88
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/revwalk/RewriteGenerator;->cleanup([Lorg/eclipse/jgit/revwalk/RevCommit;)[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    :cond_1a
    return-object v0

    .line 72
    :cond_1b
    aget-object v6, v1, v4

    .line 73
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/revwalk/RewriteGenerator;->rewrite(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v7

    .line 74
    iget-boolean v8, p0, Lorg/eclipse/jgit/revwalk/RewriteGenerator;->firstParent:Z

    const/4 v9, 0x1

    if-eqz v8, :cond_34

    if-nez v7, :cond_2d

    .line 76
    sget-object v1, Lorg/eclipse/jgit/revwalk/RevCommit;->NO_PARENTS:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    goto :goto_33

    :cond_2d
    new-array v1, v9, [Lorg/eclipse/jgit/revwalk/RevCommit;

    aput-object v7, v1, v3

    .line 78
    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    :goto_33
    return-object v0

    :cond_34
    if-eq v6, v7, :cond_39

    .line 83
    aput-object v7, v1, v4

    move v5, v9

    :cond_39
    add-int/lit8 v4, v4, 0x1

    goto :goto_10
.end method

.method outputType()I
    .registers 2

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RewriteGenerator;->source:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v0

    and-int/lit8 v0, v0, -0x5

    return v0
.end method

.method shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V
    .registers 3

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RewriteGenerator;->source:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/Generator;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    return-void
.end method
