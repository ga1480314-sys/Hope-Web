###### Class org.eclipse.jgit.ignore.internal.Strings (org.eclipse.jgit.ignore.internal.Strings)
.class public Lorg/eclipse/jgit/ignore/internal/Strings;
.super Ljava/lang/Object;
.source "Strings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;
    }
.end annotation


# static fields
.field private static final DL:Ljava/lang/String; = "\\p{javaDigit}\\p{javaLetter}"

.field static final JAVA_CHAR_CLASSES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final POSIX_CHAR_CLASSES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final UNSUPPORTED:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 14

    const-string v0, "alnum"

    const-string v1, "alpha"

    const-string v2, "blank"

    const-string v3, "cntrl"

    const-string v4, "digit"

    const-string v5, "graph"

    const-string v6, "lower"

    const-string v7, "print"

    const-string v8, "punct"

    const-string v9, "space"

    const-string v10, "upper"

    const-string v11, "xdigit"

    const-string v12, "word"

    .line 210
    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    .line 203
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/ignore/internal/Strings;->POSIX_CHAR_CLASSES:Ljava/util/List;

    const-string v1, "\\p{Alnum}"

    const-string v2, "\\p{javaLetter}"

    const-string v3, "\\p{Blank}"

    const-string v4, "\\p{Cntrl}"

    const-string v5, "\\p{javaDigit}"

    const-string v6, "[\\p{Graph}\\p{javaDigit}\\p{javaLetter}]"

    const-string v7, "\\p{Ll}"

    const-string v8, "[\\p{Print}\\p{javaDigit}\\p{javaLetter}]"

    const-string v9, "\\p{Punct}"

    const-string v10, "\\p{Space}"

    const-string v11, "\\p{Lu}"

    const-string v12, "\\p{XDigit}"

    const-string v13, "[\\p{javaDigit}\\p{javaLetter}_]"

    .line 225
    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    .line 219
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/ignore/internal/Strings;->JAVA_CHAR_CLASSES:Ljava/util/List;

    const-string v0, "\\[\\[[.=]\\w+[.=]\\]\\]"

    .line 232
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 231
    sput-object v0, Lorg/eclipse/jgit/ignore/internal/Strings;->UNSUPPORTED:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkPosixCharClass([C)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    .line 455
    :goto_2
    sget-object v2, Lorg/eclipse/jgit/ignore/internal/Strings;->POSIX_CHAR_CLASSES:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 456
    :cond_c
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move v3, v0

    .line 458
    :goto_13
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v3, v4, :cond_1b

    const/4 v2, 0x1

    goto :goto_24

    .line 459
    :cond_1b
    aget-char v4, p0, v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_32

    move v2, v0

    :goto_24
    if-eqz v2, :cond_2f

    .line 464
    sget-object p0, Lorg/eclipse/jgit/ignore/internal/Strings;->JAVA_CHAR_CLASSES:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_13
.end method

.method static checkWildCards(Ljava/lang/String;)Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;
    .registers 4

    .line 185
    invoke-static {p0}, Lorg/eclipse/jgit/ignore/internal/Strings;->isComplexWildcard(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 186
    sget-object p0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->COMPLEX:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    return-object p0

    :cond_9
    const/16 v0, 0x2a

    .line 187
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_14

    .line 189
    sget-object p0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->NONE:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    return-object p0

    .line 191
    :cond_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_1f

    .line 192
    sget-object p0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->TRAILING_ASTERISK_ONLY:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    return-object p0

    .line 193
    :cond_1f
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    if-nez p0, :cond_28

    .line 194
    sget-object p0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->LEADING_ASTERISK_ONLY:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    return-object p0

    .line 196
    :cond_28
    sget-object p0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->COMPLEX:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    return-object p0
.end method

.method static convertGlob(Ljava/lang/String;)Ljava/util/regex/Pattern;
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 247
    sget-object v0, Lorg/eclipse/jgit/ignore/internal/Strings;->UNSUPPORTED:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_19b

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x6

    new-array v2, v2, [C

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    move v7, v6

    move v8, v7

    .line 261
    :goto_20
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x20

    const/4 v11, 0x1

    if-lt v4, v9, :cond_51

    if-gtz v5, :cond_49

    .line 411
    :try_start_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0
    :try_end_33
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_2b .. :try_end_33} :catch_34

    return-object v0

    :catch_34
    move-exception v0

    .line 413
    new-instance v2, Lorg/eclipse/jgit/errors/InvalidPatternException;

    .line 414
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidIgnoreRule:Ljava/lang/String;

    new-array v5, v11, [Ljava/lang/Object;

    aput-object v1, v5, v3

    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 413
    invoke-direct {v2, v3, v1, v0}, Lorg/eclipse/jgit/errors/InvalidPatternException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 409
    :cond_49
    new-instance v0, Lorg/eclipse/jgit/errors/InvalidPatternException;

    const-string v2, "Not closed bracket?"

    invoke-direct {v0, v2, v1}, Lorg/eclipse/jgit/errors/InvalidPatternException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    .line 262
    :cond_51
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v12, 0x21

    const/16 v13, 0x5e

    const/16 v14, 0x5b

    const/16 v15, 0x5c

    if-eq v9, v12, :cond_17e

    const/16 v12, 0x24

    if-eq v9, v12, :cond_16d

    const/16 v12, 0x3a

    if-eq v9, v12, :cond_156

    const/16 v12, 0x3f

    const/16 v3, 0x2e

    if-eq v9, v12, :cond_149

    const/16 v11, 0x2d

    const/16 v10, 0x5d

    if-eq v9, v11, :cond_131

    if-eq v9, v3, :cond_121

    packed-switch v9, :pswitch_data_1a4

    packed-switch v9, :pswitch_data_1b0

    packed-switch v9, :pswitch_data_1bc

    if-eqz v7, :cond_85

    .line 398
    invoke-static {v2, v9}, Lorg/eclipse/jgit/ignore/internal/Strings;->setNext([CC)V

    goto/16 :goto_191

    .line 400
    :cond_85
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_191

    :pswitch_8a
    if-eqz v6, :cond_92

    .line 353
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_8f
    const/4 v8, 0x1

    goto/16 :goto_191

    :cond_92
    if-gtz v5, :cond_9c

    .line 358
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_8f

    .line 362
    :cond_9c
    invoke-static {v0}, Lorg/eclipse/jgit/ignore/internal/Strings;->lookBehind(Ljava/lang/StringBuilder;)C

    move-result v3

    if-ne v3, v14, :cond_a4

    if-eqz v8, :cond_a6

    :cond_a4
    if-ne v3, v13, :cond_ad

    .line 365
    :cond_a6
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 366
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_8f

    :cond_ad
    if-nez v7, :cond_b7

    add-int/lit8 v5, v5, -0x1

    .line 372
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_b4
    const/4 v8, 0x0

    goto/16 :goto_191

    .line 375
    :cond_b7
    invoke-static {v2}, Lorg/eclipse/jgit/ignore/internal/Strings;->checkPosixCharClass([C)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_c9

    .line 378
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 379
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    :cond_c9
    invoke-static {v2}, Lorg/eclipse/jgit/ignore/internal/Strings;->reset([C)V

    const/4 v7, 0x0

    goto :goto_b4

    :pswitch_ce
    if-lez v5, :cond_da

    .line 320
    invoke-static {v1, v4}, Lorg/eclipse/jgit/ignore/internal/Strings;->lookAhead(Ljava/lang/String;I)C

    move-result v3

    if-eq v3, v10, :cond_d8

    if-ne v3, v14, :cond_f4

    :cond_d8
    const/4 v8, 0x1

    goto :goto_f4

    .line 325
    :cond_da
    invoke-static {v1, v4}, Lorg/eclipse/jgit/ignore/internal/Strings;->lookAhead(Ljava/lang/String;I)C

    move-result v3

    if-eq v3, v15, :cond_f4

    if-eq v3, v14, :cond_f4

    if-eq v3, v12, :cond_f4

    const/16 v6, 0x2a

    if-eq v3, v6, :cond_f4

    const/16 v6, 0x20

    if-eq v3, v6, :cond_f4

    .line 328
    invoke-static {v0}, Lorg/eclipse/jgit/ignore/internal/Strings;->lookBehind(Ljava/lang/StringBuilder;)C

    move-result v3

    if-eq v3, v15, :cond_f4

    goto/16 :goto_191

    .line 332
    :cond_f4
    :goto_f4
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_191

    :pswitch_f9
    if-lez v5, :cond_104

    if-nez v6, :cond_100

    .line 338
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 340
    :cond_100
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_8f

    :cond_104
    if-nez v6, :cond_109

    add-int/lit8 v5, v5, 0x1

    const/4 v8, 0x0

    .line 347
    :cond_109
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_191

    :pswitch_10e
    if-nez v6, :cond_11c

    if-lez v5, :cond_113

    goto :goto_11c

    .line 269
    :cond_113
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_191

    .line 267
    :cond_11c
    :goto_11c
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_191

    :cond_121
    if-eqz v6, :cond_128

    .line 288
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_191

    .line 290
    :cond_128
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_191

    :cond_131
    if-lez v5, :cond_145

    .line 310
    invoke-static {v1, v4}, Lorg/eclipse/jgit/ignore/internal/Strings;->lookAhead(Ljava/lang/String;I)C

    move-result v3

    if-ne v3, v10, :cond_141

    .line 311
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    .line 313
    :cond_141
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    .line 315
    :cond_145
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    :cond_149
    if-nez v6, :cond_152

    if-lez v5, :cond_14e

    goto :goto_152

    .line 297
    :cond_14e
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    .line 295
    :cond_152
    :goto_152
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    :cond_156
    if-lez v5, :cond_169

    .line 302
    invoke-static {v0}, Lorg/eclipse/jgit/ignore/internal/Strings;->lookBehind(Ljava/lang/StringBuilder;)C

    move-result v3

    if-ne v3, v14, :cond_169

    .line 303
    invoke-static {v1, v4}, Lorg/eclipse/jgit/ignore/internal/Strings;->lookAhead(Ljava/lang/String;I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLetter(C)Z

    move-result v3

    if-eqz v3, :cond_169

    const/4 v7, 0x1

    .line 305
    :cond_169
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    :cond_16d
    :pswitch_16d
    if-nez v6, :cond_17a

    if-lez v5, :cond_172

    goto :goto_17a

    .line 283
    :cond_172
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    .line 281
    :cond_17a
    :goto_17a
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    :cond_17e
    if-lez v5, :cond_18e

    .line 388
    invoke-static {v0}, Lorg/eclipse/jgit/ignore/internal/Strings;->lookBehind(Ljava/lang/StringBuilder;)C

    move-result v3

    if-ne v3, v14, :cond_18a

    .line 389
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    .line 391
    :cond_18a
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_191

    .line 393
    :cond_18e
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_191
    if-ne v9, v15, :cond_195

    const/4 v6, 0x1

    goto :goto_196

    :cond_195
    const/4 v6, 0x0

    :goto_196
    add-int/lit8 v4, v4, 0x1

    const/4 v3, 0x0

    goto/16 :goto_20

    .line 248
    :cond_19b
    new-instance v0, Lorg/eclipse/jgit/errors/InvalidPatternException;

    const-string v2, "Collating symbols [[.a.]] or equivalence class expressions [[=a=]] are not supported"

    invoke-direct {v0, v2, v1}, Lorg/eclipse/jgit/errors/InvalidPatternException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_1a4
    .packed-switch 0x28
        :pswitch_16d
        :pswitch_16d
        :pswitch_10e
        :pswitch_16d
    .end packed-switch

    :pswitch_data_1b0
    .packed-switch 0x5b
        :pswitch_f9
        :pswitch_ce
        :pswitch_8a
        :pswitch_16d
    .end packed-switch

    :pswitch_data_1bc
    .packed-switch 0x7b
        :pswitch_16d
        :pswitch_16d
        :pswitch_16d
    .end packed-switch
.end method

.method static count(Ljava/lang/String;CZ)I
    .registers 7

    .line 99
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-lt v1, v0, :cond_9

    goto :goto_10

    .line 101
    :cond_9
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_11

    :goto_10
    return v2

    :cond_11
    if-eqz p2, :cond_19

    if-eqz v1, :cond_1b

    add-int/lit8 v3, v0, -0x1

    if-eq v1, v3, :cond_1b

    :cond_19
    add-int/lit8 v2, v2, 0x1

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

.method static deleteBackslash(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/16 v0, 0x5c

    .line 470
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_9

    return-object p0

    .line 473
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x0

    .line 474
    :goto_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_1e

    .line 492
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 475
    :cond_1e
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v0, :cond_3f

    add-int/lit8 v4, v2, 0x1

    .line 477
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ne v4, v5, :cond_2d

    goto :goto_42

    .line 480
    :cond_2d
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v0, :cond_38

    .line 482
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v2, v4

    goto :goto_42

    .line 486
    :cond_38
    invoke-static {v5}, Lorg/eclipse/jgit/ignore/internal/Strings;->escapedByBackslash(C)Z

    move-result v4

    if-nez v4, :cond_3f

    goto :goto_42

    .line 490
    :cond_3f
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_13
.end method

.method private static escapedByBackslash(C)Z
    .registers 2

    const/16 v0, 0x3f

    if-eq p0, v0, :cond_e

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_e

    const/16 v0, 0x5b

    if-eq p0, v0, :cond_e

    const/4 p0, 0x0

    return p0

    :cond_e
    const/4 p0, 0x1

    return p0
.end method

.method static getPathSeparator(Ljava/lang/Character;)C
    .registers 1

    if-nez p0, :cond_5

    const/16 p0, 0x2f

    goto :goto_9

    .line 33
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    move-result p0

    :goto_9
    return p0
.end method

.method private static isComplexWildcard(Ljava/lang/String;)Z
    .registers 5

    const/16 v0, 0x5b

    .line 156
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_b

    return v1

    :cond_b
    const/16 v0, 0x3f

    .line 160
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-eq v0, v2, :cond_14

    return v1

    :cond_14
    const/16 v0, 0x5c

    .line 165
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v2, 0x0

    if-ltz v0, :cond_30

    add-int/2addr v0, v1

    .line 168
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v0, :cond_25

    return v2

    .line 171
    :cond_25
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    .line 172
    invoke-static {p0}, Lorg/eclipse/jgit/ignore/internal/Strings;->escapedByBackslash(C)Z

    move-result p0

    if-eqz p0, :cond_30

    return v1

    :cond_30
    return v2
.end method

.method public static isDirectoryPattern(Ljava/lang/String;)Z
    .registers 6

    .line 87
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_6
    const/4 v2, 0x0

    if-gez v0, :cond_a

    return v2

    .line 88
    :cond_a
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 89
    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-nez v4, :cond_1a

    const/16 p0, 0x2f

    if-ne v3, p0, :cond_19

    return v1

    :cond_19
    return v2

    :cond_1a
    add-int/lit8 v0, v0, -0x1

    goto :goto_6
.end method

.method static isWildCard(Ljava/lang/String;)Z
    .registers 3

    const/16 v0, 0x2a

    .line 152
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_11

    invoke-static {p0}, Lorg/eclipse/jgit/ignore/internal/Strings;->isComplexWildcard(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    const/4 p0, 0x1

    return p0
.end method

.method private static lookAhead(Ljava/lang/String;I)C
    .registers 3

    add-int/lit8 p1, p1, 0x1

    .line 438
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lt p1, v0, :cond_a

    const/4 p0, 0x0

    goto :goto_e

    :cond_a
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    :goto_e
    return p0
.end method

.method private static lookBehind(Ljava/lang/StringBuilder;)C
    .registers 2

    .line 426
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_11

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p0

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    return p0
.end method

.method private static reset([C)V
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 450
    :goto_2
    array-length v2, p0

    if-lt v1, v2, :cond_6

    return-void

    .line 451
    :cond_6
    aput-char v0, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static setNext([CC)V
    .registers 4

    const/4 v0, 0x0

    .line 442
    :goto_1
    array-length v1, p0

    if-lt v0, v1, :cond_5

    goto :goto_b

    .line 443
    :cond_5
    aget-char v1, p0, v0

    if-nez v1, :cond_c

    .line 444
    aput-char p1, p0, v0

    :goto_b
    return-void

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public static split(Ljava/lang/String;C)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "C)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 123
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/ignore/internal/Strings;->count(Ljava/lang/String;CZ)I

    move-result v1

    if-lt v1, v0, :cond_4d

    .line 127
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 131
    :goto_d
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_22

    .line 133
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v1, p1, :cond_21

    .line 134
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_21
    return-object v2

    :cond_22
    sub-int v4, v3, v1

    if-lez v4, :cond_4a

    if-ne v1, v0, :cond_32

    add-int/lit8 v1, v1, -0x1

    .line 140
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    .line 141
    :cond_32
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v0

    if-ne v3, v4, :cond_43

    add-int/lit8 v4, v3, 0x1

    .line 143
    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    .line 145
    :cond_43
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4a
    :goto_4a
    add-int/lit8 v1, v3, 0x1

    goto :goto_d

    .line 125
    :cond_4d
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Pattern must have at least two segments: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 125
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static stripTrailing(Ljava/lang/String;C)Ljava/lang/String;
    .registers 4

    .line 46
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-gez v0, :cond_b

    const-string p0, ""

    return-object p0

    .line 47
    :cond_b
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, p1, :cond_22

    .line 49
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ne v0, p1, :cond_1a

    return-object p0

    :cond_1a
    const/4 p1, 0x0

    add-int/lit8 v0, v0, 0x1

    .line 52
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_22
    add-int/lit8 v0, v0, -0x1

    goto :goto_6
.end method

.method public static stripTrailingWhitespace(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 66
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-gez v0, :cond_b

    const-string p0, ""

    return-object p0

    .line 67
    :cond_b
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 68
    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-nez v1, :cond_26

    .line 69
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_1e

    return-object p0

    :cond_1e
    const/4 v1, 0x0

    add-int/lit8 v0, v0, 0x1

    .line 72
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_26
    add-int/lit8 v0, v0, -0x1

    goto :goto_6
.end method

###### Class org.eclipse.jgit.ignore.internal.Strings.PatternState (org.eclipse.jgit.ignore.internal.Strings$PatternState)
.class final enum Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;
.super Ljava/lang/Enum;
.source "Strings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/ignore/internal/Strings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "PatternState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum COMPLEX:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

.field public static final enum LEADING_ASTERISK_ONLY:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

.field public static final enum NONE:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

.field public static final enum TRAILING_ASTERISK_ONLY:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 200
    new-instance v0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    const-string v1, "LEADING_ASTERISK_ONLY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->LEADING_ASTERISK_ONLY:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    new-instance v1, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    const-string v3, "TRAILING_ASTERISK_ONLY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->TRAILING_ASTERISK_ONLY:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    new-instance v3, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    const-string v5, "COMPLEX"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->COMPLEX:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    new-instance v5, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    const-string v7, "NONE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->NONE:Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 199
    sput-object v7, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->ENUM$VALUES:[Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 199
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;->ENUM$VALUES:[Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/ignore/internal/Strings$PatternState;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
