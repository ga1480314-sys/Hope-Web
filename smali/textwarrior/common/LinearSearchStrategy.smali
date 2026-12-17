###### Class textwarrior.common.LinearSearchStrategy (textwarrior.common.LinearSearchStrategy)
.class public Ltextwarrior/common/LinearSearchStrategy;
.super Ljava/lang/Object;
.source "LinearSearchStrategy.java"

# interfaces
.implements Ltextwarrior/common/SearchStrategy;


# instance fields
.field private _unitsDone:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Ltextwarrior/common/LinearSearchStrategy;->_unitsDone:I

    return-void
.end method


# virtual methods
.method protected equals(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZ)Z
    .registers 9

    .line 161
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    sub-int/2addr v0, p3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_d

    return v2

    :cond_d
    move v0, v2

    .line 167
    :goto_e
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_3d

    if-eqz p4, :cond_23

    .line 169
    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int v3, v0, p3

    invoke-virtual {p1, v3}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v3

    if-eq v1, v3, :cond_23

    return v2

    :cond_23
    if-nez p4, :cond_3a

    .line 174
    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v1

    add-int v3, v0, p3

    .line 175
    invoke-virtual {p1, v3}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    if-eq v1, v3, :cond_3a

    return v2

    :cond_3a
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_3d
    const/4 p1, 0x1

    return p1
.end method

.method public find(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I
    .registers 10

    .line 40
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_8

    return v1

    :cond_8
    if-gez p3, :cond_10

    const-string p3, "TextBuffer.find: Invalid start position"

    .line 44
    invoke-static {p3}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 47
    :cond_10
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    if-le p4, v0, :cond_1f

    const-string p4, "TextBuffer.find: Invalid end position"

    .line 48
    invoke-static {p4}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result p4

    .line 52
    :cond_1f
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x1

    invoke-static {p4, v0}, Ljava/lang/Math;->min(II)I

    move-result p4

    :goto_2e
    if-ge p3, p4, :cond_4c

    .line 55
    invoke-virtual {p0, p1, p2, p3, p5}, Ltextwarrior/common/LinearSearchStrategy;->equals(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZ)Z

    move-result v0

    if-eqz v0, :cond_43

    if-eqz p6, :cond_4c

    .line 56
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, p1, p3, v0}, Ltextwarrior/common/LinearSearchStrategy;->isSandwichedByWhitespace(Ltextwarrior/common/DocumentProvider;II)Z

    move-result v0

    if-eqz v0, :cond_43

    goto :goto_4c

    :cond_43
    add-int/lit8 p3, p3, 0x1

    .line 61
    iget v0, p0, Ltextwarrior/common/LinearSearchStrategy;->_unitsDone:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ltextwarrior/common/LinearSearchStrategy;->_unitsDone:I

    goto :goto_2e

    :cond_4c
    :goto_4c
    if-ge p3, p4, :cond_4f

    return p3

    :cond_4f
    return v1
.end method

.method public findBackwards(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I
    .registers 10

    .line 92
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_8

    return v1

    .line 95
    :cond_8
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    if-lt p3, v0, :cond_19

    const-string p3, "Invalid start position given to TextBuffer.find"

    .line 96
    invoke-static {p3}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    .line 97
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    :cond_19
    if-ge p4, v1, :cond_21

    const-string p4, "Invalid end position given to TextBuffer.find"

    .line 100
    invoke-static {p4}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    move p4, v1

    .line 103
    :cond_21
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    :goto_2e
    if-le p3, p4, :cond_46

    .line 105
    invoke-virtual {p0, p1, p2, p3, p5}, Ltextwarrior/common/LinearSearchStrategy;->equals(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZ)Z

    move-result v0

    if-eqz v0, :cond_43

    if-eqz p6, :cond_46

    .line 106
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, p1, p3, v0}, Ltextwarrior/common/LinearSearchStrategy;->isSandwichedByWhitespace(Ltextwarrior/common/DocumentProvider;II)Z

    move-result v0

    if-eqz v0, :cond_43

    goto :goto_46

    :cond_43
    add-int/lit8 p3, p3, -0x1

    goto :goto_2e

    :cond_46
    :goto_46
    if-le p3, p4, :cond_49

    return p3

    :cond_49
    return v1
.end method

.method public getProgress()I
    .registers 2

    .line 18
    iget v0, p0, Ltextwarrior/common/LinearSearchStrategy;->_unitsDone:I

    return v0
.end method

.method protected isSandwichedByWhitespace(Ltextwarrior/common/DocumentProvider;II)Z
    .registers 7

    .line 190
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    const/4 v1, 0x1

    if-nez p2, :cond_9

    move v2, v1

    goto :goto_13

    :cond_9
    add-int/lit8 v2, p2, -0x1

    .line 193
    invoke-virtual {p1, v2}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ltextwarrior/common/Language;->isWhitespace(C)Z

    move-result v2

    :goto_13
    add-int/2addr p2, p3

    .line 196
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result p3

    if-ne p2, p3, :cond_1c

    move p1, v1

    goto :goto_24

    .line 198
    :cond_1c
    invoke-virtual {p1, p2}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result p1

    invoke-virtual {v0, p1}, Ltextwarrior/common/Language;->isWhitespace(C)Z

    move-result p1

    :goto_24
    if-eqz v2, :cond_29

    if-eqz p1, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v1, 0x0

    :goto_2a
    return v1
.end method

.method public replaceAll(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;Ljava/lang/String;IZZ)Ltextwarrior/common/Pair;
    .registers 22

    move-object v7, p0

    move-object/from16 v8, p1

    const/4 v9, 0x0

    .line 127
    iput v9, v7, Ltextwarrior/common/LinearSearchStrategy;->_unitsDone:I

    .line 129
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v10

    const/4 v3, 0x0

    .line 130
    invoke-virtual/range {p1 .. p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v4

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-virtual/range {v0 .. v6}, Ltextwarrior/common/LinearSearchStrategy;->find(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I

    move-result v0

    .line 132
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    .line 134
    invoke-virtual/range {p1 .. p1}, Ltextwarrior/common/DocumentProvider;->beginBatchEdit()V

    move v1, v0

    move v2, v9

    move/from16 v0, p4

    :goto_27
    const/4 v3, -0x1

    if-eq v1, v3, :cond_66

    .line 136
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v8, v1, v3, v11, v12}, Ltextwarrior/common/DocumentProvider;->deleteAt(IIJ)V

    .line 137
    invoke-virtual {v8, v10, v1, v11, v12}, Ltextwarrior/common/DocumentProvider;->insertBefore([CIJ)V

    if-ge v1, v0, :cond_40

    .line 141
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v3, v4

    add-int/2addr v0, v3

    :cond_40
    move v13, v0

    add-int/lit8 v14, v2, 0x1

    .line 144
    iget v0, v7, Ltextwarrior/common/LinearSearchStrategy;->_unitsDone:I

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v7, Ltextwarrior/common/LinearSearchStrategy;->_unitsDone:I

    .line 148
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    add-int v3, v1, v0

    .line 149
    invoke-virtual/range {p1 .. p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v4

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v5, p5

    move/from16 v6, p6

    .line 145
    invoke-virtual/range {v0 .. v6}, Ltextwarrior/common/LinearSearchStrategy;->find(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I

    move-result v1

    move v0, v13

    move v2, v14

    goto :goto_27

    .line 153
    :cond_66
    invoke-virtual/range {p1 .. p1}, Ltextwarrior/common/DocumentProvider;->endBatchEdit()V

    .line 155
    new-instance v1, Ltextwarrior/common/Pair;

    invoke-static {v0, v9}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {v1, v2, v0}, Ltextwarrior/common/Pair;-><init>(II)V

    return-object v1
.end method

.method public wrappedFind(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZZ)I
    .registers 14

    .line 26
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Ltextwarrior/common/LinearSearchStrategy;->find(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I

    move-result v0

    if-gez v0, :cond_1b

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v5, p3

    move v6, p4

    move v7, p5

    .line 30
    invoke-virtual/range {v1 .. v7}, Ltextwarrior/common/LinearSearchStrategy;->find(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I

    move-result v0

    :cond_1b
    return v0
.end method

.method public wrappedFindBackwards(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IZZ)I
    .registers 14

    const/4 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v5, p4

    move v6, p5

    .line 77
    invoke-virtual/range {v0 .. v6}, Ltextwarrior/common/LinearSearchStrategy;->findBackwards(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I

    move-result v0

    if-gez v0, :cond_1d

    .line 81
    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->docLength()I

    move-result v0

    add-int/lit8 v4, v0, -0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v1 .. v7}, Ltextwarrior/common/LinearSearchStrategy;->findBackwards(Ltextwarrior/common/DocumentProvider;Ljava/lang/String;IIZZ)I

    move-result v0

    :cond_1d
    return v0
.end method
