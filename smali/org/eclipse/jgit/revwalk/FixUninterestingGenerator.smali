###### Class org.eclipse.jgit.revwalk.FixUninterestingGenerator (org.eclipse.jgit.revwalk.FixUninterestingGenerator)
.class final Lorg/eclipse/jgit/revwalk/FixUninterestingGenerator;
.super Lorg/eclipse/jgit/revwalk/Generator;
.source "FixUninterestingGenerator.java"


# instance fields
.field private final pending:Lorg/eclipse/jgit/revwalk/Generator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 3

    .line 32
    iget-boolean v0, p1, Lorg/eclipse/jgit/revwalk/Generator;->firstParent:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/Generator;-><init>(Z)V

    .line 33
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/FixUninterestingGenerator;->pending:Lorg/eclipse/jgit/revwalk/Generator;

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

    .line 45
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FixUninterestingGenerator;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 48
    :cond_a
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_0

    return-object v0
.end method

.method outputType()I
    .registers 2

    .line 38
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FixUninterestingGenerator;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v0

    return v0
.end method
