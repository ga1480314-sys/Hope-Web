###### Class textwarrior.common.Language (textwarrior.common.Language)
.class public abstract Ltextwarrior/common/Language;
.super Ljava/lang/Object;
.source "Language.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/common/Language$Type;
    }
.end annotation


# static fields
.field public static final BACKSPACE:C = '\u0008'

.field private static final BASIC_C_OPERATORS:[C

.field public static final EOF:C = '\uffff'

.field public static final GLYPH_NEWLINE:Ljava/lang/String; = "\u21b5"

.field public static final GLYPH_SPACE:Ljava/lang/String; = "\u00b7"

.field public static final GLYPH_TAB:Ljava/lang/String; = "\u00bb"

.field public static final NEWLINE:C = '\n'

.field public static final NULL_CHAR:C = '\u0000'

.field public static final TAB:C = '\t'


# instance fields
.field protected _attrs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected _bases:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected _basesLower:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected _css:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected _htmlElementsMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private _keyword:[Ljava/lang/String;

.field protected _keywordsMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected _myKeywordsMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected _myNames:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private _name:[Ljava/lang/String;

.field protected _names:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected _operatorsMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Character;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private _userCache:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x18

    new-array v0, v0, [C

    .line 40
    fill-array-data v0, :array_a

    sput-object v0, Ltextwarrior/common/Language;->BASIC_C_OPERATORS:[C

    return-void

    :array_a
    .array-data 2
        0x28s
        0x29s
        0x7bs
        0x7ds
        0x2es
        0x2cs
        0x3bs
        0x3ds
        0x2bs
        0x2ds
        0x2fs
        0x2as
        0x26s
        0x21s
        0x7cs
        0x3as
        0x5bs
        0x5ds
        0x3cs
        0x3es
        0x3fs
        0x7es
        0x25s
        0x5es
    .end array-data
.end method

.method public constructor <init>()V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 46
    iput-object v1, p0, Ltextwarrior/common/Language;->_keyword:[Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/String;

    .line 47
    iput-object v1, p0, Ltextwarrior/common/Language;->_name:[Ljava/lang/String;

    .line 48
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_attrs:Ljava/util/HashMap;

    .line 49
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_css:Ljava/util/HashMap;

    .line 50
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_names:Ljava/util/HashMap;

    .line 51
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_bases:Ljava/util/HashMap;

    .line 52
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_basesLower:Ljava/util/HashMap;

    .line 53
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_htmlElementsMap:Ljava/util/HashMap;

    .line 54
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_keywordsMap:Ljava/util/HashMap;

    .line 55
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_myNames:Ljava/util/HashMap;

    .line 56
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_myKeywordsMap:Ljava/util/HashMap;

    .line 58
    sget-object v0, Ltextwarrior/common/Language;->BASIC_C_OPERATORS:[C

    invoke-direct {p0, v0}, Ltextwarrior/common/Language;->generateOperators([C)Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Ltextwarrior/common/Language;->_operatorsMap:Ljava/util/HashMap;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltextwarrior/common/Language;->_userCache:Ljava/util/ArrayList;

    return-void
.end method

.method private contains(Ljava/util/ArrayList;Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 216
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 218
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method private contains([Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 206
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_12

    aget-object v3, p1, v2

    .line 208
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_12
    return v1
.end method

.method private generateOperators([C)Ljava/util/HashMap;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([C)",
            "Ljava/util/HashMap<",
            "Ljava/lang/Character;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 98
    new-instance v0, Ljava/util/HashMap;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const/4 v1, 0x0

    .line 99
    :goto_7
    array-length v2, p1

    if-ge v1, v2, :cond_1b

    .line 101
    aget-char v2, p1, v1

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1b
    return-object v0
.end method


# virtual methods
.method public addBasePackage(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4

    .line 67
    iget-object v0, p0, Ltextwarrior/common/Language;->_bases:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    iget-object v0, p0, Ltextwarrior/common/Language;->_basesLower:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getBasePackage(Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 63
    iget-object v0, p0, Ltextwarrior/common/Language;->_basesLower:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method public getCssMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 176
    iget-object v0, p0, Ltextwarrior/common/Language;->_css:Ljava/util/HashMap;

    return-object v0
.end method

.method public getKeywords()[Ljava/lang/String;
    .registers 2

    .line 113
    iget-object v0, p0, Ltextwarrior/common/Language;->_keyword:[Ljava/lang/String;

    return-object v0
.end method

.method public getMyKeywordsMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Ltextwarrior/common/Language;->_myKeywordsMap:Ljava/util/HashMap;

    return-object v0
.end method

.method public getMyNamesMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 184
    iget-object v0, p0, Ltextwarrior/common/Language;->_myNames:Ljava/util/HashMap;

    return-object v0
.end method

.method public getNames()[Ljava/lang/String;
    .registers 2

    .line 168
    iget-object v0, p0, Ltextwarrior/common/Language;->_name:[Ljava/lang/String;

    return-object v0
.end method

.method public getNamesMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 172
    iget-object v0, p0, Ltextwarrior/common/Language;->_names:Ljava/util/HashMap;

    return-object v0
.end method

.method public final isAttr(Ljava/lang/String;)Z
    .registers 3

    .line 141
    iget-object v0, p0, Ltextwarrior/common/Language;->_attrs:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isBasePackage(Ljava/lang/String;)Z
    .registers 3

    .line 79
    iget-object v0, p0, Ltextwarrior/common/Language;->_basesLower:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isBaseWord(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 83
    iget-object v0, p0, Ltextwarrior/common/Language;->_bases:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 84
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_b
    if-ge v2, v0, :cond_1a

    aget-object v3, p1, v2

    .line 85
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    const/4 p1, 0x1

    return p1

    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_1a
    return v1
.end method

.method public final isCss(Ljava/lang/String;)Z
    .registers 3

    .line 137
    iget-object v0, p0, Ltextwarrior/common/Language;->_css:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isDelimiterA(C)Z
    .registers 3

    const/16 v0, 0x22

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method public isDelimiterB(C)Z
    .registers 3

    const/16 v0, 0x27

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method public isEscapeChar(C)Z
    .registers 3

    const/16 v0, 0x5c

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method public final isHtmlElement(Ljava/lang/String;)Z
    .registers 3

    .line 121
    iget-object v0, p0, Ltextwarrior/common/Language;->_htmlElementsMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isKeyword(Ljava/lang/String;)Z
    .registers 3

    .line 117
    iget-object v0, p0, Ltextwarrior/common/Language;->_keywordsMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isLineAStart(C)Z
    .registers 3

    const/16 v0, 0x23

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method public isLineBStart(C)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public isLineStart(CC)Z
    .registers 4

    const/16 v0, 0x2f

    if-ne p1, v0, :cond_8

    if-ne p2, v0, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method public isMultilineEndDelimiter(CC)Z
    .registers 4

    const/16 v0, 0x2a

    if-ne p1, v0, :cond_a

    const/16 p1, 0x2f

    if-ne p2, p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method

.method public isMultilineStartDelimiter(CC)Z
    .registers 4

    const/16 v0, 0x2f

    if-ne p1, v0, :cond_a

    const/16 p1, 0x2a

    if-ne p2, p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method

.method public final isMyKeyword(Ljava/lang/String;)Z
    .registers 3

    .line 133
    iget-object v0, p0, Ltextwarrior/common/Language;->_myKeywordsMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isMyName(Ljava/lang/String;)Z
    .registers 3

    .line 129
    iget-object v0, p0, Ltextwarrior/common/Language;->_myNames:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isName(Ljava/lang/String;)Z
    .registers 3

    .line 125
    iget-object v0, p0, Ltextwarrior/common/Language;->_names:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isOperator(C)Z
    .registers 3

    .line 108
    iget-object v0, p0, Ltextwarrior/common/Language;->_operatorsMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isProgLang()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public isSentenceTerminator(C)Z
    .registers 3

    const/16 v0, 0x2e

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method public isWhitespace(C)Z
    .registers 3

    const/16 v0, 0x20

    if-eq p1, v0, :cond_1c

    const/16 v0, 0xa

    if-eq p1, v0, :cond_1c

    const/16 v0, 0x9

    if-eq p1, v0, :cond_1c

    const/16 v0, 0xd

    if-eq p1, v0, :cond_1c

    const/16 v0, 0xc

    if-eq p1, v0, :cond_1c

    const v0, 0xffff

    if-ne p1, v0, :cond_1a

    goto :goto_1c

    :cond_1a
    const/4 p1, 0x0

    goto :goto_1d

    :cond_1c
    :goto_1c
    const/4 p1, 0x1

    :goto_1d
    return p1
.end method

.method public isWordStart(C)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public removeBasePackage()V
    .registers 3

    .line 76
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Ltextwarrior/common/Language;->_bases:Ljava/util/HashMap;

    return-void
.end method

.method public removeBasePackage(Ljava/lang/String;)V
    .registers 3

    .line 73
    iget-object v0, p0, Ltextwarrior/common/Language;->_bases:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setAttrs(Ljava/util/Map;)V
    .registers 2

    .line 202
    check-cast p1, Ljava/util/HashMap;

    iput-object p1, p0, Ltextwarrior/common/Language;->_attrs:Ljava/util/HashMap;

    return-void
.end method

.method public setCss(Ljava/util/Map;)V
    .registers 2

    .line 199
    check-cast p1, Ljava/util/HashMap;

    iput-object p1, p0, Ltextwarrior/common/Language;->_css:Ljava/util/HashMap;

    return-void
.end method

.method public setHtmlElements(Ljava/util/Map;)V
    .registers 2

    .line 165
    check-cast p1, Ljava/util/HashMap;

    iput-object p1, p0, Ltextwarrior/common/Language;->_htmlElementsMap:Ljava/util/HashMap;

    return-void
.end method

.method public setKeywords([Ljava/lang/String;)V
    .registers 6

    .line 145
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Ltextwarrior/common/Language;->_keyword:[Ljava/lang/String;

    const/4 v0, 0x0

    move v1, v0

    .line 146
    :goto_7
    array-length v2, p1

    if-ge v1, v2, :cond_13

    .line 147
    iget-object v2, p0, Ltextwarrior/common/Language;->_keyword:[Ljava/lang/String;

    aget-object v3, p1, v1

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 150
    :cond_13
    new-instance v1, Ljava/util/HashMap;

    array-length v2, p1

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_keywordsMap:Ljava/util/HashMap;

    .line 151
    :goto_1b
    array-length v1, p1

    if-ge v0, v1, :cond_2d

    .line 153
    iget-object v1, p0, Ltextwarrior/common/Language;->_keywordsMap:Ljava/util/HashMap;

    aget-object v2, p1, v0

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_2d
    return-void
.end method

.method public setMyKeywords(Ljava/util/Map;)V
    .registers 2

    .line 158
    check-cast p1, Ljava/util/HashMap;

    iput-object p1, p0, Ltextwarrior/common/Language;->_myKeywordsMap:Ljava/util/HashMap;

    return-void
.end method

.method public setMyNames(Ljava/util/Map;)V
    .registers 2

    .line 162
    check-cast p1, Ljava/util/HashMap;

    iput-object p1, p0, Ltextwarrior/common/Language;->_myNames:Ljava/util/HashMap;

    return-void
.end method

.method public setNames([Ljava/lang/String;)V
    .registers 7

    .line 187
    iput-object p1, p0, Ltextwarrior/common/Language;->_name:[Ljava/lang/String;

    .line 188
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 189
    new-instance v1, Ljava/util/HashMap;

    array-length v2, p1

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Ltextwarrior/common/Language;->_names:Ljava/util/HashMap;

    const/4 v1, 0x0

    .line 190
    :goto_10
    array-length v2, p1

    if-ge v1, v2, :cond_2f

    .line 191
    aget-object v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20

    .line 192
    aget-object v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    :cond_20
    iget-object v2, p0, Ltextwarrior/common/Language;->_names:Ljava/util/HashMap;

    aget-object v3, p1, v1

    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 195
    :cond_2f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    iput-object p1, p0, Ltextwarrior/common/Language;->_name:[Ljava/lang/String;

    .line 196
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-void
.end method

.method protected setOperators([C)V
    .registers 2

    .line 93
    invoke-direct {p0, p1}, Ltextwarrior/common/Language;->generateOperators([C)Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Ltextwarrior/common/Language;->_operatorsMap:Ljava/util/HashMap;

    return-void
.end method

###### Class textwarrior.common.Language.Type (textwarrior.common.Language$Type)
.class public final enum Ltextwarrior/common/Language$Type;
.super Ljava/lang/Enum;
.source "Language.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/Language;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ltextwarrior/common/Language$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ltextwarrior/common/Language$Type;

.field public static final enum CSS:Ltextwarrior/common/Language$Type;

.field public static final enum HTML:Ltextwarrior/common/Language$Type;

.field public static final enum JS:Ltextwarrior/common/Language$Type;

.field public static final enum JSON:Ltextwarrior/common/Language$Type;

.field public static final enum PHP:Ltextwarrior/common/Language$Type;

.field public static final enum TEXT:Ltextwarrior/common/Language$Type;

.field public static final enum XML:Ltextwarrior/common/Language$Type;


# direct methods
.method private static synthetic $values()[Ltextwarrior/common/Language$Type;
    .registers 3

    const/4 v0, 0x7

    new-array v0, v0, [Ltextwarrior/common/Language$Type;

    const/4 v1, 0x0

    .line 30
    sget-object v2, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Ltextwarrior/common/Language$Type;->CSS:Ltextwarrior/common/Language$Type;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Ltextwarrior/common/Language$Type;->JS:Ltextwarrior/common/Language$Type;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Ltextwarrior/common/Language$Type;->JSON:Ltextwarrior/common/Language$Type;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Ltextwarrior/common/Language$Type;->XML:Ltextwarrior/common/Language$Type;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Ltextwarrior/common/Language$Type;->TEXT:Ltextwarrior/common/Language$Type;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 31
    new-instance v0, Ltextwarrior/common/Language$Type;

    const-string v1, "HTML"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/Language$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    .line 32
    new-instance v0, Ltextwarrior/common/Language$Type;

    const-string v1, "CSS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/Language$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/Language$Type;->CSS:Ltextwarrior/common/Language$Type;

    .line 33
    new-instance v0, Ltextwarrior/common/Language$Type;

    const-string v1, "JS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/Language$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/Language$Type;->JS:Ltextwarrior/common/Language$Type;

    .line 34
    new-instance v0, Ltextwarrior/common/Language$Type;

    const-string v1, "PHP"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/Language$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    .line 35
    new-instance v0, Ltextwarrior/common/Language$Type;

    const-string v1, "JSON"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/Language$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/Language$Type;->JSON:Ltextwarrior/common/Language$Type;

    .line 36
    new-instance v0, Ltextwarrior/common/Language$Type;

    const-string v1, "XML"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/Language$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/Language$Type;->XML:Ltextwarrior/common/Language$Type;

    .line 37
    new-instance v0, Ltextwarrior/common/Language$Type;

    const-string v1, "TEXT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/Language$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/Language$Type;->TEXT:Ltextwarrior/common/Language$Type;

    .line 30
    invoke-static {}, Ltextwarrior/common/Language$Type;->$values()[Ltextwarrior/common/Language$Type;

    move-result-object v0

    sput-object v0, Ltextwarrior/common/Language$Type;->$VALUES:[Ltextwarrior/common/Language$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ltextwarrior/common/Language$Type;
    .registers 2

    .line 30
    const-class v0, Ltextwarrior/common/Language$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ltextwarrior/common/Language$Type;

    return-object p0
.end method

.method public static values()[Ltextwarrior/common/Language$Type;
    .registers 1

    .line 30
    sget-object v0, Ltextwarrior/common/Language$Type;->$VALUES:[Ltextwarrior/common/Language$Type;

    invoke-virtual {v0}, [Ltextwarrior/common/Language$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ltextwarrior/common/Language$Type;

    return-object v0
.end method
