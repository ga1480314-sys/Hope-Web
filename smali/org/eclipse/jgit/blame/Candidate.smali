###### Class org.eclipse.jgit.blame.Candidate (org.eclipse.jgit.blame.Candidate)
.class Lorg/eclipse/jgit/blame/Candidate;
.super Ljava/lang/Object;
.source "Candidate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;,
        Lorg/eclipse/jgit/blame/Candidate$HeadCandidate;,
        Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;
    }
.end annotation


# instance fields
.field queueNext:Lorg/eclipse/jgit/blame/Candidate;

.field regionList:Lorg/eclipse/jgit/blame/Region;

.field renameScore:I

.field sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

.field sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

.field sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

.field private sourceRepository:Lorg/eclipse/jgit/lib/Repository;

.field sourceText:Lorg/eclipse/jgit/diff/RawText;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V
    .registers 4

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    iput-object p1, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceRepository:Lorg/eclipse/jgit/lib/Repository;

    .line 88
    iput-object p2, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 89
    iput-object p3, p0, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    return-void
.end method

.method private static add(Lorg/eclipse/jgit/blame/Region;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Region;)Lorg/eclipse/jgit/blame/Region;
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_8

    .line 242
    iput-object p2, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 243
    iput-object v0, p2, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    return-object p2

    .line 253
    :cond_8
    iget p1, p0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    iget v1, p0, Lorg/eclipse/jgit/blame/Region;->length:I

    add-int/2addr p1, v1

    iget v1, p2, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    if-ne p1, v1, :cond_22

    .line 254
    iget p1, p0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    iget v1, p0, Lorg/eclipse/jgit/blame/Region;->length:I

    add-int/2addr p1, v1

    iget v1, p2, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    if-ne p1, v1, :cond_22

    .line 255
    iget p1, p0, Lorg/eclipse/jgit/blame/Region;->length:I

    iget p2, p2, Lorg/eclipse/jgit/blame/Region;->length:I

    add-int/2addr p1, p2

    iput p1, p0, Lorg/eclipse/jgit/blame/Region;->length:I

    return-object p0

    .line 260
    :cond_22
    iput-object p2, p0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    .line 261
    iput-object v0, p2, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    return-object p2
.end method

.method private static blame(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Candidate;)V
    .registers 10

    .line 155
    invoke-direct {p2}, Lorg/eclipse/jgit/blame/Candidate;->clearRegionList()Lorg/eclipse/jgit/blame/Region;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    move-object v2, v1

    .line 159
    :goto_8
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/EditList;->size()I

    move-result v4

    if-lt v3, v4, :cond_3c

    if-nez v0, :cond_11

    return-void

    .line 225
    :cond_11
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/EditList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/diff/EditList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/diff/Edit;

    .line 226
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v4

    .line 227
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result p0

    sub-int v5, v4, p0

    if-nez v1, :cond_2c

    .line 229
    iput-object v0, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    goto :goto_2e

    .line 231
    :cond_2c
    iput-object v0, v1, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    .line 233
    :cond_2e
    :goto_2e
    iget p0, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    if-gt v4, p0, :cond_37

    .line 234
    iget p0, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    sub-int/2addr p0, v5

    iput p0, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    .line 235
    :cond_37
    iget-object v0, v0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    if-nez v0, :cond_2e

    return-void

    :cond_3c
    if-nez v0, :cond_3f

    return-void

    .line 166
    :cond_3f
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/diff/EditList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/diff/Edit;

    .line 169
    invoke-virtual {v4}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v5

    iget v6, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    if-gt v5, v6, :cond_50

    :goto_4d
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 176
    :cond_50
    iget v5, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    invoke-virtual {v4}, Lorg/eclipse/jgit/diff/Edit;->getBeginB()I

    move-result v6

    if-ge v5, v6, :cond_82

    .line 177
    invoke-virtual {v4}, Lorg/eclipse/jgit/diff/Edit;->getBeginB()I

    move-result v5

    iget v6, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    sub-int/2addr v5, v6

    .line 178
    iget v6, v0, Lorg/eclipse/jgit/blame/Region;->length:I

    if-gt v6, v5, :cond_72

    .line 180
    iget-object v6, v0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    .line 181
    invoke-virtual {v4}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v4

    sub-int/2addr v4, v5

    iput v4, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    .line 182
    invoke-static {v1, p1, v0}, Lorg/eclipse/jgit/blame/Candidate;->add(Lorg/eclipse/jgit/blame/Region;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Region;)Lorg/eclipse/jgit/blame/Region;

    move-result-object v1

    :cond_70
    :goto_70
    move-object v0, v6

    goto :goto_8

    .line 188
    :cond_72
    invoke-virtual {v4}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v0, v6, v5}, Lorg/eclipse/jgit/blame/Region;->splitFirst(II)Lorg/eclipse/jgit/blame/Region;

    move-result-object v6

    invoke-static {v1, p1, v6}, Lorg/eclipse/jgit/blame/Candidate;->add(Lorg/eclipse/jgit/blame/Region;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Region;)Lorg/eclipse/jgit/blame/Region;

    move-result-object v1

    .line 189
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/blame/Region;->slideAndShrink(I)V

    .line 196
    :cond_82
    invoke-virtual {v4}, Lorg/eclipse/jgit/diff/Edit;->getLengthB()I

    move-result v5

    if-nez v5, :cond_89

    goto :goto_4d

    .line 202
    :cond_89
    iget v5, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    iget v6, v0, Lorg/eclipse/jgit/blame/Region;->length:I

    add-int/2addr v5, v6

    .line 203
    invoke-virtual {v4}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v6

    if-gt v5, v6, :cond_a3

    .line 204
    iget-object v6, v0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    .line 205
    invoke-static {v2, p2, v0}, Lorg/eclipse/jgit/blame/Candidate;->add(Lorg/eclipse/jgit/blame/Region;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Region;)Lorg/eclipse/jgit/blame/Region;

    move-result-object v2

    .line 207
    invoke-virtual {v4}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v0

    if-ne v5, v0, :cond_70

    add-int/lit8 v3, v3, 0x1

    goto :goto_70

    .line 214
    :cond_a3
    invoke-virtual {v4}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v4

    iget v5, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    sub-int/2addr v4, v5

    .line 215
    iget v5, v0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    invoke-virtual {v0, v5, v4}, Lorg/eclipse/jgit/blame/Region;->splitFirst(II)Lorg/eclipse/jgit/blame/Region;

    move-result-object v5

    invoke-static {v2, p2, v5}, Lorg/eclipse/jgit/blame/Candidate;->add(Lorg/eclipse/jgit/blame/Region;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Region;)Lorg/eclipse/jgit/blame/Region;

    move-result-object v2

    .line 216
    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/blame/Region;->slideAndShrink(I)V

    goto :goto_4d
.end method

.method private clearRegionList()Lorg/eclipse/jgit/blame/Region;
    .registers 3

    .line 266
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    const/4 v1, 0x0

    .line 267
    iput-object v1, p0, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    return-object v0
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 3

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    return-void
.end method

.method beginResult(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseBody(Lorg/eclipse/jgit/revwalk/RevObject;)V

    return-void
.end method

.method canMergeRegions(Lorg/eclipse/jgit/blame/Candidate;)Z
    .registers 4

    .line 272
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    iget-object v1, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-ne v0, v1, :cond_1a

    .line 273
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    const/4 p1, 0x1

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method copy(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/blame/Candidate;
    .registers 4

    .line 133
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceRepository:Lorg/eclipse/jgit/lib/Repository;

    iget-object v1, p0, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {p0, v0, p1, v1}, Lorg/eclipse/jgit/blame/Candidate;->create(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/blame/Candidate;

    move-result-object p1

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    iput-object v0, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    iput-object v0, p1, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    .line 136
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    iput-object v0, p1, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    .line 137
    iget v0, p0, Lorg/eclipse/jgit/blame/Candidate;->renameScore:I

    iput v0, p1, Lorg/eclipse/jgit/blame/Candidate;->renameScore:I

    return-object p1
.end method

.method create(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/blame/Candidate;
    .registers 5

    .line 129
    new-instance v0, Lorg/eclipse/jgit/blame/Candidate;

    invoke-direct {v0, p1, p2, p3}, Lorg/eclipse/jgit/blame/Candidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    return-object v0
.end method

.method getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getAuthorIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    return-object v0
.end method

.method getNextCandidate(I)Lorg/eclipse/jgit/blame/Candidate;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1
.end method

.method getParentCount()I
    .registers 2

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v0

    return v0
.end method

.method getTime()I
    .registers 2

    .line 121
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v0

    return v0
.end method

.method has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z
    .registers 3

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p1

    return p1
.end method

.method loadText(Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    invoke-static {}, Lorg/eclipse/jgit/util/LfsFactory;->getInstance()Lorg/eclipse/jgit/util/LfsFactory;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceRepository:Lorg/eclipse/jgit/lib/Repository;

    .line 143
    iget-object v2, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceBlob:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v3, 0x3

    invoke-virtual {p1, v2, v3}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    .line 144
    iget-object v2, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceRepository:Lorg/eclipse/jgit/lib/Repository;

    .line 145
    iget-object v3, p0, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->getPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 144
    invoke-static {v2, v3, v4}, Lorg/eclipse/jgit/util/LfsFactory;->getAttributesForPath(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/attributes/Attributes;

    move-result-object v2

    const-string v3, "diff"

    .line 146
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/attributes/Attributes;->get(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute;

    move-result-object v2

    .line 142
    invoke-virtual {v0, v1, p1, v2}, Lorg/eclipse/jgit/util/LfsFactory;->applySmudgeFilter(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/attributes/Attribute;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    .line 147
    new-instance v0, Lorg/eclipse/jgit/diff/RawText;

    const v1, 0x7fffffff

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    iput-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceText:Lorg/eclipse/jgit/diff/RawText;

    return-void
.end method

.method mergeRegions(Lorg/eclipse/jgit/blame/Candidate;)V
    .registers 6

    .line 280
    invoke-direct {p0}, Lorg/eclipse/jgit/blame/Candidate;->clearRegionList()Lorg/eclipse/jgit/blame/Region;

    move-result-object v0

    .line 281
    invoke-direct {p1}, Lorg/eclipse/jgit/blame/Candidate;->clearRegionList()Lorg/eclipse/jgit/blame/Region;

    move-result-object p1

    const/4 v1, 0x0

    :goto_9
    if-eqz v0, :cond_24

    if-nez p1, :cond_e

    goto :goto_24

    .line 285
    :cond_e
    iget v2, v0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    iget v3, p1, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    if-ge v2, v3, :cond_1c

    .line 286
    iget-object v2, v0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    .line 287
    invoke-static {v1, p0, v0}, Lorg/eclipse/jgit/blame/Candidate;->add(Lorg/eclipse/jgit/blame/Region;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Region;)Lorg/eclipse/jgit/blame/Region;

    move-result-object v1

    move-object v0, v2

    goto :goto_9

    .line 290
    :cond_1c
    iget-object v2, p1, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    .line 291
    invoke-static {v1, p0, p1}, Lorg/eclipse/jgit/blame/Candidate;->add(Lorg/eclipse/jgit/blame/Region;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Region;)Lorg/eclipse/jgit/blame/Region;

    move-result-object v1

    move-object p1, v2

    goto :goto_9

    :cond_24
    :goto_24
    if-eqz v0, :cond_2f

    .line 297
    iget-object p1, v0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    .line 298
    invoke-static {v1, p0, v0}, Lorg/eclipse/jgit/blame/Candidate;->add(Lorg/eclipse/jgit/blame/Region;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Region;)Lorg/eclipse/jgit/blame/Region;

    move-result-object v0

    .line 299
    iput-object p1, v0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    goto :goto_37

    .line 301
    :cond_2f
    iget-object v0, p1, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    .line 302
    invoke-static {v1, p0, p1}, Lorg/eclipse/jgit/blame/Candidate;->add(Lorg/eclipse/jgit/blame/Region;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Region;)Lorg/eclipse/jgit/blame/Region;

    move-result-object p1

    .line 303
    iput-object v0, p1, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    :goto_37
    return-void
.end method

.method remove(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 3

    .line 117
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->remove(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    return-void
.end method

.method takeBlame(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/blame/Candidate;)V
    .registers 3

    .line 151
    invoke-static {p1, p0, p2}, Lorg/eclipse/jgit/blame/Candidate;->blame(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/blame/Candidate;Lorg/eclipse/jgit/blame/Candidate;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Candidate["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 313
    iget-object v1, p0, Lorg/eclipse/jgit/blame/Candidate;->sourcePath:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    iget-object v1, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v1, :cond_28

    const-string v1, " @ "

    .line 315
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/blame/Candidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    :cond_28
    iget-object v1, p0, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    if-eqz v1, :cond_37

    const-string v1, " regions:"

    .line 317
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/blame/Candidate;->regionList:Lorg/eclipse/jgit/blame/Region;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_37
    const-string v1, "]"

    .line 318
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.blame.Candidate.BlobCandidate (org.eclipse.jgit.blame.Candidate$BlobCandidate)
.class final Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;
.super Lorg/eclipse/jgit/blame/Candidate;
.source "Candidate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/blame/Candidate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BlobCandidate"
.end annotation


# instance fields
.field description:Ljava/lang/String;

.field parent:Lorg/eclipse/jgit/blame/Candidate;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V
    .registers 5

    const/4 v0, 0x0

    .line 444
    invoke-direct {p0, p1, v0, p3}, Lorg/eclipse/jgit/blame/Candidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    .line 445
    iput-object p2, p0, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->description:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 2

    return-void
.end method

.method beginResult(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 2

    return-void
.end method

.method getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 4

    .line 491
    new-instance v0, Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v1, p0, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->description:Ljava/lang/String;

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method getNextCandidate(I)Lorg/eclipse/jgit/blame/Candidate;
    .registers 2

    .line 465
    iget-object p1, p0, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->parent:Lorg/eclipse/jgit/blame/Candidate;

    return-object p1
.end method

.method getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method getParentCount()I
    .registers 2

    .line 455
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate$BlobCandidate;->parent:Lorg/eclipse/jgit/blame/Candidate;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method getTime()I
    .registers 2

    const v0, 0x7fffffff

    return v0
.end method

.method has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method remove(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 2

    return-void
.end method

###### Class org.eclipse.jgit.blame.Candidate.HeadCandidate (org.eclipse.jgit.blame.Candidate$HeadCandidate)
.class final Lorg/eclipse/jgit/blame/Candidate$HeadCandidate;
.super Lorg/eclipse/jgit/blame/Candidate;
.source "Candidate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/blame/Candidate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HeadCandidate"
.end annotation


# instance fields
.field private parents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/treewalk/filter/PathFilter;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Lorg/eclipse/jgit/treewalk/filter/PathFilter;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 378
    invoke-direct {p0, p1, v0, p2}, Lorg/eclipse/jgit/blame/Candidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    .line 379
    iput-object p3, p0, Lorg/eclipse/jgit/blame/Candidate$HeadCandidate;->parents:Ljava/util/List;

    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 2

    return-void
.end method

.method beginResult(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 2

    return-void
.end method

.method getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 4

    .line 419
    new-instance v0, Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->blameNotCommittedYet:Ljava/lang/String;

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 394
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate$HeadCandidate;->parents:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object p1
.end method

.method getParentCount()I
    .registers 2

    .line 389
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate$HeadCandidate;->parents:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method getTime()I
    .registers 2

    const v0, 0x7fffffff

    return v0
.end method

.method has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method remove(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 2

    return-void
.end method

###### Class org.eclipse.jgit.blame.Candidate.ReverseCandidate (org.eclipse.jgit.blame.Candidate$ReverseCandidate)
.class final Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;
.super Lorg/eclipse/jgit/blame/Candidate;
.source "Candidate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/blame/Candidate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ReverseCandidate"
.end annotation


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V
    .registers 4

    .line 333
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/blame/Candidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    return-void
.end method


# virtual methods
.method create(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)Lorg/eclipse/jgit/blame/Candidate;
    .registers 5

    .line 354
    new-instance v0, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;

    check-cast p2, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    invoke-direct {v0, p1, p2, p3}, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;Lorg/eclipse/jgit/treewalk/filter/PathFilter;)V

    return-object v0
.end method

.method getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 343
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    check-cast v0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->getChild(I)Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    move-result-object p1

    return-object p1
.end method

.method getParentCount()I
    .registers 2

    .line 338
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    check-cast v0, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/blame/ReverseWalk$ReverseCommit;->getChildCount()I

    move-result v0

    return v0
.end method

.method getTime()I
    .registers 2

    .line 349
    iget-object v0, p0, Lorg/eclipse/jgit/blame/Candidate$ReverseCandidate;->sourceCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v0

    neg-int v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 359
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Reverse"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-super {p0}, Lorg/eclipse/jgit/blame/Candidate;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
