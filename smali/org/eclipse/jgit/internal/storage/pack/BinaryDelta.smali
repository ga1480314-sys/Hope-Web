###### Class org.eclipse.jgit.internal.storage.pack.BinaryDelta (org.eclipse.jgit.internal.storage.pack.BinaryDelta)
.class public Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;
.super Ljava/lang/Object;
.source "BinaryDelta.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final apply([B[B)[B
    .registers 3

    const/4 v0, 0x0

    .line 85
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->apply([B[B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final apply([B[B[B)[B
    .registers 10

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_4
    add-int/lit8 v4, v1, 0x1

    .line 111
    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    and-int/lit8 v5, v1, 0x7f

    shl-int/2addr v5, v3

    or-int/2addr v2, v5

    add-int/lit8 v3, v3, 0x7

    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_db

    .line 115
    array-length v1, p0

    if-ne v1, v2, :cond_cf

    move v1, v0

    move v2, v1

    :goto_19
    add-int/lit8 v3, v4, 0x1

    .line 124
    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    and-int/lit8 v5, v4, 0x7f

    shl-int/2addr v5, v2

    or-int/2addr v1, v5

    add-int/lit8 v2, v2, 0x7

    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_cc

    if-nez p2, :cond_2e

    .line 130
    new-array p2, v1, [B

    goto :goto_31

    .line 131
    :cond_2e
    array-length v2, p2

    if-ne v2, v1, :cond_c0

    :goto_31
    move v1, v0

    .line 136
    :goto_32
    array-length v2, p1

    if-lt v3, v2, :cond_36

    return-object p2

    :cond_36
    add-int/lit8 v2, v3, 0x1

    .line 137
    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 v4, v3, 0x80

    if-eqz v4, :cond_aa

    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_4b

    add-int/lit8 v4, v2, 0x1

    .line 145
    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    goto :goto_4d

    :cond_4b
    move v4, v2

    move v2, v0

    :goto_4d
    and-int/lit8 v5, v3, 0x2

    if-eqz v5, :cond_5b

    add-int/lit8 v5, v4, 0x1

    .line 147
    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v2, v4

    move v4, v5

    :cond_5b
    and-int/lit8 v5, v3, 0x4

    if-eqz v5, :cond_69

    add-int/lit8 v5, v4, 0x1

    .line 149
    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v2, v4

    move v4, v5

    :cond_69
    and-int/lit8 v5, v3, 0x8

    if-eqz v5, :cond_77

    add-int/lit8 v5, v4, 0x1

    .line 151
    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    or-int/2addr v2, v4

    move v4, v5

    :cond_77
    and-int/lit8 v5, v3, 0x10

    if-eqz v5, :cond_82

    add-int/lit8 v5, v4, 0x1

    .line 155
    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    goto :goto_84

    :cond_82
    move v5, v4

    move v4, v0

    :goto_84
    and-int/lit8 v6, v3, 0x20

    if-eqz v6, :cond_92

    add-int/lit8 v6, v5, 0x1

    .line 157
    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    move v5, v6

    :cond_92
    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_a0

    add-int/lit8 v3, v5, 0x1

    .line 159
    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    goto :goto_a1

    :cond_a0
    move v3, v5

    :goto_a1
    if-nez v4, :cond_a5

    const/high16 v4, 0x10000

    .line 163
    :cond_a5
    invoke-static {p0, v2, p2, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, v4

    goto :goto_32

    :cond_aa
    if-eqz v3, :cond_b4

    .line 169
    invoke-static {p1, v2, p2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v3

    add-int/2addr v1, v3

    move v3, v2

    goto/16 :goto_32

    .line 176
    :cond_b4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 177
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->unsupportedCommand0:Ljava/lang/String;

    .line 176
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 132
    :cond_c0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 133
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->resultLengthIncorrect:Ljava/lang/String;

    .line 132
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_cc
    move v4, v3

    goto/16 :goto_19

    .line 116
    :cond_cf
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 117
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->baseLengthIncorrect:Ljava/lang/String;

    .line 116
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_db
    move v1, v4

    goto/16 :goto_4
.end method

.method public static format([B)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    .line 192
    invoke-static {p0, v0}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->format([BZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static format([BZ)Ljava/lang/String;
    .registers 13

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move v4, v1

    move v7, v4

    move-wide v5, v2

    :goto_b
    add-int/lit8 v8, v4, 0x1

    .line 212
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    and-int/lit8 v9, v4, 0x7f

    int-to-long v9, v9

    shl-long/2addr v9, v7

    or-long/2addr v5, v9

    add-int/lit8 v7, v7, 0x7

    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_fe

    move v4, v1

    :goto_1d
    add-int/lit8 v7, v8, 0x1

    .line 220
    aget-byte v8, p0, v8

    and-int/lit16 v8, v8, 0xff

    and-int/lit8 v9, v8, 0x7f

    int-to-long v9, v9

    shl-long/2addr v9, v4

    or-long/2addr v2, v9

    add-int/lit8 v4, v4, 0x7

    and-int/lit16 v8, v8, 0x80

    if-nez v8, :cond_fb

    if-eqz p1, :cond_45

    const-string p1, "DELTA( BASE="

    .line 226
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " RESULT="

    .line 228
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " )\n"

    .line 230
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    :cond_45
    :goto_45
    array-length p1, p0

    if-lt v7, p1, :cond_4d

    .line 283
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4d
    add-int/lit8 p1, v7, 0x1

    .line 234
    aget-byte v2, p0, v7

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v3, v2, 0x80

    const-string v4, ")\n"

    if-eqz v3, :cond_d4

    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_64

    add-int/lit8 v3, p1, 0x1

    .line 242
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    goto :goto_66

    :cond_64
    move v3, p1

    move p1, v1

    :goto_66
    and-int/lit8 v5, v2, 0x2

    if-eqz v5, :cond_74

    add-int/lit8 v5, v3, 0x1

    .line 244
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr p1, v3

    move v3, v5

    :cond_74
    and-int/lit8 v5, v2, 0x4

    if-eqz v5, :cond_82

    add-int/lit8 v5, v3, 0x1

    .line 246
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr p1, v3

    move v3, v5

    :cond_82
    and-int/lit8 v5, v2, 0x8

    if-eqz v5, :cond_90

    add-int/lit8 v5, v3, 0x1

    .line 248
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr p1, v3

    move v3, v5

    :cond_90
    and-int/lit8 v5, v2, 0x10

    if-eqz v5, :cond_9b

    add-int/lit8 v5, v3, 0x1

    .line 252
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    goto :goto_9d

    :cond_9b
    move v5, v3

    move v3, v1

    :goto_9d
    and-int/lit8 v6, v2, 0x20

    if-eqz v6, :cond_ab

    add-int/lit8 v6, v5, 0x1

    .line 254
    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v3, v5

    move v5, v6

    :cond_ab
    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_ba

    add-int/lit8 v2, v5, 0x1

    .line 256
    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v3, v5

    move v7, v2

    goto :goto_bb

    :cond_ba
    move v7, v5

    :goto_bb
    if-nez v3, :cond_bf

    const/high16 v3, 0x10000

    :cond_bf
    const-string v2, "  COPY  ("

    .line 260
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    .line 262
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 264
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_45

    :cond_d4
    if-eqz v2, :cond_ef

    const-string v3, "  INSERT("

    .line 269
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    sget-object v3, Lorg/eclipse/jgit/util/QuotedString;->GIT_PATH:Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;

    add-int v7, p1, v2

    invoke-static {p0, p1, v7}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_45

    .line 278
    :cond_ef
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 279
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->unsupportedCommand0:Ljava/lang/String;

    .line 278
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_fb
    move v8, v7

    goto/16 :goto_1d

    :cond_fe
    move v4, v8

    goto/16 :goto_b
.end method

.method public static getBaseSize([B)J
    .registers 8

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    move-wide v2, v1

    move v1, v0

    :goto_5
    add-int/lit8 v4, v0, 0x1

    .line 39
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    and-int/lit8 v5, v0, 0x7f

    int-to-long v5, v5

    shl-long/2addr v5, v1

    or-long/2addr v2, v5

    add-int/lit8 v1, v1, 0x7

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_17

    return-wide v2

    :cond_17
    move v0, v4

    goto :goto_5
.end method

.method public static getResultSize([B)J
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    add-int/lit8 v2, v1, 0x1

    .line 60
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_22

    const-wide/16 v3, 0x0

    :goto_e
    add-int/lit8 v1, v2, 0x1

    .line 66
    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    and-int/lit8 v5, v2, 0x7f

    int-to-long v5, v5

    shl-long/2addr v5, v0

    or-long/2addr v3, v5

    add-int/lit8 v0, v0, 0x7

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_20

    return-wide v3

    :cond_20
    move v2, v1

    goto :goto_e

    :cond_22
    move v1, v2

    goto :goto_2
.end method
