###### Class textwarrior.android.KeysInterpreter (textwarrior.android.KeysInterpreter)
.class public Ltextwarrior/android/KeysInterpreter;
.super Ljava/lang/Object;
.source "KeysInterpreter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isBackspace(Landroid/view/KeyEvent;)Z
    .registers 2

    .line 65
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    const/16 v0, 0x43

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public static isNavigationKey(Landroid/view/KeyEvent;)Z
    .registers 2

    .line 77
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    const/16 v0, 0x14

    if-eq p0, v0, :cond_17

    const/16 v0, 0x13

    if-eq p0, v0, :cond_17

    const/16 v0, 0x16

    if-eq p0, v0, :cond_17

    const/16 v0, 0x15

    if-ne p0, v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p0, 0x1

    :goto_18
    return p0
.end method

.method private static isNewline(Landroid/view/KeyEvent;)Z
    .registers 2

    .line 69
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    const/16 v0, 0x42

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private static isSpace(Landroid/view/KeyEvent;)Z
    .registers 2

    .line 73
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    const/16 v0, 0x3e

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public static isSwitchPanel(Landroid/view/KeyEvent;)Z
    .registers 2

    .line 21
    invoke-virtual {p0}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 22
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    const/16 v0, 0x42

    if-ne p0, v0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private static isTab(Landroid/view/KeyEvent;)Z
    .registers 3

    .line 59
    invoke-virtual {p0}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 60
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x3e

    if-eq v0, v1, :cond_16

    .line 61
    :cond_e
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    const/16 v0, 0x3d

    if-ne p0, v0, :cond_18

    :cond_16
    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method public static keyEventToPrintableChar(Landroid/view/KeyEvent;)C
    .registers 2

    .line 37
    invoke-static {p0}, Ltextwarrior/android/KeysInterpreter;->isNewline(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 p0, 0xa

    goto :goto_35

    .line 40
    :cond_9
    invoke-static {p0}, Ltextwarrior/android/KeysInterpreter;->isBackspace(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/16 p0, 0x8

    goto :goto_35

    .line 45
    :cond_12
    invoke-static {p0}, Ltextwarrior/android/KeysInterpreter;->isTab(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const/16 p0, 0x9

    goto :goto_35

    .line 48
    :cond_1b
    invoke-static {p0}, Ltextwarrior/android/KeysInterpreter;->isSpace(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_24

    const/16 p0, 0x20

    goto :goto_35

    .line 51
    :cond_24
    invoke-virtual {p0}, Landroid/view/KeyEvent;->isPrintingKey()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 52
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result p0

    int-to-char p0, p0

    goto :goto_35

    :cond_34
    const/4 p0, 0x0

    :goto_35
    return p0
.end method
