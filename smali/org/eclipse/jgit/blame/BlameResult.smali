###### Class org.eclipse.jgit.blame.BlameResult (org.eclipse.jgit.blame.BlameResult)
.class public Lorg/eclipse/jgit/blame/BlameResult;
.super Ljava/lang/Object;
.source "BlameResult.java"


# instance fields
.field private generator:Lorg/eclipse/jgit/blame/BlameGenerator;

.field private lastLength:I

.field private resultContents:Lorg/eclipse/jgit/diff/RawText;

.field private final resultPath:Ljava/lang/String;

.field private final sourceAuthors:[Lorg/eclipse/jgit/lib/PersonIdent;

.field private final sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

.field private final sourceCommitters:[Lorg/eclipse/jgit/lib/PersonIdent;

.field private final sourceLines:[I

.field private final sourcePaths:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/blame/BlameGenerator;Ljava/lang/String;Lorg/eclipse/jgit/diff/RawText;)V
    .registers 4

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameResult;->generator:Lorg/eclipse/jgit/blame/BlameGenerator;

    .line 82
    iput-object p2, p0, Lorg/eclipse/jgit/blame/BlameResult;->resultPath:Ljava/lang/String;

    .line 83
    iput-object p3, p0, Lorg/eclipse/jgit/blame/BlameResult;->resultContents:Lorg/eclipse/jgit/diff/RawText;

    .line 85
    invoke-virtual {p3}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result p1

    .line 86
    new-array p2, p1, [Lorg/eclipse/jgit/revwalk/RevCommit;

    iput-object p2, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 87
    new-array p2, p1, [Lorg/eclipse/jgit/lib/PersonIdent;

    iput-object p2, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceAuthors:[Lorg/eclipse/jgit/lib/PersonIdent;

    .line 88
    new-array p2, p1, [Lorg/eclipse/jgit/lib/PersonIdent;

    iput-object p2, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceCommitters:[Lorg/eclipse/jgit/lib/PersonIdent;

    .line 89
    new-array p2, p1, [I

    iput-object p2, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceLines:[I

    .line 90
    new-array p1, p1, [Ljava/lang/String;

    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourcePaths:[Ljava/lang/String;

    return-void
.end method

.method public static create(Lorg/eclipse/jgit/blame/BlameGenerator;)Lorg/eclipse/jgit/blame/BlameResult;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getResultPath()Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getResultContents()Lorg/eclipse/jgit/diff/RawText;

    move-result-object v1

    if-nez v1, :cond_f

    .line 55
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    const/4 p0, 0x0

    return-object p0

    .line 58
    :cond_f
    new-instance v2, Lorg/eclipse/jgit/blame/BlameResult;

    invoke-direct {v2, p0, v0, v1}, Lorg/eclipse/jgit/blame/BlameResult;-><init>(Lorg/eclipse/jgit/blame/BlameGenerator;Ljava/lang/String;Lorg/eclipse/jgit/diff/RawText;)V

    return-object v2
.end method

.method private loadFrom(Lorg/eclipse/jgit/blame/BlameGenerator;)V
    .registers 10

    .line 316
    invoke-virtual {p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->getSourceCommit()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    .line 317
    invoke-virtual {p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->getSourceAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v1

    .line 318
    invoke-virtual {p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->getSourceCommitter()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v2

    .line 319
    invoke-virtual {p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->getSourcePath()Ljava/lang/String;

    move-result-object v3

    .line 320
    invoke-virtual {p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->getSourceStart()I

    move-result v4

    .line 321
    invoke-virtual {p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->getResultStart()I

    move-result v5

    .line 322
    invoke-virtual {p1}, Lorg/eclipse/jgit/blame/BlameGenerator;->getResultEnd()I

    move-result p1

    :goto_1c
    if-lt v5, p1, :cond_1f

    return-void

    .line 328
    :cond_1f
    iget-object v6, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceLines:[I

    aget v7, v6, v5

    if-eqz v7, :cond_26

    goto :goto_3a

    .line 331
    :cond_26
    iget-object v7, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aput-object v0, v7, v5

    .line 332
    iget-object v7, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceAuthors:[Lorg/eclipse/jgit/lib/PersonIdent;

    aput-object v1, v7, v5

    .line 333
    iget-object v7, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceCommitters:[Lorg/eclipse/jgit/lib/PersonIdent;

    aput-object v2, v7, v5

    .line 334
    iget-object v7, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourcePaths:[Ljava/lang/String;

    aput-object v3, v7, v5

    add-int/lit8 v4, v4, 0x1

    .line 339
    aput v4, v6, v5

    :goto_3a
    add-int/lit8 v5, v5, 0x1

    goto :goto_1c
.end method


# virtual methods
.method public computeAll()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->generator:Lorg/eclipse/jgit/blame/BlameGenerator;

    if-nez v0, :cond_5

    return-void

    :cond_5
    :goto_5
    const/4 v1, 0x0

    .line 216
    :try_start_6
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->next()Z

    move-result v2
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_16

    if-nez v2, :cond_12

    .line 219
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    .line 220
    iput-object v1, p0, Lorg/eclipse/jgit/blame/BlameResult;->generator:Lorg/eclipse/jgit/blame/BlameGenerator;

    return-void

    .line 217
    :cond_12
    :try_start_12
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/blame/BlameResult;->loadFrom(Lorg/eclipse/jgit/blame/BlameGenerator;)V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_5

    :catchall_16
    move-exception v2

    .line 219
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    .line 220
    iput-object v1, p0, Lorg/eclipse/jgit/blame/BlameResult;->generator:Lorg/eclipse/jgit/blame/BlameGenerator;

    .line 221
    throw v2
.end method

.method public computeNext()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 236
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->generator:Lorg/eclipse/jgit/blame/BlameGenerator;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    .line 241
    :cond_6
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->next()Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 242
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/blame/BlameResult;->loadFrom(Lorg/eclipse/jgit/blame/BlameGenerator;)V

    .line 243
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getRegionLength()I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/blame/BlameResult;->lastLength:I

    .line 244
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getResultStart()I

    move-result v0

    return v0

    .line 246
    :cond_1a
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    const/4 v0, 0x0

    .line 247
    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->generator:Lorg/eclipse/jgit/blame/BlameGenerator;

    return v1
.end method

.method public computeRange(II)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 271
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->generator:Lorg/eclipse/jgit/blame/BlameGenerator;

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-nez p1, :cond_13

    .line 274
    iget-object v1, p0, Lorg/eclipse/jgit/blame/BlameResult;->resultContents:Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v1

    if-ne p2, v1, :cond_13

    .line 275
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameResult;->computeAll()V

    return-void

    :cond_13
    :goto_13
    if-lt p1, p2, :cond_16

    return-void

    .line 280
    :cond_16
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/blame/BlameResult;->hasSourceData(II)Z

    move-result v1

    if-eqz v1, :cond_1d

    return-void

    .line 283
    :cond_1d
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->next()Z

    move-result v1

    if-nez v1, :cond_2a

    .line 284
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->close()V

    const/4 p1, 0x0

    .line 285
    iput-object p1, p0, Lorg/eclipse/jgit/blame/BlameResult;->generator:Lorg/eclipse/jgit/blame/BlameGenerator;

    return-void

    .line 289
    :cond_2a
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/blame/BlameResult;->loadFrom(Lorg/eclipse/jgit/blame/BlameGenerator;)V

    .line 295
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getResultStart()I

    move-result v1

    .line 296
    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/BlameGenerator;->getResultEnd()I

    move-result v2

    if-gt v1, p1, :cond_3a

    if-ge p1, v2, :cond_3a

    move p1, v2

    :cond_3a
    if-gt v1, p2, :cond_13

    if-ge p2, v2, :cond_13

    move p2, v1

    goto :goto_13
.end method

.method public discardResultContents()V
    .registers 2

    const/4 v0, 0x0

    .line 115
    iput-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->resultContents:Lorg/eclipse/jgit/diff/RawText;

    return-void
.end method

.method public getResultContents()Lorg/eclipse/jgit/diff/RawText;
    .registers 2

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->resultContents:Lorg/eclipse/jgit/diff/RawText;

    return-object v0
.end method

.method public getResultPath()Ljava/lang/String;
    .registers 2

    .line 99
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->resultPath:Ljava/lang/String;

    return-object v0
.end method

.method public getSourceAuthor(I)Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 3

    .line 168
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceAuthors:[Lorg/eclipse/jgit/lib/PersonIdent;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getSourceCommit(I)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getSourceCommitter(I)Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 3

    .line 179
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceCommitters:[Lorg/eclipse/jgit/lib/PersonIdent;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getSourceLine(I)I
    .registers 3

    .line 201
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceLines:[I

    aget p1, v0, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public getSourcePath(I)Ljava/lang/String;
    .registers 3

    .line 190
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourcePaths:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public hasSourceData(I)Z
    .registers 3

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceLines:[I

    aget p1, v0, p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public hasSourceData(II)Z
    .registers 4

    :goto_0
    if-lt p1, p2, :cond_4

    const/4 p1, 0x1

    return p1

    .line 140
    :cond_4
    iget-object v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->sourceLines:[I

    aget v0, v0, p1

    if-nez v0, :cond_c

    const/4 p1, 0x0

    return p1

    :cond_c
    add-int/lit8 p1, p1, 0x1

    goto :goto_0
.end method

.method public lastLength()I
    .registers 2

    .line 257
    iget v0, p0, Lorg/eclipse/jgit/blame/BlameResult;->lastLength:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BlameResult: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 311
    invoke-virtual {p0}, Lorg/eclipse/jgit/blame/BlameResult;->getResultPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
