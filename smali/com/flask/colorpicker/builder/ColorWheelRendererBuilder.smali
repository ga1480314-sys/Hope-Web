###### Class com.flask.colorpicker.builder.ColorWheelRendererBuilder (com.flask.colorpicker.builder.ColorWheelRendererBuilder)
.class public Lcom/flask/colorpicker/builder/ColorWheelRendererBuilder;
.super Ljava/lang/Object;
.source "ColorWheelRendererBuilder.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getRenderer(Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;)Lcom/flask/colorpicker/renderer/ColorWheelRenderer;
    .registers 2

    .line 10
    sget-object v0, Lcom/flask/colorpicker/builder/ColorWheelRendererBuilder$1;->$SwitchMap$com$flask$colorpicker$ColorPickerView$WHEEL_TYPE:[I

    invoke-virtual {p0}, Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x2

    if-ne p0, v0, :cond_14

    .line 14
    new-instance p0, Lcom/flask/colorpicker/renderer/FlowerColorWheelRenderer;

    invoke-direct {p0}, Lcom/flask/colorpicker/renderer/FlowerColorWheelRenderer;-><init>()V

    return-object p0

    .line 16
    :cond_14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v0, "wrong WHEEL_TYPE"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 12
    :cond_1d
    new-instance p0, Lcom/flask/colorpicker/renderer/SimpleColorWheelRenderer;

    invoke-direct {p0}, Lcom/flask/colorpicker/renderer/SimpleColorWheelRenderer;-><init>()V

    return-object p0
.end method

###### Class com.flask.colorpicker.builder.ColorWheelRendererBuilder.AnonymousClass1 (com.flask.colorpicker.builder.ColorWheelRendererBuilder$1)
.class synthetic Lcom/flask/colorpicker/builder/ColorWheelRendererBuilder$1;
.super Ljava/lang/Object;
.source "ColorWheelRendererBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flask/colorpicker/builder/ColorWheelRendererBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$flask$colorpicker$ColorPickerView$WHEEL_TYPE:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 10
    invoke-static {}, Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;->values()[Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/flask/colorpicker/builder/ColorWheelRendererBuilder$1;->$SwitchMap$com$flask$colorpicker$ColorPickerView$WHEEL_TYPE:[I

    :try_start_9
    sget-object v1, Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;->CIRCLE:Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;

    invoke-virtual {v1}, Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/flask/colorpicker/builder/ColorWheelRendererBuilder$1;->$SwitchMap$com$flask$colorpicker$ColorPickerView$WHEEL_TYPE:[I

    sget-object v1, Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;->FLOWER:Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;

    invoke-virtual {v1}, Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method
