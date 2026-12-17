###### Class org.apache.tools.ant.types.selectors.SelectorUtils (org.apache.tools.ant.types.selectors.SelectorUtils)
.class public final Lorg/apache/tools/ant/types/selectors/SelectorUtils;
.super Ljava/lang/Object;
.source "SelectorUtils.java"


# static fields
.field public static final DEEP_TREE_MATCH:Ljava/lang/String; = "**"

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field private static final instance:Lorg/apache/tools/ant/types/selectors/SelectorUtils;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->instance:Lorg/apache/tools/ant/types/selectors/SelectorUtils;

    .line 47
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static allStars([CII)Z
    .registers 5

    :goto_0
    if-gt p1, p2, :cond_d

    .line 466
    aget-char v0, p0, p1

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_d
    const/4 p0, 0x1

    return p0
.end method

.method private static different(ZCC)Z
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_7

    if-eq p1, p2, :cond_12

    goto :goto_13

    .line 477
    :cond_7
    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p0

    invoke-static {p2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    if-eq p0, p1, :cond_12

    goto :goto_13

    :cond_12
    move v0, v1

    :goto_13
    return v0
.end method

.method public static getInstance()Lorg/apache/tools/ant/types/selectors/SelectorUtils;
    .registers 1

    .line 60
    sget-object v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->instance:Lorg/apache/tools/ant/types/selectors/SelectorUtils;

    return-object v0
.end method

.method public static hasWildcards(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "*"

    .line 652
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method public static isOutOfDate(Ljava/io/File;Ljava/io/File;I)Z
    .registers 7

    .line 581
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 582
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    int-to-long v2, p2

    sub-long/2addr v0, v2

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    cmp-long p0, v0, p0

    if-lez p0, :cond_1c

    :cond_1a
    const/4 p0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    :goto_1d
    return p0
.end method

.method public static isOutOfDate(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;I)Z
    .registers 5

    int-to-long v0, p2

    .line 601
    invoke-static {p0, p1, v0, v1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->isOutOfDate(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;J)Z

    move-result p0

    return p0
.end method

.method public static isOutOfDate(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;J)Z
    .registers 9

    .line 619
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v0

    .line 620
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v2

    .line 621
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result p0

    if-eqz p0, :cond_1f

    const-wide/16 p0, 0x0

    cmp-long v4, v0, p0

    if-eqz v4, :cond_1d

    cmp-long p0, v2, p0

    if-eqz p0, :cond_1d

    sub-long/2addr v0, p2

    cmp-long p0, v0, v2

    if-lez p0, :cond_1f

    :cond_1d
    const/4 p0, 0x1

    goto :goto_20

    :cond_1f
    const/4 p0, 0x0

    :goto_20
    return p0
.end method

.method public static match(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x1

    .line 327
    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static match(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 20

    move/from16 v0, p2

    .line 349
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    .line 350
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    .line 352
    array-length v3, v1

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    .line 354
    array-length v5, v2

    sub-int/2addr v5, v4

    .line 357
    array-length v6, v1

    const/4 v7, 0x0

    move v8, v7

    :goto_12
    const/16 v9, 0x2a

    if-ge v8, v6, :cond_1f

    aget-char v10, v1, v8

    if-ne v10, v9, :cond_1c

    move v6, v4

    goto :goto_20

    :cond_1c
    add-int/lit8 v8, v8, 0x1

    goto :goto_12

    :cond_1f
    move v6, v7

    :goto_20
    const/16 v8, 0x3f

    if-nez v6, :cond_3b

    if-eq v3, v5, :cond_27

    return v7

    :cond_27
    move v5, v7

    :goto_28
    if-gt v5, v3, :cond_3a

    .line 370
    aget-char v6, v1, v5

    if-eq v6, v8, :cond_37

    .line 371
    aget-char v9, v2, v5

    invoke-static {v0, v6, v9}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->different(ZCC)Z

    move-result v6

    if-eqz v6, :cond_37

    return v7

    :cond_37
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    :cond_3a
    return v4

    :cond_3b
    if-nez v3, :cond_3e

    return v4

    :cond_3e
    move v6, v7

    move v10, v6

    .line 384
    :goto_40
    aget-char v11, v1, v6

    if-eq v11, v9, :cond_57

    if-le v10, v5, :cond_47

    goto :goto_57

    :cond_47
    if-eq v11, v8, :cond_52

    .line 388
    aget-char v12, v2, v10

    .line 389
    invoke-static {v0, v11, v12}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->different(ZCC)Z

    move-result v11

    if-eqz v11, :cond_52

    return v7

    :cond_52
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v10, v10, 0x1

    goto :goto_40

    :cond_57
    :goto_57
    if-le v10, v5, :cond_5e

    .line 398
    invoke-static {v1, v6, v3}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->allStars([CII)Z

    move-result v0

    return v0

    .line 403
    :cond_5e
    :goto_5e
    aget-char v11, v1, v3

    if-eq v11, v9, :cond_75

    if-le v10, v5, :cond_65

    goto :goto_75

    :cond_65
    if-eq v11, v8, :cond_70

    .line 407
    aget-char v12, v2, v5

    invoke-static {v0, v11, v12}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->different(ZCC)Z

    move-result v11

    if-eqz v11, :cond_70

    return v7

    :cond_70
    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v5, v5, -0x1

    goto :goto_5e

    :cond_75
    :goto_75
    if-le v10, v5, :cond_7c

    .line 416
    invoke-static {v1, v6, v3}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->allStars([CII)Z

    move-result v0

    return v0

    :cond_7c
    :goto_7c
    if-eq v6, v3, :cond_cf

    if-gt v10, v5, :cond_cf

    add-int/lit8 v11, v6, 0x1

    move v12, v11

    :goto_83
    const/4 v13, -0x1

    if-gt v12, v3, :cond_8e

    .line 424
    aget-char v14, v1, v12

    if-ne v14, v9, :cond_8b

    goto :goto_8f

    :cond_8b
    add-int/lit8 v12, v12, 0x1

    goto :goto_83

    :cond_8e
    move v12, v13

    :goto_8f
    if-ne v12, v11, :cond_93

    move v6, v11

    goto :goto_7c

    :cond_93
    sub-int v11, v12, v6

    sub-int/2addr v11, v4

    sub-int v14, v5, v10

    add-int/2addr v14, v4

    move v15, v7

    :goto_9a
    sub-int v9, v14, v11

    if-gt v15, v9, :cond_c3

    move v9, v7

    :goto_9f
    if-ge v9, v11, :cond_c1

    add-int v16, v6, v9

    add-int/lit8 v16, v16, 0x1

    .line 442
    aget-char v4, v1, v16

    if-eq v4, v8, :cond_bb

    add-int v16, v10, v15

    add-int v16, v16, v9

    .line 443
    aget-char v8, v2, v16

    invoke-static {v0, v4, v8}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->different(ZCC)Z

    move-result v4

    if-eqz v4, :cond_bb

    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x1

    const/16 v8, 0x3f

    goto :goto_9a

    :cond_bb
    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x1

    const/16 v8, 0x3f

    goto :goto_9f

    :cond_c1
    add-int/2addr v10, v15

    goto :goto_c4

    :cond_c3
    move v10, v13

    :goto_c4
    if-ne v10, v13, :cond_c7

    return v7

    :cond_c7
    add-int/2addr v10, v11

    move v6, v12

    const/4 v4, 0x1

    const/16 v8, 0x3f

    const/16 v9, 0x2a

    goto :goto_7c

    .line 461
    :cond_cf
    invoke-static {v1, v6, v3}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->allStars([CII)Z

    move-result v0

    return v0
.end method

.method public static matchPath(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 179
    invoke-static {p0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 180
    invoke-static {p1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPath([Ljava/lang/String;[Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static matchPath(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 3

    .line 203
    invoke-static {p0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 204
    invoke-static {p1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPath([Ljava/lang/String;[Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static matchPath([Ljava/lang/String;[Ljava/lang/String;Z)Z
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 214
    array-length v3, v0

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    .line 216
    array-length v5, v1

    sub-int/2addr v5, v4

    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_e
    const-string v9, "**"

    if-gt v7, v3, :cond_2b

    if-gt v8, v5, :cond_2b

    .line 220
    aget-object v10, v0, v7

    .line 221
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1d

    goto :goto_2b

    .line 224
    :cond_1d
    aget-object v9, v1, v8

    invoke-static {v10, v9, v2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_26

    return v6

    :cond_26
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_e

    :cond_2b
    :goto_2b
    if-le v8, v5, :cond_3c

    :goto_2d
    if-gt v7, v3, :cond_3b

    .line 233
    aget-object v1, v0, v7

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v6

    :cond_38
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    :cond_3b
    return v4

    :cond_3c
    if-le v7, v3, :cond_3f

    return v6

    :cond_3f
    :goto_3f
    if-gt v7, v3, :cond_5a

    if-gt v8, v5, :cond_5a

    .line 246
    aget-object v10, v0, v3

    .line 247
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4c

    goto :goto_5a

    .line 250
    :cond_4c
    aget-object v11, v1, v5

    invoke-static {v10, v11, v2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_55

    return v6

    :cond_55
    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v5, v5, -0x1

    goto :goto_3f

    :cond_5a
    :goto_5a
    if-le v8, v5, :cond_6b

    :goto_5c
    if-gt v7, v3, :cond_6a

    .line 259
    aget-object v1, v0, v7

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    return v6

    :cond_67
    add-int/lit8 v7, v7, 0x1

    goto :goto_5c

    :cond_6a
    return v4

    :cond_6b
    :goto_6b
    if-eq v7, v3, :cond_bd

    if-gt v8, v5, :cond_bd

    add-int/lit8 v10, v7, 0x1

    move v11, v10

    :goto_72
    const/4 v12, -0x1

    if-gt v11, v3, :cond_81

    .line 269
    aget-object v13, v0, v11

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7e

    goto :goto_82

    :cond_7e
    add-int/lit8 v11, v11, 0x1

    goto :goto_72

    :cond_81
    move v11, v12

    :goto_82
    if-ne v11, v10, :cond_86

    move v7, v10

    goto :goto_6b

    :cond_86
    sub-int v10, v11, v7

    sub-int/2addr v10, v4

    sub-int v13, v5, v8

    add-int/2addr v13, v4

    move v14, v6

    :goto_8d
    sub-int v15, v13, v10

    if-gt v14, v15, :cond_b2

    move v15, v6

    :goto_92
    if-ge v15, v10, :cond_b0

    add-int v16, v7, v15

    add-int/lit8 v16, v16, 0x1

    .line 287
    aget-object v4, v0, v16

    add-int v16, v8, v14

    add-int v16, v16, v15

    .line 288
    aget-object v6, v1, v16

    .line 289
    invoke-static {v4, v6, v2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_ab

    add-int/lit8 v14, v14, 0x1

    const/4 v4, 0x1

    const/4 v6, 0x0

    goto :goto_8d

    :cond_ab
    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x1

    const/4 v6, 0x0

    goto :goto_92

    :cond_b0
    add-int/2addr v8, v14

    goto :goto_b3

    :cond_b2
    move v8, v12

    :goto_b3
    if-ne v8, v12, :cond_b7

    const/4 v4, 0x0

    return v4

    :cond_b7
    const/4 v4, 0x0

    add-int/2addr v8, v10

    move v6, v4

    move v7, v11

    const/4 v4, 0x1

    goto :goto_6b

    :cond_bd
    move v4, v6

    :goto_be
    if-gt v7, v3, :cond_cc

    .line 305
    aget-object v1, v0, v7

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c9

    return v4

    :cond_c9
    add-int/lit8 v7, v7, 0x1

    goto :goto_be

    :cond_cc
    const/4 v1, 0x1

    return v1
.end method

.method public static matchPatternStart(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x1

    .line 80
    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPatternStart(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static matchPatternStart(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 107
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    .line 108
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eq v0, v1, :cond_10

    const/4 p0, 0x0

    return p0

    .line 112
    :cond_10
    invoke-static {p0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 113
    invoke-static {p1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 114
    invoke-static {p0, p1, p2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPatternStart([Ljava/lang/String;[Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static matchPatternStart([Ljava/lang/String;[Ljava/lang/String;Z)Z
    .registers 11

    .line 139
    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 141
    array-length v2, p1

    sub-int/2addr v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_8
    if-gt v4, v0, :cond_25

    if-gt v5, v2, :cond_25

    .line 145
    aget-object v6, p0, v4

    const-string v7, "**"

    .line 146
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_17

    goto :goto_25

    .line 149
    :cond_17
    aget-object v7, p1, v5

    invoke-static {v6, v7, p2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_20

    return v3

    :cond_20
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_25
    :goto_25
    if-gt v5, v2, :cond_2b

    if-gt v4, v0, :cond_2a

    goto :goto_2b

    :cond_2a
    move v1, v3

    :cond_2b
    :goto_2b
    return v1
.end method

.method public static removeWhitespace(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 636
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_1a

    .line 638
    new-instance v1, Ljava/util/StringTokenizer;

    invoke-direct {v1, p0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 639
    :goto_c
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 640
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_c

    .line 643
    :cond_1a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static rtrimWildcardTokens(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 661
    new-instance v0, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->rtrimWildcardTokens()Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    move-result-object p0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static tokenizePath(Ljava/lang/String;)Ljava/util/Vector;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 489
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-static {p0, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePath(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Vector;

    move-result-object p0

    return-object p0
.end method

.method public static tokenizePath(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Vector;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 502
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 503
    invoke-static {p0}, Lorg/apache/tools/ant/util/FileUtils;->isAbsolutePath(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 504
    sget-object v1, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v1, p0}, Lorg/apache/tools/ant/util/FileUtils;->dissect(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 505
    aget-object v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    .line 506
    aget-object p0, p0, v1

    .line 508
    :cond_1a
    new-instance v1, Ljava/util/StringTokenizer;

    invoke-direct {v1, p0, p1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    :goto_1f
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p0

    if-eqz p0, :cond_2d

    .line 510
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1f

    :cond_2d
    return-object v0
.end method

.method static tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;
    .registers 10

    .line 521
    invoke-static {p0}, Lorg/apache/tools/ant/util/FileUtils;->isAbsolutePath(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_13

    .line 522
    sget-object v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/util/FileUtils;->dissect(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 523
    aget-object v0, p0, v1

    .line 524
    aget-object p0, p0, v2

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    .line 526
    :goto_14
    sget-char v3, Ljava/io/File;->separatorChar:C

    .line 528
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    move v5, v1

    move v6, v5

    move v7, v6

    :goto_1d
    if-ge v5, v4, :cond_2e

    .line 531
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-ne v8, v3, :cond_2b

    if-eq v5, v6, :cond_29

    add-int/lit8 v7, v7, 0x1

    :cond_29
    add-int/lit8 v6, v5, 0x1

    :cond_2b
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    :cond_2e
    if-eq v4, v6, :cond_32

    add-int/lit8 v7, v7, 0x1

    :cond_32
    if-nez v0, :cond_36

    move v5, v1

    goto :goto_37

    :cond_36
    move v5, v2

    :goto_37
    add-int/2addr v7, v5

    .line 541
    new-array v5, v7, [Ljava/lang/String;

    if-eqz v0, :cond_3f

    .line 544
    aput-object v0, v5, v1

    goto :goto_40

    :cond_3f
    move v2, v1

    :goto_40
    move v0, v1

    :goto_41
    if-ge v1, v4, :cond_59

    .line 551
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v3, :cond_56

    if-eq v1, v0, :cond_54

    .line 553
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v6, v2, 0x1

    .line 554
    aput-object v0, v5, v2

    move v2, v6

    :cond_54
    add-int/lit8 v0, v1, 0x1

    :cond_56
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    :cond_59
    if-eq v4, v0, :cond_61

    .line 560
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 561
    aput-object p0, v5, v2

    :cond_61
    return-object v5
.end method
