###### Class org.eclipse.jgit.ignore.internal.PathMatcher (org.eclipse.jgit.ignore.internal.PathMatcher)
.class public Lorg/eclipse/jgit/ignore/internal/PathMatcher;
.super Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;
.source "PathMatcher.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$ignore$internal$Strings$PatternState:[I

.field private static final WILD_NO_DIRECTORY:Lorg/eclipse/jgit/ignore/internal/WildMatcher;

.field private static final WILD_ONLY_DIRECTORY:Lorg/eclipse/jgit/ignore/internal/WildMatcher;


# instance fields
.field private final beginning:Z

.field private final matchers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/ignore/IMatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final slash:C


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$ignore$internal$Strings$PatternState()[I
    .registers 3

    .line 30
    sget-object v0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->$SWITCH_TABLE$org$eclipse$jgit$ignore$internal$Strings$PatternState:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->values()[Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->COMPLEX:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->LEADING_ASTERISK_ONLY:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->NONE:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->TRAILING_ASTERISK_ONLY:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    invoke-virtual {v1}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->$SWITCH_TABLE$org$eclipse$jgit$ignore$internal$Strings$PatternState:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 32
    new-instance v0, Lorg/eclipse/jgit/ignore/internal/WildMatcher;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/ignore/internal/WildMatcher;-><init>(Z)V

    sput-object v0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->WILD_NO_DIRECTORY:Lorg/eclipse/jgit/ignore/internal/WildMatcher;

    .line 34
    new-instance v0, Lorg/eclipse/jgit/ignore/internal/WildMatcher;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/ignore/internal/WildMatcher;-><init>(Z)V

    sput-object v0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->WILD_ONLY_DIRECTORY:Lorg/eclipse/jgit/ignore/internal/WildMatcher;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/Character;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;-><init>(Ljava/lang/String;Z)V

    .line 47
    invoke-static {p2}, Lorg/eclipse/jgit/ignore/internal/Strings;->getPathSeparator(Ljava/lang/Character;)C

    move-result v0

    iput-char v0, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->slash:C

    .line 48
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-nez v1, :cond_11

    const/4 v1, 0x1

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    iput-boolean v1, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->beginning:Z

    .line 49
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->isSimplePathWithSegments(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 p1, 0x0

    .line 50
    iput-object p1, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    goto :goto_28

    .line 52
    :cond_1e
    invoke-static {p1, v0}, Lorg/eclipse/jgit/ignore/internal/Strings;->split(Ljava/lang/String;C)Ljava/util/List;

    move-result-object p1

    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->createMatchers(Ljava/util/List;Ljava/lang/Character;Z)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    :goto_28
    return-void
.end method

.method private static createMatchers(Ljava/util/List;Ljava/lang/Character;Z)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Character;",
            "Z)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/ignore/IMatcher;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 65
    :goto_b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_12

    return-object v0

    .line 66
    :cond_12
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 68
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    if-ne v2, v4, :cond_22

    move v4, v5

    goto :goto_23

    :cond_22
    move v4, v1

    .line 67
    :goto_23
    invoke-static {v3, p1, p2, v4}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->createNameMatcher0(Ljava/lang/String;Ljava/lang/Character;ZZ)Lorg/eclipse/jgit/ignore/IMatcher;

    move-result-object v3

    if-lez v2, :cond_48

    .line 70
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/ignore/IMatcher;

    .line 71
    invoke-static {v3}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->isWild(Lorg/eclipse/jgit/ignore/IMatcher;)Z

    move-result v6

    if-eqz v6, :cond_48

    invoke-static {v4}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->isWild(Lorg/eclipse/jgit/ignore/IMatcher;)Z

    move-result v4

    if-eqz v4, :cond_48

    .line 74
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-interface {v0, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 77
    :cond_48
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_b
.end method

.method private static createNameMatcher0(Ljava/lang/String;Ljava/lang/Character;ZZ)Lorg/eclipse/jgit/ignore/IMatcher;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    const-string v0, "**"

    .line 134
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    const-string v0, "/**"

    .line 135
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_40

    .line 139
    :cond_11
    invoke-static {p0}, Lorg/eclipse/jgit/ignore/internal/Strings;->checkWildCards(Ljava/lang/String;)Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    move-result-object p3

    .line 140
    invoke-static {}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->$SWITCH_TABLE$org$eclipse$jgit$ignore$internal$Strings$PatternState()[I

    move-result-object v0

    invoke-virtual {p3}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->ordinal()I

    move-result p3

    aget p3, v0, p3

    const/4 v0, 0x1

    if-eq p3, v0, :cond_3a

    const/4 v1, 0x2

    if-eq p3, v1, :cond_34

    const/4 v1, 0x3

    if-eq p3, v1, :cond_2e

    .line 148
    new-instance p3, Lorg/eclipse/jgit/ignore/internal/NameMatcher;

    invoke-direct {p3, p0, p1, p2, v0}, Lorg/eclipse/jgit/ignore/internal/NameMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;ZZ)V

    return-object p3

    .line 146
    :cond_2e
    new-instance p3, Lorg/eclipse/jgit/ignore/internal/WildCardMatcher;

    invoke-direct {p3, p0, p1, p2}, Lorg/eclipse/jgit/ignore/internal/WildCardMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;Z)V

    return-object p3

    .line 144
    :cond_34
    new-instance p3, Lorg/eclipse/jgit/ignore/internal/TrailingAsteriskMatcher;

    invoke-direct {p3, p0, p1, p2}, Lorg/eclipse/jgit/ignore/internal/TrailingAsteriskMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;Z)V

    return-object p3

    .line 142
    :cond_3a
    new-instance p3, Lorg/eclipse/jgit/ignore/internal/LeadingAsteriskMatcher;

    invoke-direct {p3, p0, p1, p2}, Lorg/eclipse/jgit/ignore/internal/LeadingAsteriskMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;Z)V

    return-object p3

    :cond_40
    :goto_40
    if-eqz p2, :cond_47

    if-eqz p3, :cond_47

    .line 136
    sget-object p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->WILD_ONLY_DIRECTORY:Lorg/eclipse/jgit/ignore/internal/WildMatcher;

    goto :goto_49

    .line 137
    :cond_47
    sget-object p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->WILD_NO_DIRECTORY:Lorg/eclipse/jgit/ignore/internal/WildMatcher;

    :goto_49
    return-object p0
.end method

.method public static createPathMatcher(Ljava/lang/String;Ljava/lang/Character;Z)Lorg/eclipse/jgit/ignore/IMatcher;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    .line 98
    invoke-static {p0}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 99
    invoke-static {p1}, Lorg/eclipse/jgit/ignore/internal/Strings;->getPathSeparator(Ljava/lang/Character;)C

    move-result v0

    const/4 v1, 0x1

    .line 101
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-lez v0, :cond_1c

    .line 102
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_1c

    .line 103
    new-instance v0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;Z)V

    return-object v0

    .line 104
    :cond_1c
    invoke-static {p0, p1, p2, v1}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->createNameMatcher0(Ljava/lang/String;Ljava/lang/Character;ZZ)Lorg/eclipse/jgit/ignore/IMatcher;

    move-result-object p0

    return-object p0
.end method

.method private isSimplePathWithSegments(Ljava/lang/String;)Z
    .registers 4

    .line 57
    invoke-static {p1}, Lorg/eclipse/jgit/ignore/internal/Strings;->isWildCard(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    const/16 v0, 0x5c

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_18

    .line 58
    iget-char v0, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->slash:C

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/ignore/internal/Strings;->count(Ljava/lang/String;CZ)I

    move-result p1

    if-lez p1, :cond_18

    return v1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method private static isWild(Lorg/eclipse/jgit/ignore/IMatcher;)Z
    .registers 2

    .line 308
    sget-object v0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->WILD_NO_DIRECTORY:Lorg/eclipse/jgit/ignore/internal/WildMatcher;

    if-eq p0, v0, :cond_a

    sget-object v0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->WILD_ONLY_DIRECTORY:Lorg/eclipse/jgit/ignore/internal/WildMatcher;

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const/4 p0, 0x1

    return p0
.end method

.method private iterate(Ljava/lang/String;IIZZ)Z
    .registers 24

    move-object/from16 v7, p0

    move/from16 v8, p3

    const/4 v9, 0x0

    const/4 v10, -0x1

    move/from16 v11, p2

    move v1, v9

    move v12, v1

    move v0, v10

    move v13, v0

    .line 215
    :goto_c
    iget-char v2, v7, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->slash:C

    move-object/from16 v14, p1

    invoke-virtual {v14, v2, v11}, Ljava/lang/String;->indexOf(II)I

    move-result v15

    const/16 v16, 0x1

    if-ne v15, v10, :cond_81

    if-ge v11, v8, :cond_2b

    move-object/from16 v0, p0

    move v1, v12

    move-object/from16 v2, p1

    move v3, v11

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    .line 218
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matches(ILjava/lang/String;IIZZ)Z

    move-result v0

    goto :goto_3f

    :cond_2b
    if-eqz v1, :cond_3e

    .line 222
    iget-object v0, v7, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/ignore/IMatcher;

    invoke-static {v0}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->isWild(Lorg/eclipse/jgit/ignore/IMatcher;)Z

    move-result v0

    if-nez v0, :cond_3e

    move/from16 v0, v16

    goto :goto_3f

    :cond_3e
    move v0, v9

    :goto_3f
    if-eqz v0, :cond_73

    .line 225
    iget-object v1, v7, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v12, v1, :cond_6c

    .line 226
    iget-object v1, v7, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/ignore/IMatcher;

    invoke-static {v1}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->isWild(Lorg/eclipse/jgit/ignore/IMatcher;)Z

    move-result v1

    if-eqz v1, :cond_6c

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move v1, v12

    move-object/from16 v2, p1

    move v3, v11

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    .line 229
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matches(ILjava/lang/String;IIZZ)Z

    move-result v0

    goto :goto_73

    .line 231
    :cond_6c
    iget-boolean v1, v7, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->dirOnly:Z

    if-eqz v1, :cond_73

    if-nez p4, :cond_73

    return v9

    :cond_73
    :goto_73
    if-eqz v0, :cond_80

    add-int/lit8 v12, v12, 0x1

    .line 236
    iget-object v0, v7, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v12, v0, :cond_80

    return v16

    :cond_80
    return v9

    :cond_81
    if-gez v0, :cond_86

    move/from16 v17, v15

    goto :goto_88

    :cond_86
    move/from16 v17, v0

    :goto_88
    sub-int v0, v15, v11

    if-lez v0, :cond_e0

    move-object/from16 v0, p0

    move v1, v12

    move-object/from16 v2, p1

    move v3, v11

    move v4, v15

    move/from16 v5, p4

    move/from16 v6, p5

    .line 242
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matches(ILjava/lang/String;IIZZ)Z

    move-result v1

    if-eqz v1, :cond_d5

    .line 250
    iget-object v0, v7, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/ignore/IMatcher;

    invoke-static {v0}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->isWild(Lorg/eclipse/jgit/ignore/IMatcher;)Z

    move-result v0

    if-eqz v0, :cond_b0

    add-int/lit8 v15, v11, -0x1

    move/from16 v17, v10

    move v13, v12

    :cond_b0
    add-int/lit8 v12, v12, 0x1

    .line 258
    iget-object v2, v7, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v12, v2, :cond_d0

    if-nez p5, :cond_bd

    return v16

    :cond_bd
    add-int/lit8 v2, v8, -0x1

    if-ne v15, v2, :cond_c9

    .line 266
    iget-boolean v0, v7, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->dirOnly:Z

    if-eqz v0, :cond_c8

    if-nez p4, :cond_c8

    return v9

    :cond_c8
    return v16

    :cond_c9
    if-eqz v0, :cond_cc

    return v16

    :cond_cc
    if-ltz v13, :cond_cf

    goto :goto_d7

    :cond_cf
    return v9

    :cond_d0
    move/from16 v0, v17

    move/from16 v17, v15

    goto :goto_db

    :cond_d5
    if-eq v13, v10, :cond_df

    :goto_d7
    add-int/lit8 v0, v13, 0x1

    move v12, v0

    move v0, v10

    :goto_db
    add-int/lit8 v11, v17, 0x1

    goto/16 :goto_c

    :cond_df
    return v9

    :cond_e0
    add-int/lit8 v11, v15, 0x1

    move/from16 v0, v17

    goto/16 :goto_c
.end method

.method private matches(ILjava/lang/String;IIZZ)Z
    .registers 8

    .line 296
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/ignore/IMatcher;

    .line 298
    invoke-interface {v0, p2, p3, p4}, Lorg/eclipse/jgit/ignore/IMatcher;->matches(Ljava/lang/String;II)Z

    move-result p2

    if-eqz p2, :cond_2a

    if-eqz p6, :cond_2a

    .line 299
    iget-object p3, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    const/4 p4, 0x1

    sub-int/2addr p3, p4

    if-lt p1, p3, :cond_2a

    .line 300
    instance-of p1, v0, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;

    if-nez p1, :cond_1f

    goto :goto_2a

    :cond_1f
    if-nez p5, :cond_29

    .line 304
    check-cast v0, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;

    iget-boolean p1, v0, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;->dirOnly:Z

    if-eqz p1, :cond_29

    const/4 p1, 0x0

    return p1

    :cond_29
    return p4

    :cond_2a
    :goto_2a
    return p2
.end method

.method private simpleMatch(Ljava/lang/String;ZZ)Z
    .registers 9

    .line 169
    iget-char v0, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->slash:C

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_c

    move v0, v2

    goto :goto_d

    :cond_c
    move v0, v1

    .line 170
    :goto_d
    iget-boolean v3, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->beginning:Z

    if-eqz v3, :cond_26

    if-nez v0, :cond_26

    .line 171
    new-instance v3, Ljava/lang/StringBuilder;

    iget-char v4, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->slash:C

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 173
    :cond_26
    iget-boolean v3, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->beginning:Z

    if-nez v3, :cond_30

    if-eqz v0, :cond_30

    .line 174
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 176
    :cond_30
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->pattern:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 178
    iget-boolean p1, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->dirOnly:Z

    if-eqz p1, :cond_3f

    if-nez p2, :cond_3f

    return v1

    :cond_3f
    return v2

    .line 185
    :cond_40
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->pattern:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-char v3, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->slash:C

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz p3, :cond_65

    .line 187
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_64

    iget-boolean p1, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->dirOnly:Z

    if-eqz p1, :cond_63

    if-eqz p2, :cond_64

    :cond_63
    return v2

    :cond_64
    return v1

    .line 189
    :cond_65
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6c

    return v2

    :cond_6c
    return v1
.end method

.method private static trim(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 116
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_52

    .line 117
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x20

    if-eq v0, v2, :cond_15

    goto :goto_52

    .line 118
    :cond_15
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x0

    if-le v0, v1, :cond_48

    .line 119
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x5c

    if-ne v0, v3, :cond_48

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 125
    :cond_48
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_52
    :goto_52
    return-object p0
.end method


# virtual methods
.method public matches(Ljava/lang/String;II)Z
    .registers 4

    .line 198
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Path matcher works only on entire paths"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public matches(Ljava/lang/String;ZZ)Z
    .registers 10

    .line 156
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->matchers:Ljava/util/List;

    if-nez v0, :cond_9

    .line 157
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->simpleMatch(Ljava/lang/String;ZZ)Z

    move-result p1

    return p1

    :cond_9
    const/4 v2, 0x0

    .line 159
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->iterate(Ljava/lang/String;IIZZ)Z

    move-result p1

    return p1
.end method
