###### Class textwarrior.common.ColorSchemeLight (textwarrior.common.ColorSchemeLight)
.class public Ltextwarrior/common/ColorSchemeLight;
.super Ltextwarrior/common/ColorScheme;
.source "ColorSchemeLight.java"


# static fields
.field private static final OFF_BLACK:I = -0xcccccd

.field private static final OFF_WHITE:I = -0xf0f13


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ltextwarrior/common/ColorScheme;-><init>()V

    return-void
.end method


# virtual methods
.method public isDark()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
