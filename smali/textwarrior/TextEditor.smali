###### Class textwarrior.TextEditor (textwarrior.TextEditor)
.class public Ltextwarrior/TextEditor;
.super Ltextwarrior/android/FreeScrollingTextField;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/TextEditor$Themes;
    }
.end annotation


# instance fields
.field private _index:I

.field private _isWordWrap:Z

.field public otce:Ltextwarrior/onTextChangeEvent;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ltextwarrior/common/Language$Type;Ltextwarrior/TextEditor$Themes;)V
    .registers 12

    .line 54
    invoke-direct {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;-><init>(Landroid/content/Context;)V

    .line 55
    sget-object v0, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$TextEditor$Themes:[I

    invoke-virtual {p3}, Ltextwarrior/TextEditor$Themes;->ordinal()I

    move-result p3

    aget p3, v0, p3

    const/4 v0, 0x4

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p3, v2, :cond_24

    if-eq p3, v1, :cond_20

    const/4 v3, 0x3

    if-eq p3, v3, :cond_1c

    if-eq p3, v0, :cond_18

    goto :goto_27

    .line 66
    :cond_18
    invoke-direct {p0}, Ltextwarrior/TextEditor;->setPink()V

    goto :goto_27

    .line 63
    :cond_1c
    invoke-direct {p0}, Ltextwarrior/TextEditor;->setGreen()V

    goto :goto_27

    .line 60
    :cond_20
    invoke-direct {p0}, Ltextwarrior/TextEditor;->setDark()V

    goto :goto_27

    .line 57
    :cond_24
    invoke-direct {p0}, Ltextwarrior/TextEditor;->setLight()V

    .line 69
    :goto_27
    new-instance p3, Ltextwarrior/android/CopyBored;

    invoke-direct {p3, p1, p0}, Ltextwarrior/android/CopyBored;-><init>(Landroid/content/Context;Ltextwarrior/android/FreeScrollingTextField;)V

    iput-object p3, p0, Ltextwarrior/TextEditor;->vCopyBored:Ltextwarrior/android/CopyBored;

    .line 70
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->initView()V

    .line 71
    iput-object p2, p0, Ltextwarrior/TextEditor;->nowLang:Ltextwarrior/common/Language$Type;

    .line 72
    new-instance p3, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "SourceCodePro.ttf"

    invoke-direct {p3, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_71

    .line 77
    :try_start_45
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    const/16 v6, 0x400

    new-array v6, v6, [B

    .line 80
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    :goto_5e
    if-lez v7, :cond_68

    .line 82
    invoke-virtual {v3, v6, v5, v7}, Ljava/io/OutputStream;->write([BII)V

    .line 83
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    goto :goto_5e

    .line 85
    :cond_68
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    .line 86
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 87
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_71
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_71} :catch_71

    .line 92
    :catch_71
    :cond_71
    invoke-static {p3}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {p0, p3}, Ltextwarrior/TextEditor;->setTypeface(Landroid/graphics/Typeface;)V

    .line 93
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 95
    sget-object p3, Ltextwarrior/KeywordsBox;->phpFuns:[Ljava/lang/String;

    invoke-static {p3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 97
    sget p3, Ltextwarrior/TextEditor;->BASE_TEXT_SIZE_PIXELS:I

    int-to-float p3, p3

    invoke-static {v1, p3, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    .line 98
    invoke-virtual {p0, p1}, Ltextwarrior/TextEditor;->setTextSize(I)V

    .line 99
    invoke-virtual {p0, v2}, Ltextwarrior/TextEditor;->setShowLineNumbers(Z)V

    .line 100
    invoke-virtual {p0, v2}, Ltextwarrior/TextEditor;->setHighlightCurrentRow(Z)V

    .line 101
    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->setAutoIndentWidth(I)V

    .line 102
    invoke-virtual {p0, v5}, Ltextwarrior/TextEditor;->setWordWrap(Z)V

    .line 103
    new-instance p1, Ltextwarrior/android/YoyoNavigationMethod;

    invoke-direct {p1, p0}, Ltextwarrior/android/YoyoNavigationMethod;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    invoke-virtual {p0, p1}, Ltextwarrior/TextEditor;->setNavigationMethod(Ltextwarrior/android/TouchNavigationMethod;)V

    const/4 p1, 0x0

    .line 105
    sput-object p1, Ltextwarrior/common/LanguageCpp;->_theOne:Ltextwarrior/common/Language;

    .line 106
    sput-object p1, Ltextwarrior/common/LanguageNonProg;->_theOne:Ltextwarrior/common/Language;

    .line 108
    sget-object p1, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    invoke-virtual {p2}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result p2

    aget p1, p1, p2

    packed-switch p1, :pswitch_data_12c

    goto/16 :goto_12a

    .line 141
    :pswitch_b6
    invoke-static {}, Ltextwarrior/common/LanguageNonProg;->getInstance()Ltextwarrior/common/Language;

    move-result-object p1

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setLanguage(Ltextwarrior/common/Language;)V

    goto :goto_12a

    .line 138
    :pswitch_be
    invoke-static {}, Ltextwarrior/common/LanguageCpp;->getInstance()Ltextwarrior/common/Language;

    move-result-object p1

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setLanguage(Ltextwarrior/common/Language;)V

    goto :goto_12a

    .line 133
    :pswitch_c6
    invoke-static {}, Ltextwarrior/common/LanguageCpp;->getInstance()Ltextwarrior/common/Language;

    move-result-object p1

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setLanguage(Ltextwarrior/common/Language;)V

    .line 134
    invoke-direct {p0}, Ltextwarrior/TextEditor;->setJSNames()V

    goto :goto_12a

    .line 123
    :pswitch_d1
    invoke-static {}, Ltextwarrior/common/LanguageCpp;->getInstance()Ltextwarrior/common/Language;

    move-result-object p1

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setLanguage(Ltextwarrior/common/Language;)V

    .line 124
    sget-object p1, Ltextwarrior/KeywordsBox;->htmlElements:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setHtmlElements([Ljava/lang/String;)V

    .line 125
    sget-object p1, Ltextwarrior/KeywordsBox;->htmlAttributes:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setAttrs([Ljava/lang/String;)V

    .line 126
    sget-object p1, Ltextwarrior/KeywordsBox;->cssNames:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setCss([Ljava/lang/String;)V

    .line 127
    sget-object p1, Ltextwarrior/KeywordsBox;->cssValues:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addMyNames([Ljava/lang/String;)V

    .line 128
    invoke-direct {p0}, Ltextwarrior/TextEditor;->setJSNames()V

    .line 129
    sget-object p1, Ltextwarrior/KeywordsBox;->phpKeywords:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addMyKeywords([Ljava/lang/String;)V

    .line 130
    sget-object p1, Ltextwarrior/KeywordsBox;->phpFuns:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addMyNames([Ljava/lang/String;)V

    goto :goto_12a

    .line 118
    :pswitch_fa
    invoke-static {}, Ltextwarrior/common/LanguageCpp;->getInstance()Ltextwarrior/common/Language;

    move-result-object p1

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setLanguage(Ltextwarrior/common/Language;)V

    .line 119
    sget-object p1, Ltextwarrior/KeywordsBox;->cssNames:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setCss([Ljava/lang/String;)V

    .line 120
    sget-object p1, Ltextwarrior/KeywordsBox;->cssValues:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addMyNames([Ljava/lang/String;)V

    goto :goto_12a

    .line 110
    :pswitch_10c
    invoke-static {}, Ltextwarrior/common/LanguageCpp;->getInstance()Ltextwarrior/common/Language;

    move-result-object p1

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setLanguage(Ltextwarrior/common/Language;)V

    .line 111
    sget-object p1, Ltextwarrior/KeywordsBox;->htmlElements:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setHtmlElements([Ljava/lang/String;)V

    .line 112
    sget-object p1, Ltextwarrior/KeywordsBox;->htmlAttributes:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setAttrs([Ljava/lang/String;)V

    .line 113
    sget-object p1, Ltextwarrior/KeywordsBox;->cssNames:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setCss([Ljava/lang/String;)V

    .line 114
    sget-object p1, Ltextwarrior/KeywordsBox;->cssValues:[Ljava/lang/String;

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addMyNames([Ljava/lang/String;)V

    .line 115
    invoke-direct {p0}, Ltextwarrior/TextEditor;->setJSNames()V

    :goto_12a
    return-void

    nop

    :pswitch_data_12c
    .packed-switch 0x1
        :pswitch_10c
        :pswitch_fa
        :pswitch_d1
        :pswitch_c6
        :pswitch_be
        :pswitch_be
        :pswitch_b6
    .end packed-switch
.end method

.method private addBasePackage(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4

    .line 247
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 248
    invoke-virtual {v0, p1, p2}, Ltextwarrior/common/Language;->addBasePackage(Ljava/lang/String;[Ljava/lang/String;)V

    .line 249
    invoke-static {v0}, Ltextwarrior/common/Lexer;->setLanguage(Ltextwarrior/common/Language;)V

    .line 250
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    .line 251
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    return-void
.end method

.method private addKeywords([Ljava/lang/String;)V
    .registers 7

    .line 213
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Ltextwarrior/common/Language;->getKeywords()[Ljava/lang/String;

    move-result-object v1

    .line 215
    array-length v2, v1

    array-length v3, p1

    add-int/2addr v2, v3

    new-array v2, v2, [Ljava/lang/String;

    .line 216
    array-length v3, v1

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 217
    array-length v1, v1

    array-length v3, p1

    invoke-static {p1, v4, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 218
    invoke-virtual {v0, v2}, Ltextwarrior/common/Language;->setKeywords([Ljava/lang/String;)V

    .line 219
    invoke-static {v0}, Ltextwarrior/common/Lexer;->setLanguage(Ltextwarrior/common/Language;)V

    .line 220
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    .line 221
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    return-void
.end method

.method private addMyKeywords([Ljava/lang/String;)V
    .registers 7

    .line 225
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 226
    invoke-virtual {v0}, Ltextwarrior/common/Language;->getMyKeywordsMap()Ljava/util/HashMap;

    move-result-object v0

    .line 227
    array-length v1, p1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_19

    aget-object v3, p1, v2

    const/4 v4, 0x3

    .line 228
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 230
    :cond_19
    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addKeywords([Ljava/lang/String;)V

    return-void
.end method

.method private addMyNames([Ljava/lang/String;)V
    .registers 7

    .line 374
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 375
    invoke-virtual {v0}, Ltextwarrior/common/Language;->getMyNamesMap()Ljava/util/HashMap;

    move-result-object v0

    .line 376
    array-length v1, p1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_19

    aget-object v3, p1, v2

    const/4 v4, 0x3

    .line 377
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 379
    :cond_19
    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addNames([Ljava/lang/String;)V

    return-void
.end method

.method private addNames([Ljava/lang/String;)V
    .registers 7

    .line 362
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 363
    invoke-virtual {v0}, Ltextwarrior/common/Language;->getNames()[Ljava/lang/String;

    move-result-object v1

    .line 364
    array-length v2, v1

    array-length v3, p1

    add-int/2addr v2, v3

    new-array v2, v2, [Ljava/lang/String;

    .line 365
    array-length v3, v1

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 366
    array-length v1, v1

    array-length v3, p1

    invoke-static {p1, v4, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 367
    invoke-virtual {v0, v2}, Ltextwarrior/common/Language;->setNames([Ljava/lang/String;)V

    .line 368
    invoke-static {v0}, Ltextwarrior/common/Lexer;->setLanguage(Ltextwarrior/common/Language;)V

    .line 369
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    .line 370
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    return-void
.end method

.method private appendHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 428
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 430
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 431
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 433
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_1d
    if-eqz v0, :cond_41

    if-lez v2, :cond_26

    const-string v3, "\n"

    .line 436
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 437
    :cond_26
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    .line 439
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    .line 441
    :cond_41
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 443
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getText()Ltextwarrior/common/DocumentProvider;
    .registers 2

    .line 420
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->createDocumentProvider()Ltextwarrior/common/DocumentProvider;

    move-result-object v0

    return-object v0
.end method

.method private removeBasePackage()V
    .registers 2

    .line 263
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 264
    invoke-virtual {v0}, Ltextwarrior/common/Language;->removeBasePackage()V

    .line 265
    invoke-static {v0}, Ltextwarrior/common/Lexer;->setLanguage(Ltextwarrior/common/Language;)V

    .line 266
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    .line 267
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    return-void
.end method

.method private removeBasePackage(Ljava/lang/String;)V
    .registers 3

    .line 255
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 256
    invoke-virtual {v0, p1}, Ltextwarrior/common/Language;->removeBasePackage(Ljava/lang/String;)V

    .line 257
    invoke-static {v0}, Ltextwarrior/common/Lexer;->setLanguage(Ltextwarrior/common/Language;)V

    .line 258
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    .line 259
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    return-void
.end method

.method private setAttrs([Ljava/lang/String;)V
    .registers 8

    .line 383
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 385
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 386
    new-instance v2, Ljava/util/HashMap;

    array-length v3, p1

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(I)V

    const/4 v3, 0x0

    .line 387
    :goto_10
    array-length v4, p1

    if-ge v3, v4, :cond_2d

    .line 388
    aget-object v4, p1, v3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    .line 389
    aget-object v4, p1, v3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 390
    :cond_20
    aget-object v4, p1, v3

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 392
    :cond_2d
    invoke-virtual {v0, v2}, Ltextwarrior/common/Language;->setAttrs(Ljava/util/Map;)V

    .line 394
    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addNames([Ljava/lang/String;)V

    return-void
.end method

.method private setCss([Ljava/lang/String;)V
    .registers 8

    .line 398
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 400
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 401
    new-instance v2, Ljava/util/HashMap;

    array-length v3, p1

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(I)V

    const/4 v3, 0x0

    .line 402
    :goto_10
    array-length v4, p1

    if-ge v3, v4, :cond_2d

    .line 403
    aget-object v4, p1, v3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    .line 404
    aget-object v4, p1, v3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 405
    :cond_20
    aget-object v4, p1, v3

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 407
    :cond_2d
    invoke-virtual {v0, v2}, Ltextwarrior/common/Language;->setCss(Ljava/util/Map;)V

    .line 409
    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addNames([Ljava/lang/String;)V

    return-void
.end method

.method private setDark()V
    .registers 2

    .line 288
    new-instance v0, Ltextwarrior/common/ColorSchemeDark;

    invoke-direct {v0}, Ltextwarrior/common/ColorSchemeDark;-><init>()V

    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->setColorScheme(Ltextwarrior/common/ColorScheme;)V

    const/4 v0, 0x1

    .line 289
    iput-boolean v0, p0, Ltextwarrior/TextEditor;->isDark:Z

    return-void
.end method

.method private setGreen()V
    .registers 2

    .line 316
    new-instance v0, Ltextwarrior/common/ColorSchemeLight;

    invoke-direct {v0}, Ltextwarrior/common/ColorSchemeLight;-><init>()V

    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->setColorScheme(Ltextwarrior/common/ColorScheme;)V

    const-string v0, "#FFD8FFD3"

    .line 317
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->setBackgroundColor(I)V

    return-void
.end method

.method private setHtmlElements([Ljava/lang/String;)V
    .registers 8

    .line 234
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 235
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 236
    new-instance v2, Ljava/util/HashMap;

    array-length v3, p1

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(I)V

    const/4 v3, 0x0

    .line 237
    :goto_10
    array-length v4, p1

    if-ge v3, v4, :cond_2d

    .line 238
    aget-object v4, p1, v3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    .line 239
    aget-object v4, p1, v3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 240
    :cond_20
    aget-object v4, p1, v3

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 242
    :cond_2d
    invoke-virtual {v0, v2}, Ltextwarrior/common/Language;->setHtmlElements(Ljava/util/Map;)V

    .line 243
    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->addKeywords([Ljava/lang/String;)V

    return-void
.end method

.method private setJSNames()V
    .registers 7

    .line 186
    sget-object v0, Ltextwarrior/KeywordsBox;->jsKeywords:[Ljava/lang/String;

    invoke-direct {p0, v0}, Ltextwarrior/TextEditor;->addMyKeywords([Ljava/lang/String;)V

    .line 187
    sget-object v0, Ltextwarrior/KeywordsBox;->jsPackNames:[[Ljava/lang/Object;

    array-length v0, v0

    sget-object v1, Ltextwarrior/KeywordsBox;->jsFunctions:[Ljava/lang/String;

    array-length v1, v1

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    move v2, v1

    .line 188
    :goto_10
    sget-object v3, Ltextwarrior/KeywordsBox;->jsPackNames:[[Ljava/lang/Object;

    array-length v3, v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_3a

    .line 189
    sget-object v3, Ltextwarrior/KeywordsBox;->jsPackNames:[[Ljava/lang/Object;

    aget-object v3, v3, v2

    aget-object v3, v3, v1

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 190
    sget-object v3, Ltextwarrior/KeywordsBox;->jsPackNames:[[Ljava/lang/Object;

    aget-object v3, v3, v2

    aget-object v3, v3, v1

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ltextwarrior/KeywordsBox;->jsPackNames:[[Ljava/lang/Object;

    aget-object v5, v5, v2

    aget-object v4, v5, v4

    check-cast v4, [Ljava/lang/String;

    invoke-direct {p0, v3, v4}, Ltextwarrior/TextEditor;->addBasePackage(Ljava/lang/String;[Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 192
    :cond_3a
    sget-object v2, Ltextwarrior/KeywordsBox;->jsPackNames:[[Ljava/lang/Object;

    array-length v2, v2

    :goto_3d
    sget-object v3, Ltextwarrior/KeywordsBox;->jsFunctions:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_4c

    .line 193
    sget-object v3, Ltextwarrior/KeywordsBox;->jsFunctions:[Ljava/lang/String;

    aget-object v3, v3, v1

    aput-object v3, v0, v2

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, v4

    goto :goto_3d

    .line 196
    :cond_4c
    invoke-direct {p0, v0}, Ltextwarrior/TextEditor;->addMyNames([Ljava/lang/String;)V

    return-void
.end method

.method private setKeywords([Ljava/lang/String;)V
    .registers 3

    .line 205
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 206
    invoke-virtual {v0, p1}, Ltextwarrior/common/Language;->setKeywords([Ljava/lang/String;)V

    .line 207
    invoke-static {v0}, Ltextwarrior/common/Lexer;->setLanguage(Ltextwarrior/common/Language;)V

    .line 208
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    .line 209
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    return-void
.end method

.method private setLanguage(Ltextwarrior/common/Language;)V
    .registers 3

    .line 281
    invoke-static {p1}, Ltextwarrior/common/Lexer;->setLanguage(Ltextwarrior/common/Language;)V

    .line 282
    iget-object v0, p0, Ltextwarrior/TextEditor;->_autoCompletePanel:Ltextwarrior/android/AutoCompletePanel;

    invoke-virtual {v0, p1}, Ltextwarrior/android/AutoCompletePanel;->setLanguage(Ltextwarrior/common/Language;)V

    .line 283
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    .line 284
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    return-void
.end method

.method private setLight()V
    .registers 2

    .line 293
    new-instance v0, Ltextwarrior/common/ColorSchemeLight;

    invoke-direct {v0}, Ltextwarrior/common/ColorSchemeLight;-><init>()V

    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->setColorScheme(Ltextwarrior/common/ColorScheme;)V

    const-string v0, "#FFF6F6F6"

    .line 294
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->setBackgroundColor(I)V

    return-void
.end method

.method private setNames([Ljava/lang/String;)V
    .registers 3

    .line 353
    invoke-static {}, Ltextwarrior/common/Lexer;->getLanguage()Ltextwarrior/common/Language;

    move-result-object v0

    .line 354
    invoke-virtual {v0, p1}, Ltextwarrior/common/Language;->setNames([Ljava/lang/String;)V

    .line 355
    invoke-static {v0}, Ltextwarrior/common/Lexer;->setLanguage(Ltextwarrior/common/Language;)V

    .line 356
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    .line 357
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    return-void
.end method

.method private setPink()V
    .registers 2

    .line 321
    new-instance v0, Ltextwarrior/common/ColorSchemeLight;

    invoke-direct {v0}, Ltextwarrior/common/ColorSchemeLight;-><init>()V

    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->setColorScheme(Ltextwarrior/common/ColorScheme;)V

    const-string v0, "#FFFFF3F3"

    .line 322
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->setBackgroundColor(I)V

    return-void
.end method

.method private setSelection(I)V
    .registers 3

    const/4 v0, 0x0

    .line 459
    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->selectText(Z)V

    .line 460
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->hasLayout()Z

    move-result v0

    if-nez v0, :cond_e

    .line 461
    invoke-virtual {p0, p1}, Ltextwarrior/TextEditor;->moveCaret(I)V

    goto :goto_10

    .line 463
    :cond_e
    iput p1, p0, Ltextwarrior/TextEditor;->_index:I

    :goto_10
    return-void
.end method


# virtual methods
.method public changeText()V
    .registers 2

    .line 201
    iget-object v0, p0, Ltextwarrior/TextEditor;->otce:Ltextwarrior/onTextChangeEvent;

    invoke-interface {v0}, Ltextwarrior/onTextChangeEvent;->run()V

    return-void
.end method

.method public format()V
    .registers 4

    const/4 v0, 0x0

    .line 148
    invoke-direct {p0, v0}, Ltextwarrior/TextEditor;->setSelection(I)V

    .line 150
    iget-object v0, p0, Ltextwarrior/TextEditor;->nowLang:Ltextwarrior/common/Language$Type;

    sget-object v1, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    if-ne v0, v1, :cond_1d

    .line 151
    sget-object v0, Ltextwarrior/common/PHPFormatter;->Companion:Ltextwarrior/common/PHPFormatter$Companion;

    invoke-virtual {p0}, Ltextwarrior/TextEditor;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ltextwarrior/common/PHPFormatter$Companion;->formatPhpCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->replaceAll(Ljava/lang/String;)V

    .line 152
    iget-object v0, p0, Ltextwarrior/TextEditor;->otce:Ltextwarrior/onTextChangeEvent;

    invoke-interface {v0}, Ltextwarrior/onTextChangeEvent;->run()V

    goto :goto_40

    .line 154
    :cond_1d
    new-instance v0, Landroid/webkit/WebView;

    invoke-virtual {p0}, Ltextwarrior/TextEditor;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 155
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    const-string v1, "App"

    .line 156
    invoke-virtual {v0, p0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "file:///android_asset/editor.html"

    .line 157
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 158
    new-instance v1, Ltextwarrior/TextEditor$1;

    invoke-direct {v1, p0, v0}, Ltextwarrior/TextEditor$1;-><init>(Ltextwarrior/TextEditor;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    :goto_40
    return-void
.end method

.method public getSelectedText()Ljava/lang/String;
    .registers 5

    .line 303
    iget-object v0, p0, Ltextwarrior/TextEditor;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p0}, Ltextwarrior/TextEditor;->getSelectionStart()I

    move-result v1

    invoke-virtual {p0}, Ltextwarrior/TextEditor;->getSelectionEnd()I

    move-result v2

    invoke-virtual {p0}, Ltextwarrior/TextEditor;->getSelectionStart()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Ltextwarrior/common/DocumentProvider;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 349
    invoke-direct {p0}, Ltextwarrior/TextEditor;->getText()Ltextwarrior/common/DocumentProvider;

    move-result-object v0

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gotoLine(I)V
    .registers 3

    .line 307
    iget-object v0, p0, Ltextwarrior/TextEditor;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->getRowCount()I

    move-result v0

    if-le p1, v0, :cond_e

    .line 308
    iget-object p1, p0, Ltextwarrior/TextEditor;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p1}, Ltextwarrior/common/DocumentProvider;->getRowCount()I

    move-result p1

    .line 311
    :cond_e
    invoke-direct {p0}, Ltextwarrior/TextEditor;->getText()Ltextwarrior/common/DocumentProvider;

    move-result-object v0

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Ltextwarrior/common/DocumentProvider;->getLineOffset(I)I

    move-result p1

    .line 312
    invoke-direct {p0, p1}, Ltextwarrior/TextEditor;->setSelection(I)V

    return-void
.end method

.method public insert(Ljava/lang/String;)V
    .registers 2

    .line 424
    invoke-virtual {p0, p1}, Ltextwarrior/TextEditor;->paste(Ljava/lang/String;)V

    return-void
.end method

.method public onKeyShortcut(ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 327
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v0

    and-int/lit16 v0, v0, -0x7001

    .line 328
    invoke-static {v0}, Landroid/view/KeyEvent;->metaStateHasNoModifiers(I)Z

    move-result v0

    if-eqz v0, :cond_2e

    const/16 v0, 0x1d

    const/4 v1, 0x1

    if-eq p1, v0, :cond_2a

    const/16 v0, 0x1f

    if-eq p1, v0, :cond_26

    const/16 v0, 0x32

    if-eq p1, v0, :cond_22

    const/16 v0, 0x34

    if-eq p1, v0, :cond_1e

    goto :goto_2e

    .line 334
    :cond_1e
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->cut()V

    return v1

    .line 340
    :cond_22
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->paste()V

    return v1

    .line 337
    :cond_26
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->copy()V

    return v1

    .line 331
    :cond_2a
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->selectAll()V

    return v1

    .line 344
    :cond_2e
    :goto_2e
    invoke-super {p0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->onKeyShortcut(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 273
    invoke-super/range {p0 .. p5}, Ltextwarrior/android/FreeScrollingTextField;->onLayout(ZIIII)V

    .line 274
    iget p1, p0, Ltextwarrior/TextEditor;->_index:I

    if-eqz p1, :cond_f

    if-lez p4, :cond_f

    .line 275
    invoke-virtual {p0, p1}, Ltextwarrior/TextEditor;->moveCaret(I)V

    const/4 p1, 0x0

    .line 276
    iput p1, p0, Ltextwarrior/TextEditor;->_index:I

    :cond_f
    return-void
.end method

.method public redo()V
    .registers 3

    .line 487
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->createDocumentProvider()Ltextwarrior/common/DocumentProvider;

    move-result-object v0

    .line 488
    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->redo()I

    move-result v0

    if-ltz v0, :cond_1e

    const/4 v1, 0x1

    .line 491
    invoke-virtual {p0, v1}, Ltextwarrior/TextEditor;->setEdited(Z)V

    .line 493
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    const/4 v1, 0x0

    .line 494
    invoke-virtual {p0, v1}, Ltextwarrior/TextEditor;->selectText(Z)V

    .line 495
    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->moveCaret(I)V

    .line 496
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    .line 497
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->changeText()V

    :cond_1e
    return-void
.end method

.method public replaceAll(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 448
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->getLength()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1}, Ltextwarrior/TextEditor;->replaceText(IILjava/lang/String;)V

    return-void
.end method

.method public final setEvent(Ltextwarrior/onTextChangeEvent;)V
    .registers 2

    .line 298
    iput-object p1, p0, Ltextwarrior/TextEditor;->otce:Ltextwarrior/onTextChangeEvent;

    return-void
.end method

.method public final setText(Ljava/lang/String;)V
    .registers 4

    .line 452
    new-instance v0, Ltextwarrior/common/Document;

    invoke-direct {v0, p0}, Ltextwarrior/common/Document;-><init>(Ltextwarrior/common/Document$TextFieldMetrics;)V

    .line 453
    iget-boolean v1, p0, Ltextwarrior/TextEditor;->_isWordWrap:Z

    invoke-virtual {v0, v1}, Ltextwarrior/common/Document;->setWordWrap(Z)V

    .line 454
    invoke-virtual {v0, p1}, Ltextwarrior/common/Document;->setText(Ljava/lang/CharSequence;)V

    .line 455
    new-instance p1, Ltextwarrior/common/DocumentProvider;

    invoke-direct {p1, v0}, Ltextwarrior/common/DocumentProvider;-><init>(Ltextwarrior/common/Document;)V

    invoke-virtual {p0, p1}, Ltextwarrior/TextEditor;->setDocumentProvider(Ltextwarrior/common/DocumentProvider;)V

    return-void
.end method

.method public setWordWrap(Z)V
    .registers 2

    .line 415
    iput-boolean p1, p0, Ltextwarrior/TextEditor;->_isWordWrap:Z

    .line 416
    invoke-super {p0, p1}, Ltextwarrior/android/FreeScrollingTextField;->setWordWrap(Z)V

    return-void
.end method

.method public undo()V
    .registers 3

    .line 469
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->createDocumentProvider()Ltextwarrior/common/DocumentProvider;

    move-result-object v0

    .line 470
    invoke-virtual {v0}, Ltextwarrior/common/DocumentProvider;->undo()I

    move-result v0

    if-ltz v0, :cond_1e

    const/4 v1, 0x1

    .line 475
    invoke-virtual {p0, v1}, Ltextwarrior/TextEditor;->setEdited(Z)V

    .line 476
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->respan()V

    const/4 v1, 0x0

    .line 477
    invoke-virtual {p0, v1}, Ltextwarrior/TextEditor;->selectText(Z)V

    .line 478
    invoke-virtual {p0, v0}, Ltextwarrior/TextEditor;->moveCaret(I)V

    .line 479
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->invalidate()V

    .line 480
    invoke-virtual {p0}, Ltextwarrior/TextEditor;->changeText()V

    :cond_1e
    return-void
.end method

###### Class textwarrior.TextEditor.AnonymousClass1 (textwarrior.TextEditor$1)
.class Ltextwarrior/TextEditor$1;
.super Landroid/webkit/WebViewClient;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/TextEditor;->format()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/TextEditor;

.field final synthetic val$webView:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$oExCI9miDHz69G9kAaV5NJG2ljo(Ltextwarrior/TextEditor$1;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ltextwarrior/TextEditor$1;->lambda$onPageFinished$0(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ltextwarrior/TextEditor;Landroid/webkit/WebView;)V
    .registers 3

    .line 158
    iput-object p1, p0, Ltextwarrior/TextEditor$1;->this$0:Ltextwarrior/TextEditor;

    iput-object p2, p0, Ltextwarrior/TextEditor$1;->val$webView:Landroid/webkit/WebView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method private synthetic lambda$onPageFinished$0(Ljava/lang/String;)V
    .registers 2

    .line 178
    iget-object p1, p0, Ltextwarrior/TextEditor$1;->this$0:Ltextwarrior/TextEditor;

    iget-object p1, p1, Ltextwarrior/TextEditor;->otce:Ltextwarrior/onTextChangeEvent;

    invoke-interface {p1}, Ltextwarrior/onTextChangeEvent;->run()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 5

    .line 161
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 163
    sget-object p1, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    iget-object p2, p0, Ltextwarrior/TextEditor$1;->this$0:Ltextwarrior/TextEditor;

    iget-object p2, p2, Ltextwarrior/TextEditor;->nowLang:Ltextwarrior/common/Language$Type;

    invoke-virtual {p2}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const/4 p2, 0x2

    if-eq p1, p2, :cond_27

    const/4 p2, 0x4

    if-eq p1, p2, :cond_24

    const/4 p2, 0x5

    if-eq p1, p2, :cond_21

    const/4 p2, 0x6

    if-eq p1, p2, :cond_1e

    const-string p1, "html"

    goto :goto_29

    :cond_1e
    const-string p1, "xml"

    goto :goto_29

    :cond_21
    const-string p1, "json"

    goto :goto_29

    :cond_24
    const-string p1, "javascript"

    goto :goto_29

    :cond_27
    const-string p1, "css"

    .line 177
    :goto_29
    iget-object p2, p0, Ltextwarrior/TextEditor$1;->val$webView:Landroid/webkit/WebView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "format(\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\')"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ltextwarrior/TextEditor$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Ltextwarrior/TextEditor$1$$ExternalSyntheticLambda0;-><init>(Ltextwarrior/TextEditor$1;)V

    invoke-virtual {p2, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

###### Class textwarrior.TextEditor$1$$ExternalSyntheticLambda0 (textwarrior.TextEditor$1$$ExternalSyntheticLambda0)
.class public final synthetic Ltextwarrior/TextEditor$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Ltextwarrior/TextEditor$1;


# direct methods
.method public synthetic constructor <init>(Ltextwarrior/TextEditor$1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltextwarrior/TextEditor$1$$ExternalSyntheticLambda0;->f$0:Ltextwarrior/TextEditor$1;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Ltextwarrior/TextEditor$1$$ExternalSyntheticLambda0;->f$0:Ltextwarrior/TextEditor$1;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Ltextwarrior/TextEditor$1;->$r8$lambda$oExCI9miDHz69G9kAaV5NJG2ljo(Ltextwarrior/TextEditor$1;Ljava/lang/String;)V

    return-void
.end method

###### Class textwarrior.TextEditor.AnonymousClass2 (textwarrior.TextEditor$2)
.class synthetic Ltextwarrior/TextEditor$2;
.super Ljava/lang/Object;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/TextEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$textwarrior$TextEditor$Themes:[I

.field static final synthetic $SwitchMap$textwarrior$common$Language$Type:[I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 108
    invoke-static {}, Ltextwarrior/common/Language$Type;->values()[Ltextwarrior/common/Language$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    const/4 v1, 0x1

    :try_start_a
    sget-object v2, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    invoke-virtual {v2}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_12} :catch_12

    :catch_12
    const/4 v0, 0x2

    :try_start_13
    sget-object v2, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    sget-object v3, Ltextwarrior/common/Language$Type;->CSS:Ltextwarrior/common/Language$Type;

    invoke-virtual {v3}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_1d} :catch_1d

    :catch_1d
    const/4 v2, 0x3

    :try_start_1e
    sget-object v3, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    sget-object v4, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    invoke-virtual {v4}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_28

    :catch_28
    const/4 v3, 0x4

    :try_start_29
    sget-object v4, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    sget-object v5, Ltextwarrior/common/Language$Type;->JS:Ltextwarrior/common/Language$Type;

    invoke-virtual {v5}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v4, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    sget-object v5, Ltextwarrior/common/Language$Type;->JSON:Ltextwarrior/common/Language$Type;

    invoke-virtual {v5}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v5

    const/4 v6, 0x5

    aput v6, v4, v5
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v4, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    sget-object v5, Ltextwarrior/common/Language$Type;->XML:Ltextwarrior/common/Language$Type;

    invoke-virtual {v5}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v5

    const/4 v6, 0x6

    aput v6, v4, v5
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    :try_start_49
    sget-object v4, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    sget-object v5, Ltextwarrior/common/Language$Type;->TEXT:Ltextwarrior/common/Language$Type;

    invoke-virtual {v5}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v5

    const/4 v6, 0x7

    aput v6, v4, v5
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_54} :catch_54

    .line 55
    :catch_54
    invoke-static {}, Ltextwarrior/TextEditor$Themes;->values()[Ltextwarrior/TextEditor$Themes;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$TextEditor$Themes:[I

    :try_start_5d
    sget-object v5, Ltextwarrior/TextEditor$Themes;->LIGHT:Ltextwarrior/TextEditor$Themes;

    invoke-virtual {v5}, Ltextwarrior/TextEditor$Themes;->ordinal()I

    move-result v5

    aput v1, v4, v5
    :try_end_65
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5d .. :try_end_65} :catch_65

    :catch_65
    :try_start_65
    sget-object v1, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$TextEditor$Themes:[I

    sget-object v4, Ltextwarrior/TextEditor$Themes;->DARK:Ltextwarrior/TextEditor$Themes;

    invoke-virtual {v4}, Ltextwarrior/TextEditor$Themes;->ordinal()I

    move-result v4

    aput v0, v1, v4
    :try_end_6f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_65 .. :try_end_6f} :catch_6f

    :catch_6f
    :try_start_6f
    sget-object v0, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$TextEditor$Themes:[I

    sget-object v1, Ltextwarrior/TextEditor$Themes;->GREEN:Ltextwarrior/TextEditor$Themes;

    invoke-virtual {v1}, Ltextwarrior/TextEditor$Themes;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_79
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6f .. :try_end_79} :catch_79

    :catch_79
    :try_start_79
    sget-object v0, Ltextwarrior/TextEditor$2;->$SwitchMap$textwarrior$TextEditor$Themes:[I

    sget-object v1, Ltextwarrior/TextEditor$Themes;->PINK:Ltextwarrior/TextEditor$Themes;

    invoke-virtual {v1}, Ltextwarrior/TextEditor$Themes;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_83
    .catch Ljava/lang/NoSuchFieldError; {:try_start_79 .. :try_end_83} :catch_83

    :catch_83
    return-void
.end method

###### Class textwarrior.TextEditor.Themes (textwarrior.TextEditor$Themes)
.class public final enum Ltextwarrior/TextEditor$Themes;
.super Ljava/lang/Enum;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/TextEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Themes"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ltextwarrior/TextEditor$Themes;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ltextwarrior/TextEditor$Themes;

.field public static final enum DARK:Ltextwarrior/TextEditor$Themes;

.field public static final enum GREEN:Ltextwarrior/TextEditor$Themes;

.field public static final enum LIGHT:Ltextwarrior/TextEditor$Themes;

.field public static final enum PINK:Ltextwarrior/TextEditor$Themes;


# direct methods
.method private static synthetic $values()[Ltextwarrior/TextEditor$Themes;
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [Ltextwarrior/TextEditor$Themes;

    const/4 v1, 0x0

    .line 46
    sget-object v2, Ltextwarrior/TextEditor$Themes;->LIGHT:Ltextwarrior/TextEditor$Themes;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Ltextwarrior/TextEditor$Themes;->DARK:Ltextwarrior/TextEditor$Themes;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Ltextwarrior/TextEditor$Themes;->GREEN:Ltextwarrior/TextEditor$Themes;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Ltextwarrior/TextEditor$Themes;->PINK:Ltextwarrior/TextEditor$Themes;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 47
    new-instance v0, Ltextwarrior/TextEditor$Themes;

    const-string v1, "LIGHT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ltextwarrior/TextEditor$Themes;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/TextEditor$Themes;->LIGHT:Ltextwarrior/TextEditor$Themes;

    .line 48
    new-instance v0, Ltextwarrior/TextEditor$Themes;

    const-string v1, "DARK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ltextwarrior/TextEditor$Themes;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/TextEditor$Themes;->DARK:Ltextwarrior/TextEditor$Themes;

    .line 49
    new-instance v0, Ltextwarrior/TextEditor$Themes;

    const-string v1, "GREEN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ltextwarrior/TextEditor$Themes;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/TextEditor$Themes;->GREEN:Ltextwarrior/TextEditor$Themes;

    .line 50
    new-instance v0, Ltextwarrior/TextEditor$Themes;

    const-string v1, "PINK"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Ltextwarrior/TextEditor$Themes;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/TextEditor$Themes;->PINK:Ltextwarrior/TextEditor$Themes;

    .line 46
    invoke-static {}, Ltextwarrior/TextEditor$Themes;->$values()[Ltextwarrior/TextEditor$Themes;

    move-result-object v0

    sput-object v0, Ltextwarrior/TextEditor$Themes;->$VALUES:[Ltextwarrior/TextEditor$Themes;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ltextwarrior/TextEditor$Themes;
    .registers 2

    .line 46
    const-class v0, Ltextwarrior/TextEditor$Themes;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ltextwarrior/TextEditor$Themes;

    return-object p0
.end method

.method public static values()[Ltextwarrior/TextEditor$Themes;
    .registers 1

    .line 46
    sget-object v0, Ltextwarrior/TextEditor$Themes;->$VALUES:[Ltextwarrior/TextEditor$Themes;

    invoke-virtual {v0}, [Ltextwarrior/TextEditor$Themes;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ltextwarrior/TextEditor$Themes;

    return-object v0
.end method
