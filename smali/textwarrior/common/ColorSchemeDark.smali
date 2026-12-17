###### Class textwarrior.common.ColorSchemeDark (textwarrior.common.ColorSchemeDark)
.class public Ltextwarrior/common/ColorSchemeDark;
.super Ltextwarrior/common/ColorScheme;
.source "ColorSchemeDark.java"


# static fields
.field private static final BEIGE:I = -0x284583

.field private static final DARK_GREY:I = -0x9f9fa0

.field private static final FLUORESCENT_YELLOW:I = -0x100e6d

.field private static final JUNGLE_GREEN:I = -0x9f74b2

.field private static final LIGHT_GREY:I = -0x2c2c2d

.field private static final MARINE:I = -0xa9632a

.field private static final OCEAN_BLUE:I = -0xda9c6b

.field private static final OFF_BLACK:I = -0xfbfbfc

.field private static final OFF_WHITE:I = -0x2f2d2d

.field private static final PEACH:I = -0x29627b


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 15
    invoke-direct {p0}, Ltextwarrior/common/ColorScheme;-><init>()V

    .line 16
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 17
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const v1, -0xdededf

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 18
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const v1, -0x1f1f20

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 19
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->SELECTION_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    const v1, -0x8a8a8b

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 20
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->LINE_HIGHLIGHT:Ltextwarrior/common/ColorScheme$Colorable;

    const v1, 0x15ffffff

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 21
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->NON_PRINTING_GLYPH:Ltextwarrior/common/ColorScheme$Colorable;

    const v1, -0x764f1f

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 22
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->COMMENT:Ltextwarrior/common/ColorScheme$Colorable;

    const v1, -0x424243

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 23
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->KEYWORD:Ltextwarrior/common/ColorScheme$Colorable;

    const v1, -0xa8400

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 24
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->NUMBER:Ltextwarrior/common/ColorScheme$Colorable;

    const v1, -0x743cb6

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 25
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->STRING:Ltextwarrior/common/ColorScheme$Colorable;

    const v1, -0x16e19d

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    .line 26
    sget-object v0, Ltextwarrior/common/ColorScheme$Colorable;->SECONDARY:Ltextwarrior/common/ColorScheme$Colorable;

    const/16 v1, -0x5fc1

    invoke-virtual {p0, v0, v1}, Ltextwarrior/common/ColorSchemeDark;->setColor(Ltextwarrior/common/ColorScheme$Colorable;I)V

    return-void
.end method


# virtual methods
.method public isDark()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
