###### Class textwarrior.common.AutoIndent (textwarrior.common.AutoIndent)
.class public Ltextwarrior/common/AutoIndent;
.super Ljava/lang/Object;
.source "AutoIndent.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createAutoIndent(Ljava/lang/CharSequence;)I
    .registers 5

    .line 8
    new-instance v0, Ltextwarrior/common/CLexer;

    new-instance v1, Ljava/io/StringReader;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ltextwarrior/common/CLexer;-><init>(Ljava/io/Reader;)V

    const/4 p0, 0x0

    .line 12
    :goto_f
    :try_start_f
    invoke-virtual {v0}, Ltextwarrior/common/CLexer;->yylex()Ltextwarrior/common/CType;

    move-result-object v1

    if-nez v1, :cond_16

    goto :goto_2f

    .line 16
    :cond_16
    invoke-virtual {v0}, Ltextwarrior/common/CLexer;->yytext()Ljava/lang/String;

    move-result-object v2

    const-string v3, "switch"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    add-int/lit8 p0, p0, 0x1

    goto :goto_f

    .line 19
    :cond_25
    invoke-static {v1}, Ltextwarrior/common/AutoIndent;->indent(Ltextwarrior/common/CType;)I

    move-result v1
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_29} :catch_2b

    add-int/2addr p0, v1

    goto :goto_f

    :catch_2b
    move-exception v0

    .line 22
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_2f
    return p0
.end method

.method private static createIndent(I)[C
    .registers 4

    const/4 v0, 0x0

    if-gez p0, :cond_6

    new-array p0, v0, [C

    return-object p0

    .line 115
    :cond_6
    new-array v1, p0, [C

    :goto_8
    if-ge v0, p0, :cond_11

    const/16 v2, 0x20

    .line 117
    aput-char v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method private static indent(Ltextwarrior/common/CType;)I
    .registers 3

    .line 29
    sget-object v0, Ltextwarrior/common/AutoIndent$1;->$SwitchMap$textwarrior$common$CType:[I

    invoke-virtual {p0}, Ltextwarrior/common/CType;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eq p0, v0, :cond_13

    if-eq p0, v1, :cond_13

    const/4 v0, 0x3

    if-eq p0, v0, :cond_13

    const/4 p0, 0x0

    return p0

    :cond_13
    return v1
.end method

###### Class textwarrior.common.AutoIndent.AnonymousClass1 (textwarrior.common.AutoIndent$1)
.class synthetic Ltextwarrior/common/AutoIndent$1;
.super Ljava/lang/Object;
.source "AutoIndent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/AutoIndent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$textwarrior$common$CType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 29
    invoke-static {}, Ltextwarrior/common/CType;->values()[Ltextwarrior/common/CType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ltextwarrior/common/AutoIndent$1;->$SwitchMap$textwarrior$common$CType:[I

    :try_start_9
    sget-object v1, Ltextwarrior/common/CType;->LBRACK:Ltextwarrior/common/CType;

    invoke-virtual {v1}, Ltextwarrior/common/CType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Ltextwarrior/common/AutoIndent$1;->$SwitchMap$textwarrior$common$CType:[I

    sget-object v1, Ltextwarrior/common/CType;->LPAREN:Ltextwarrior/common/CType;

    invoke-virtual {v1}, Ltextwarrior/common/CType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Ltextwarrior/common/AutoIndent$1;->$SwitchMap$textwarrior$common$CType:[I

    sget-object v1, Ltextwarrior/common/CType;->LBRACE:Ltextwarrior/common/CType;

    invoke-virtual {v1}, Ltextwarrior/common/CType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method
