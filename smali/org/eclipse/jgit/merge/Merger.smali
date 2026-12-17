###### Class org.eclipse.jgit.merge.Merger (org.eclipse.jgit.merge.Merger)
.class public abstract Lorg/eclipse/jgit/merge/Merger;
.super Ljava/lang/Object;
.source "Merger.java"


# instance fields
.field protected final db:Lorg/eclipse/jgit/lib/Repository;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end field

.field private inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

.field protected monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field protected reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field protected sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

.field protected sourceObjects:[Lorg/eclipse/jgit/revwalk/RevObject;

.field protected sourceTrees:[Lorg/eclipse/jgit/revwalk/RevTree;

.field protected walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/ObjectInserter;)V
    .registers 3

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const/4 v0, 0x0

    .line 102
    iput-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 103
    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    .line 104
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 105
    new-instance p1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    if-eqz p1, :cond_21

    .line 87
    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 88
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    .line 89
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 90
    new-instance p1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void

    .line 85
    :cond_21
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryIsRequired:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method protected getBaseCommit(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 270
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v1, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->MERGE_BASE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 271
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 272
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 273
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_20

    const/4 p1, 0x0

    return-object p1

    .line 276
    :cond_20
    iget-object v1, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    if-nez v1, :cond_29

    return-object v0

    .line 278
    :cond_29
    new-instance v2, Lorg/eclipse/jgit/errors/NoMergeBaseException;

    .line 279
    sget-object v3, Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;->MULTIPLE_MERGE_BASES_NOT_SUPPORTED:Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;

    .line 281
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->multipleMergeBasesFor:Ljava/lang/String;

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v6

    const/4 p1, 0x1

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v5, p1

    const/4 p1, 0x2

    .line 282
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v5, p1

    const/4 p1, 0x3

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v5, p1

    .line 280
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 278
    invoke-direct {v2, v3, p1}, Lorg/eclipse/jgit/errors/NoMergeBaseException;-><init>(Lorg/eclipse/jgit/errors/NoMergeBaseException$MergeBaseFailureReason;Ljava/lang/String;)V

    throw v2
.end method

.method public abstract getBaseCommitId()Lorg/eclipse/jgit/lib/ObjectId;
.end method

.method public getObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2

    .line 141
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    return-object v0
.end method

.method public getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 115
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->db:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method public abstract getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;
.end method

.method public varargs merge(Z[Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    array-length v0, p2

    new-array v0, v0, [Lorg/eclipse/jgit/revwalk/RevObject;

    iput-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->sourceObjects:[Lorg/eclipse/jgit/revwalk/RevObject;

    const/4 v0, 0x0

    move v1, v0

    .line 216
    :goto_7
    array-length v2, p2

    if-lt v1, v2, :cond_6d

    .line 219
    iget-object p2, p0, Lorg/eclipse/jgit/merge/Merger;->sourceObjects:[Lorg/eclipse/jgit/revwalk/RevObject;

    array-length p2, p2

    new-array p2, p2, [Lorg/eclipse/jgit/revwalk/RevCommit;

    iput-object p2, p0, Lorg/eclipse/jgit/merge/Merger;->sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    move p2, v0

    .line 220
    :goto_12
    iget-object v1, p0, Lorg/eclipse/jgit/merge/Merger;->sourceObjects:[Lorg/eclipse/jgit/revwalk/RevObject;

    array-length v2, v1

    if-lt p2, v2, :cond_58

    .line 228
    array-length p2, v1

    new-array p2, p2, [Lorg/eclipse/jgit/revwalk/RevTree;

    iput-object p2, p0, Lorg/eclipse/jgit/merge/Merger;->sourceTrees:[Lorg/eclipse/jgit/revwalk/RevTree;

    .line 229
    :goto_1c
    iget-object p2, p0, Lorg/eclipse/jgit/merge/Merger;->sourceObjects:[Lorg/eclipse/jgit/revwalk/RevObject;

    array-length v1, p2

    if-lt v0, v1, :cond_49

    .line 233
    :try_start_21
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/Merger;->mergeImpl()Z

    move-result p2

    if-eqz p2, :cond_2e

    if-eqz p1, :cond_2e

    .line 235
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V
    :try_end_2e
    .catchall {:try_start_21 .. :try_end_2e} :catchall_3b

    :cond_2e
    if-eqz p1, :cond_35

    .line 239
    iget-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    .line 240
    :cond_35
    iget-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    return p2

    :catchall_3b
    move-exception p2

    if-eqz p1, :cond_43

    .line 239
    iget-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    .line 240
    :cond_43
    iget-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 241
    throw p2

    .line 230
    :cond_49
    iget-object v1, p0, Lorg/eclipse/jgit/merge/Merger;->sourceTrees:[Lorg/eclipse/jgit/revwalk/RevTree;

    iget-object v2, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    aget-object p2, p2, v0

    invoke-virtual {v2, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p2

    aput-object p2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 222
    :cond_58
    :try_start_58
    iget-object v2, p0, Lorg/eclipse/jgit/merge/Merger;->sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iget-object v3, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    aget-object v1, v1, p2

    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    aput-object v1, v2, p2
    :try_end_64
    .catch Lorg/eclipse/jgit/errors/IncorrectObjectTypeException; {:try_start_58 .. :try_end_64} :catch_65

    goto :goto_6a

    .line 224
    :catch_65
    iget-object v1, p0, Lorg/eclipse/jgit/merge/Merger;->sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v2, 0x0

    aput-object v2, v1, p2

    :goto_6a
    add-int/lit8 p2, p2, 0x1

    goto :goto_12

    .line 217
    :cond_6d
    iget-object v2, p0, Lorg/eclipse/jgit/merge/Merger;->sourceObjects:[Lorg/eclipse/jgit/revwalk/RevObject;

    iget-object v3, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    aget-object v4, p2, v1

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_7
.end method

.method public varargs merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 186
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/merge/Merger;->merge(Z[Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

.method protected abstract mergeImpl()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected nonNullRepo()Lorg/eclipse/jgit/lib/Repository;
    .registers 3

    .line 127
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->db:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v0, :cond_5

    return-object v0

    .line 128
    :cond_5
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->repositoryIsRequired:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected openTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 300
    new-instance v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    const/4 v1, 0x0

    iget-object v2, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>([BLorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method public setObjectInserter(Lorg/eclipse/jgit/lib/ObjectInserter;)V
    .registers 3

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 159
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 160
    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    .line 161
    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    .line 162
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 163
    new-instance p1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v0, p0, Lorg/eclipse/jgit/merge/Merger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 2

    if-nez p1, :cond_7

    .line 339
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    goto :goto_9

    .line 341
    :cond_7
    iput-object p1, p0, Lorg/eclipse/jgit/merge/Merger;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    :goto_9
    return-void
.end method
