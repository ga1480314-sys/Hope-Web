###### Class textwarrior.common.LanguageNonProg (textwarrior.common.LanguageNonProg)
.class public Ltextwarrior/common/LanguageNonProg;
.super Ltextwarrior/common/Language;
.source "LanguageNonProg.java"


# static fields
.field public static _theOne:Ltextwarrior/common/Language;

.field private static final keywords:[Ljava/lang/String;

.field private static final operators:[C


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 18
    sput-object v1, Ltextwarrior/common/LanguageNonProg;->keywords:[Ljava/lang/String;

    new-array v0, v0, [C

    .line 20
    sput-object v0, Ltextwarrior/common/LanguageNonProg;->operators:[C

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Ltextwarrior/common/Language;-><init>()V

    .line 31
    sget-object v0, Ltextwarrior/common/LanguageNonProg;->keywords:[Ljava/lang/String;

    invoke-super {p0, v0}, Ltextwarrior/common/Language;->setKeywords([Ljava/lang/String;)V

    .line 32
    sget-object v0, Ltextwarrior/common/LanguageNonProg;->operators:[C

    invoke-super {p0, v0}, Ltextwarrior/common/Language;->setOperators([C)V

    return-void
.end method

.method public static getInstance()Ltextwarrior/common/Language;
    .registers 1

    .line 24
    sget-object v0, Ltextwarrior/common/LanguageNonProg;->_theOne:Ltextwarrior/common/Language;

    if-nez v0, :cond_b

    .line 25
    new-instance v0, Ltextwarrior/common/LanguageNonProg;

    invoke-direct {v0}, Ltextwarrior/common/LanguageNonProg;-><init>()V

    sput-object v0, Ltextwarrior/common/LanguageNonProg;->_theOne:Ltextwarrior/common/Language;

    .line 27
    :cond_b
    sget-object v0, Ltextwarrior/common/LanguageNonProg;->_theOne:Ltextwarrior/common/Language;

    return-object v0
.end method


# virtual methods
.method public isDelimiterA(C)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public isDelimiterB(C)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public isEscapeChar(C)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public isLineAStart(C)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public isLineStart(CC)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public isMultilineEndDelimiter(CC)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public isMultilineStartDelimiter(CC)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public isProgLang()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
