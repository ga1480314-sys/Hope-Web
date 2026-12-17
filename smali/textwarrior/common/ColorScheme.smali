###### Class textwarrior.common.ColorScheme (textwarrior.common.ColorScheme)
.class public abstract Ltextwarrior/common/ColorScheme;
.super Ljava/lang/Object;
.source "ColorScheme.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/common/ColorScheme$Colorable;
    }
.end annotation


# static fields
.field private static final BLACK:I = -0x1000000

.field private static final BLUE:I = -0xffff01

.field private static final DARK_RED:I = -0x5ceaeb

.field private static final GREEN:I = -0x775578

.field private static final GREY:I = -0x7f7f80

.field private static final INDIGO:I = -0xd5bf01

.field private static final LIGHT_BLUE:I = -0x9f7f01

.field private static final LIGHT_BLUE2:I = -0xbf4f01

.field private static final LIGHT_GREY:I = -0x555556

.field private static final MAROON:I = -0x800000

.field private static final OLIVE_GREEN:I = -0xc080a1

.field private static final PINK:I = -0x2fbf23

.field private static final PURPLE:I = -0x22bb78

.field private static final RED:I = -0x10000

.field private static final WHITE:I = -0x20


# instance fields
.field protected _colors:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ltextwarrior/common/ColorScheme$Colorable;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-direct {p0}, Ltextwarrior/common/ColorScheme;->generateDefaultColors()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Ltextwarrior/common/ColorScheme;->_colors:Ljava/util/HashMap;

    return-void
.end method

.method private generateDefaultColors()Ljava/util/HashMap;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ltextwarrior/common/ColorScheme$Colorable;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 93
    new-instance v0, Ljava/util/HashMap;

    invoke-static {}, Ltextwarrior/common/ColorScheme$Colorable;->values()[Ltextwarrior/common/ColorScheme$Colorable;

    move-result-object v1

    array-length v1, v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 94
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const/high16 v2, -0x1000000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const v2, -0x1f1f20

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const v2, -0xd54001

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->CARET_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const/16 v2, -0x20

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->CARET_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const v2, -0xbf4f01

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->CARET_DISABLED:Ltextwarrior/common/ColorScheme$Colorable;

    const v2, -0x7f7f80

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->LINE_HIGHLIGHT:Ltextwarrior/common/ColorScheme$Colorable;

    const/high16 v3, 0x10000000

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->NON_PRINTING_GLYPH:Ltextwarrior/common/ColorScheme$Colorable;

    const v3, -0x424243

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->COMMENT:Ltextwarrior/common/ColorScheme$Colorable;

    const v3, -0xc080a1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->KEYWORD:Ltextwarrior/common/ColorScheme$Colorable;

    const v3, -0xff6901

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->NAME:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->NUMBER:Ltextwarrior/common/ColorScheme$Colorable;

    const v2, -0x16e19d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->STRING:Ltextwarrior/common/ColorScheme$Colorable;

    const v2, -0x5ceaeb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->SECONDARY:Ltextwarrior/common/ColorScheme$Colorable;

    const v2, -0xfc560c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public getColor(Ltextwarrior/common/ColorScheme$Colorable;)I
    .registers 4

    .line 33
    iget-object v0, p0, Ltextwarrior/common/ColorScheme;->_colors:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_1e

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Color not specified for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    .line 39
    :cond_1e
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getTokenColor(I)I
    .registers 3

    if-eqz p1, :cond_38

    const/4 v0, 0x1

    if-eq p1, v0, :cond_35

    const/4 v0, 0x2

    if-eq p1, v0, :cond_32

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2f

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2c

    const/16 v0, 0x1e

    if-eq p1, v0, :cond_29

    const/16 v0, 0x28

    if-eq p1, v0, :cond_29

    const/16 v0, 0x32

    if-eq p1, v0, :cond_26

    const/16 v0, 0x33

    if-eq p1, v0, :cond_26

    const-string p1, "Invalid token type"

    .line 78
    invoke-static {p1}, Ltextwarrior/common/TextWarriorException;->fail(Ljava/lang/String;)V

    .line 79
    sget-object p1, Ltextwarrior/common/ColorScheme$Colorable;->FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    goto :goto_3a

    .line 64
    :cond_26
    sget-object p1, Ltextwarrior/common/ColorScheme$Colorable;->STRING:Ltextwarrior/common/ColorScheme$Colorable;

    goto :goto_3a

    .line 60
    :cond_29
    sget-object p1, Ltextwarrior/common/ColorScheme$Colorable;->COMMENT:Ltextwarrior/common/ColorScheme$Colorable;

    goto :goto_3a

    .line 67
    :cond_2c
    sget-object p1, Ltextwarrior/common/ColorScheme$Colorable;->NUMBER:Ltextwarrior/common/ColorScheme$Colorable;

    goto :goto_3a

    .line 55
    :cond_2f
    sget-object p1, Ltextwarrior/common/ColorScheme$Colorable;->NAME:Ltextwarrior/common/ColorScheme$Colorable;

    goto :goto_3a

    .line 72
    :cond_32
    sget-object p1, Ltextwarrior/common/ColorScheme$Colorable;->SECONDARY:Ltextwarrior/common/ColorScheme$Colorable;

    goto :goto_3a

    .line 52
    :cond_35
    sget-object p1, Ltextwarrior/common/ColorScheme$Colorable;->KEYWORD:Ltextwarrior/common/ColorScheme$Colorable;

    goto :goto_3a

    .line 49
    :cond_38
    sget-object p1, Ltextwarrior/common/ColorScheme$Colorable;->FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    .line 82
    :goto_3a
    invoke-virtual {p0, p1}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result p1

    return p1
.end method

.method public abstract isDark()Z
.end method

.method public setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V
    .registers 4

    .line 28
    iget-object v0, p0, Ltextwarrior/common/ColorScheme;->_colors:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class textwarrior.common.ColorScheme.Colorable (textwarrior.common.ColorScheme$Colorable)
.class public final enum Ltextwarrior/common/ColorScheme$Colorable;
.super Ljava/lang/Enum;
.source "ColorScheme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/common/ColorScheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Colorable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ltextwarrior/common/ColorScheme$Colorable;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum CARET_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum CARET_DISABLED:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum CARET_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum COMMENT:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum KEYWORD:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum LINE_HIGHLIGHT:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum NAME:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum NON_PRINTING_GLYPH:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum NUMBER:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum SECONDARY:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum SELECTION_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum SELECTION_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

.field public static final enum STRING:Ltextwarrior/common/ColorScheme$Colorable;


# direct methods
.method private static synthetic $values()[Ltextwarrior/common/ColorScheme$Colorable;
    .registers 3

    const/16 v0, 0xf

    new-array v0, v0, [Ltextwarrior/common/ColorScheme$Colorable;

    const/4 v1, 0x0

    .line 16
    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->CARET_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->CARET_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->CARET_DISABLED:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->LINE_HIGHLIGHT:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->NON_PRINTING_GLYPH:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->COMMENT:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->KEYWORD:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->NAME:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->NUMBER:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->STRING:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Ltextwarrior/common/ColorScheme$Colorable;->SECONDARY:Ltextwarrior/common/ColorScheme$Colorable;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 18
    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "FOREGROUND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "BACKGROUND"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "SELECTION_FOREGROUND"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "SELECTION_BACKGROUND"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    .line 19
    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "CARET_FOREGROUND"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->CARET_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "CARET_BACKGROUND"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->CARET_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "CARET_DISABLED"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->CARET_DISABLED:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "LINE_HIGHLIGHT"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->LINE_HIGHLIGHT:Ltextwarrior/common/ColorScheme$Colorable;

    .line 20
    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "NON_PRINTING_GLYPH"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->NON_PRINTING_GLYPH:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "COMMENT"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->COMMENT:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "KEYWORD"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->KEYWORD:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "NAME"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->NAME:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "NUMBER"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->NUMBER:Ltextwarrior/common/ColorScheme$Colorable;

    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "STRING"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->STRING:Ltextwarrior/common/ColorScheme$Colorable;

    .line 21
    new-instance v0, Ltextwarrior/common/ColorScheme$Colorable;

    const-string v1, "SECONDARY"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Ltextwarrior/common/ColorScheme$Colorable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->SECONDARY:Ltextwarrior/common/ColorScheme$Colorable;

    .line 16
    invoke-static {}, Ltextwarrior/common/ColorScheme$Colorable;->$values()[Ltextwarrior/common/ColorScheme$Colorable;

    move-result-object v0

    sput-object v0, Ltextwarrior/common/ColorScheme$Colorable;->$VALUES:[Ltextwarrior/common/ColorScheme$Colorable;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ltextwarrior/common/ColorScheme$Colorable;
    .registers 2

    .line 16
    const-class v0, Ltextwarrior/common/ColorScheme$Colorable;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ltextwarrior/common/ColorScheme$Colorable;

    return-object p0
.end method

.method public static values()[Ltextwarrior/common/ColorScheme$Colorable;
    .registers 1

    .line 16
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->$VALUES:[Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v0}, [Ltextwarrior/common/ColorScheme$Colorable;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ltextwarrior/common/ColorScheme$Colorable;

    return-object v0
.end method
