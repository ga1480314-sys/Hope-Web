###### Class textwarrior.common.CType (textwarrior.common.CType)
.class public final enum Ltextwarrior/common/CType;
.super Ljava/lang/Enum;
.source "CType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ltextwarrior/common/CType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ltextwarrior/common/CType;

.field public static final enum CHARACTER_LITERAL:Ltextwarrior/common/CType;

.field public static final enum COMMA:Ltextwarrior/common/CType;

.field public static final enum COMMENT:Ltextwarrior/common/CType;

.field public static final enum DOT:Ltextwarrior/common/CType;

.field public static final enum EOF:Ltextwarrior/common/CType;

.field public static final enum FLOATING_POINT_LITERAL:Ltextwarrior/common/CType;

.field public static final enum INTEGER_LITERAL:Ltextwarrior/common/CType;

.field public static final enum KEYWORD:Ltextwarrior/common/CType;

.field public static final enum LBRACE:Ltextwarrior/common/CType;

.field public static final enum LBRACK:Ltextwarrior/common/CType;

.field public static final enum LPAREN:Ltextwarrior/common/CType;

.field public static final enum NEW_LINE:Ltextwarrior/common/CType;

.field public static final enum OPERATOR:Ltextwarrior/common/CType;

.field public static final enum RBRACE:Ltextwarrior/common/CType;

.field public static final enum RBRACK:Ltextwarrior/common/CType;

.field public static final enum RPAREN:Ltextwarrior/common/CType;

.field public static final enum SEMICOLON:Ltextwarrior/common/CType;

.field public static final enum STRING:Ltextwarrior/common/CType;

.field public static final enum STRING_LITERAL:Ltextwarrior/common/CType;

.field public static final enum WHITE_CHAR:Ltextwarrior/common/CType;

.field public static final enum WHITE_SPACE:Ltextwarrior/common/CType;


# direct methods
.method private static synthetic $values()[Ltextwarrior/common/CType;
    .registers 3

    const/16 v0, 0x15

    new-array v0, v0, [Ltextwarrior/common/CType;

    const/4 v1, 0x0

    .line 2
    sget-object v2, Ltextwarrior/common/CType;->EOF:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Ltextwarrior/common/CType;->INTEGER_LITERAL:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Ltextwarrior/common/CType;->KEYWORD:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Ltextwarrior/common/CType;->FLOATING_POINT_LITERAL:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Ltextwarrior/common/CType;->COMMENT:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Ltextwarrior/common/CType;->STRING_LITERAL:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Ltextwarrior/common/CType;->COMMA:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Ltextwarrior/common/CType;->SEMICOLON:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Ltextwarrior/common/CType;->RBRACK:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Ltextwarrior/common/CType;->LBRACK:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Ltextwarrior/common/CType;->LPAREN:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Ltextwarrior/common/CType;->RPAREN:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Ltextwarrior/common/CType;->RBRACE:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Ltextwarrior/common/CType;->LBRACE:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Ltextwarrior/common/CType;->DOT:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Ltextwarrior/common/CType;->OPERATOR:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Ltextwarrior/common/CType;->CHARACTER_LITERAL:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Ltextwarrior/common/CType;->STRING:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Ltextwarrior/common/CType;->WHITE_SPACE:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Ltextwarrior/common/CType;->NEW_LINE:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Ltextwarrior/common/CType;->WHITE_CHAR:Ltextwarrior/common/CType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 3
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "EOF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->EOF:Ltextwarrior/common/CType;

    .line 4
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "INTEGER_LITERAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->INTEGER_LITERAL:Ltextwarrior/common/CType;

    .line 5
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "KEYWORD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->KEYWORD:Ltextwarrior/common/CType;

    .line 6
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "FLOATING_POINT_LITERAL"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->FLOATING_POINT_LITERAL:Ltextwarrior/common/CType;

    .line 7
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "COMMENT"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->COMMENT:Ltextwarrior/common/CType;

    .line 8
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "STRING_LITERAL"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->STRING_LITERAL:Ltextwarrior/common/CType;

    .line 9
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "COMMA"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->COMMA:Ltextwarrior/common/CType;

    .line 10
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "SEMICOLON"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->SEMICOLON:Ltextwarrior/common/CType;

    .line 11
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "RBRACK"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->RBRACK:Ltextwarrior/common/CType;

    .line 12
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "LBRACK"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->LBRACK:Ltextwarrior/common/CType;

    .line 13
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "LPAREN"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->LPAREN:Ltextwarrior/common/CType;

    .line 14
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "RPAREN"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->RPAREN:Ltextwarrior/common/CType;

    .line 15
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "RBRACE"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->RBRACE:Ltextwarrior/common/CType;

    .line 16
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "LBRACE"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->LBRACE:Ltextwarrior/common/CType;

    .line 17
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "DOT"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->DOT:Ltextwarrior/common/CType;

    .line 18
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "OPERATOR"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->OPERATOR:Ltextwarrior/common/CType;

    .line 19
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "CHARACTER_LITERAL"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->CHARACTER_LITERAL:Ltextwarrior/common/CType;

    .line 20
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "STRING"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->STRING:Ltextwarrior/common/CType;

    .line 21
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "WHITE_SPACE"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->WHITE_SPACE:Ltextwarrior/common/CType;

    .line 22
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "NEW_LINE"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->NEW_LINE:Ltextwarrior/common/CType;

    .line 23
    new-instance v0, Ltextwarrior/common/CType;

    const-string v1, "WHITE_CHAR"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/CType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/CType;->WHITE_CHAR:Ltextwarrior/common/CType;

    .line 2
    invoke-static {}, Ltextwarrior/common/CType;->$values()[Ltextwarrior/common/CType;

    move-result-object v0

    sput-object v0, Ltextwarrior/common/CType;->$VALUES:[Ltextwarrior/common/CType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ltextwarrior/common/CType;
    .registers 2

    .line 2
    const-class v0, Ltextwarrior/common/CType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ltextwarrior/common/CType;

    return-object p0
.end method

.method public static values()[Ltextwarrior/common/CType;
    .registers 1

    .line 2
    sget-object v0, Ltextwarrior/common/CType;->$VALUES:[Ltextwarrior/common/CType;

    invoke-virtual {v0}, [Ltextwarrior/common/CType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ltextwarrior/common/CType;

    return-object v0
.end method
