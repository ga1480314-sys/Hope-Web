###### Class com.flask.colorpicker.builder.PaintBuilder (com.flask.colorpicker.builder.PaintBuilder)
.class public Lcom/flask/colorpicker/builder/PaintBuilder;
.super Ljava/lang/Object;
.source "PaintBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createAlphaBackgroundPattern(I)Landroid/graphics/Bitmap;
    .registers 14

    .line 70
    invoke-static {}, Lcom/flask/colorpicker/builder/PaintBuilder;->newPaint()Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    .line 71
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 72
    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p0, v1

    .line 73
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 v9, 0x0

    move v10, v9

    :goto_1d
    const/4 v11, 0x2

    if-ge v10, v11, :cond_4c

    move v1, v9

    :goto_21
    if-ge v1, v11, :cond_49

    add-int v2, v10, v1

    .line 76
    rem-int/2addr v2, v11

    if-nez v2, :cond_2d

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_33

    :cond_2d
    const v2, -0x2f2f30

    .line 77
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    :goto_33
    mul-int v2, v10, p0

    int-to-float v2, v2

    mul-int v3, v1, p0

    int-to-float v3, v3

    add-int/lit8 v4, v10, 0x1

    mul-int/2addr v4, p0

    int-to-float v4, v4

    add-int/lit8 v12, v1, 0x1

    mul-int v1, v12, p0

    int-to-float v5, v1

    move-object v1, v8

    move-object v6, v0

    .line 78
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v1, v12

    goto :goto_21

    :cond_49
    add-int/lit8 v10, v10, 0x1

    goto :goto_1d

    :cond_4c
    return-object v7
.end method

.method public static createAlphaPatternShader(I)Landroid/graphics/Shader;
    .registers 4

    .line 64
    div-int/lit8 p0, p0, 0x2

    const/16 v0, 0x8

    mul-int/lit8 p0, p0, 0x2

    .line 65
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 66
    new-instance v0, Landroid/graphics/BitmapShader;

    invoke-static {p0}, Lcom/flask/colorpicker/builder/PaintBuilder;->createAlphaBackgroundPattern(I)Landroid/graphics/Bitmap;

    move-result-object p0

    sget-object v1, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, p0, v1, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    return-object v0
.end method

.method public static newPaint()Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
    .registers 2

    .line 13
    new-instance v0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;-><init>(Lcom/flask/colorpicker/builder/PaintBuilder$1;)V

    return-object v0
.end method

###### Class com.flask.colorpicker.builder.PaintBuilder.AnonymousClass1 (com.flask.colorpicker.builder.PaintBuilder$1)
.class synthetic Lcom/flask/colorpicker/builder/PaintBuilder$1;
.super Ljava/lang/Object;
.source "PaintBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flask/colorpicker/builder/PaintBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class com.flask.colorpicker.builder.PaintBuilder.PaintHolder (com.flask.colorpicker.builder.PaintBuilder$PaintHolder)
.class public Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
.super Ljava/lang/Object;
.source "PaintBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flask/colorpicker/builder/PaintBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PaintHolder"
.end annotation


# instance fields
.field private paint:Landroid/graphics/Paint;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->paint:Landroid/graphics/Paint;

    return-void
.end method

.method synthetic constructor <init>(Lcom/flask/colorpicker/builder/PaintBuilder$1;)V
    .registers 2

    .line 16
    invoke-direct {p0}, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;-><init>()V

    return-void
.end method


# virtual methods
.method public antiAlias(Z)Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
    .registers 3

    .line 29
    iget-object v0, p0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-object p0
.end method

.method public build()Landroid/graphics/Paint;
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->paint:Landroid/graphics/Paint;

    return-object v0
.end method

.method public color(I)Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
    .registers 3

    .line 24
    iget-object v0, p0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-object p0
.end method

.method public mode(Landroid/graphics/PorterDuff$Mode;)Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
    .registers 4

    .line 39
    iget-object v0, p0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    invoke-direct {v1, p1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    return-object p0
.end method

.method public shader(Landroid/graphics/Shader;)Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
    .registers 3

    .line 54
    iget-object v0, p0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-object p0
.end method

.method public stroke(F)Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
    .registers 3

    .line 44
    iget-object v0, p0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-object p0
.end method

.method public style(Landroid/graphics/Paint$Style;)Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
    .registers 3

    .line 34
    iget-object v0, p0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-object p0
.end method

.method public xPerMode(Landroid/graphics/PorterDuff$Mode;)Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;
    .registers 4

    .line 49
    iget-object v0, p0, Lcom/flask/colorpicker/builder/PaintBuilder$PaintHolder;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    invoke-direct {v1, p1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    return-object p0
.end method
