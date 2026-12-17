###### Class com.venter.hopweb.u.add.ChooseColor (com.venter.hopweb.u.add.ChooseColor)
.class public Lcom/venter/hopweb/u/add/ChooseColor;
.super Ljava/lang/Object;
.source "ChooseColor.java"


# instance fields
.field HEXText:Ljava/lang/String;

.field IsWell:Z

.field private ToColor:Ljava/lang/String;

.field private colorString:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetcolorString(Lcom/venter/hopweb/u/add/ChooseColor;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/venter/hopweb/u/add/ChooseColor;->colorString:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcolorString(Lcom/venter/hopweb/u/add/ChooseColor;Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/u/add/ChooseColor;->colorString:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lcom/venter/hopweb/u/add/ChooseColor;->ToColor:Ljava/lang/String;

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Lcom/venter/hopweb/u/add/ChooseColor;->IsWell:Z

    return-void
.end method

.method public static convertToRGB(IZ)Ljava/lang/String;
    .registers 7

    .line 69
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 70
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 71
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    .line 72
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "0"

    const/4 v4, 0x1

    if-ne v2, v4, :cond_2e

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 76
    :cond_2e
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v4, :cond_41

    .line 77
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 80
    :cond_41
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v4, :cond_54

    .line 81
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_54
    if-eqz p1, :cond_7a

    .line 85
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 87
    :cond_7a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public choose(Landroid/content/Context;Ljava/lang/String;Landroid/widget/EditText;)V
    .registers 4

    .line 26
    iput-object p2, p0, Lcom/venter/hopweb/u/add/ChooseColor;->colorString:Ljava/lang/String;

    .line 27
    iput-object p2, p0, Lcom/venter/hopweb/u/add/ChooseColor;->HEXText:Ljava/lang/String;

    .line 30
    :try_start_4
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 31
    iput-object p2, p0, Lcom/venter/hopweb/u/add/ChooseColor;->ToColor:Ljava/lang/String;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_a

    goto :goto_e

    :catch_a
    const-string p2, "#FFFFFF"

    .line 35
    iput-object p2, p0, Lcom/venter/hopweb/u/add/ChooseColor;->ToColor:Ljava/lang/String;

    .line 38
    :goto_e
    invoke-static {p1}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->with(Landroid/content/Context;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    const p2, 0x7f1000aa

    .line 39
    invoke-virtual {p1, p2}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->setTitle(I)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/venter/hopweb/u/add/ChooseColor;->ToColor:Ljava/lang/String;

    .line 40
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->initialColor(I)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    sget-object p2, Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;->CIRCLE:Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;

    .line 41
    invoke-virtual {p1, p2}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->wheelType(Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    const/16 p2, 0xc

    .line 42
    invoke-virtual {p1, p2}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->density(I)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    .line 43
    invoke-virtual {p1}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->lightnessSliderOnly()Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    new-instance p2, Lcom/venter/hopweb/u/add/ChooseColor$2;

    invoke-direct {p2, p0}, Lcom/venter/hopweb/u/add/ChooseColor$2;-><init>(Lcom/venter/hopweb/u/add/ChooseColor;)V

    .line 44
    invoke-virtual {p1, p2}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->setOnColorSelectedListener(Lcom/flask/colorpicker/OnColorSelectedListener;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    new-instance p2, Lcom/venter/hopweb/u/add/ChooseColor$1;

    invoke-direct {p2, p0, p3}, Lcom/venter/hopweb/u/add/ChooseColor$1;-><init>(Lcom/venter/hopweb/u/add/ChooseColor;Landroid/widget/EditText;)V

    const p3, 0x104000a

    .line 50
    invoke-virtual {p1, p3, p2}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->setPositiveButton(ILcom/flask/colorpicker/builder/ColorPickerClickListener;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    .line 58
    invoke-virtual {p1, p2, p3}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    .line 59
    invoke-virtual {p1}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->build()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 60
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public noWell()Lcom/venter/hopweb/u/add/ChooseColor;
    .registers 2

    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lcom/venter/hopweb/u/add/ChooseColor;->IsWell:Z

    return-object p0
.end method

###### Class com.venter.hopweb.u.add.ChooseColor.AnonymousClass1 (com.venter.hopweb.u.add.ChooseColor$1)
.class Lcom/venter/hopweb/u/add/ChooseColor$1;
.super Ljava/lang/Object;
.source "ChooseColor.java"

# interfaces
.implements Lcom/flask/colorpicker/builder/ColorPickerClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/u/add/ChooseColor;->choose(Landroid/content/Context;Ljava/lang/String;Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/u/add/ChooseColor;

.field final synthetic val$dialogEdit:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/u/add/ChooseColor;Landroid/widget/EditText;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 50
    iput-object p1, p0, Lcom/venter/hopweb/u/add/ChooseColor$1;->this$0:Lcom/venter/hopweb/u/add/ChooseColor;

    iput-object p2, p0, Lcom/venter/hopweb/u/add/ChooseColor$1;->val$dialogEdit:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I[Ljava/lang/Integer;)V
    .registers 4

    .line 53
    iget-object p1, p0, Lcom/venter/hopweb/u/add/ChooseColor$1;->this$0:Lcom/venter/hopweb/u/add/ChooseColor;

    iget-boolean p3, p1, Lcom/venter/hopweb/u/add/ChooseColor;->IsWell:Z

    invoke-static {p2, p3}, Lcom/venter/hopweb/u/add/ChooseColor;->convertToRGB(IZ)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/venter/hopweb/u/add/ChooseColor;->HEXText:Ljava/lang/String;

    .line 54
    iget-object p1, p0, Lcom/venter/hopweb/u/add/ChooseColor$1;->this$0:Lcom/venter/hopweb/u/add/ChooseColor;

    iget-object p2, p1, Lcom/venter/hopweb/u/add/ChooseColor;->HEXText:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/add/ChooseColor;->-$$Nest$fputcolorString(Lcom/venter/hopweb/u/add/ChooseColor;Ljava/lang/String;)V

    .line 55
    iget-object p1, p0, Lcom/venter/hopweb/u/add/ChooseColor$1;->val$dialogEdit:Landroid/widget/EditText;

    iget-object p2, p0, Lcom/venter/hopweb/u/add/ChooseColor$1;->this$0:Lcom/venter/hopweb/u/add/ChooseColor;

    invoke-static {p2}, Lcom/venter/hopweb/u/add/ChooseColor;->-$$Nest$fgetcolorString(Lcom/venter/hopweb/u/add/ChooseColor;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

###### Class com.venter.hopweb.u.add.ChooseColor.AnonymousClass2 (com.venter.hopweb.u.add.ChooseColor$2)
.class Lcom/venter/hopweb/u/add/ChooseColor$2;
.super Ljava/lang/Object;
.source "ChooseColor.java"

# interfaces
.implements Lcom/flask/colorpicker/OnColorSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/u/add/ChooseColor;->choose(Landroid/content/Context;Ljava/lang/String;Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/u/add/ChooseColor;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/u/add/ChooseColor;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/venter/hopweb/u/add/ChooseColor$2;->this$0:Lcom/venter/hopweb/u/add/ChooseColor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorSelected(I)V
    .registers 4

    .line 47
    iget-object v0, p0, Lcom/venter/hopweb/u/add/ChooseColor$2;->this$0:Lcom/venter/hopweb/u/add/ChooseColor;

    iget-boolean v1, v0, Lcom/venter/hopweb/u/add/ChooseColor;->IsWell:Z

    invoke-static {p1, v1}, Lcom/venter/hopweb/u/add/ChooseColor;->convertToRGB(IZ)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/venter/hopweb/u/add/ChooseColor;->HEXText:Ljava/lang/String;

    return-void
.end method
