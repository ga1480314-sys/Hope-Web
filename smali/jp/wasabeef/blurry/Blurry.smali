###### Class jp.wasabeef.blurry.Blurry (jp.wasabeef.blurry.Blurry)
.class public Ljp/wasabeef/blurry/Blurry;
.super Ljava/lang/Object;
.source "Blurry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/wasabeef/blurry/Blurry$ImageComposer;,
        Ljp/wasabeef/blurry/Blurry$BitmapComposer;,
        Ljp/wasabeef/blurry/Blurry$Composer;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Blurry"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .line 27
    sget-object v0, Ljp/wasabeef/blurry/Blurry;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static delete(Landroid/view/ViewGroup;)V
    .registers 2

    .line 36
    sget-object v0, Ljp/wasabeef/blurry/Blurry;->TAG:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 38
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_b
    return-void
.end method

.method public static with(Landroid/content/Context;)Ljp/wasabeef/blurry/Blurry$Composer;
    .registers 2

    .line 32
    new-instance v0, Ljp/wasabeef/blurry/Blurry$Composer;

    invoke-direct {v0, p0}, Ljp/wasabeef/blurry/Blurry$Composer;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

###### Class jp.wasabeef.blurry.Blurry.BitmapComposer (jp.wasabeef.blurry.Blurry$BitmapComposer)
.class public Ljp/wasabeef/blurry/Blurry$BitmapComposer;
.super Ljava/lang/Object;
.source "Blurry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/wasabeef/blurry/Blurry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BitmapComposer"
.end annotation


# instance fields
.field private final async:Z

.field private final bitmap:Landroid/graphics/Bitmap;

.field private final context:Landroid/content/Context;

.field private final factor:Ljp/wasabeef/blurry/BlurFactor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;Ljp/wasabeef/blurry/BlurFactor;Z)V
    .registers 5

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    iput-object p1, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->context:Landroid/content/Context;

    .line 136
    iput-object p2, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->bitmap:Landroid/graphics/Bitmap;

    .line 137
    iput-object p3, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    .line 138
    iput-boolean p4, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->async:Z

    return-void
.end method

.method static synthetic access$400(Ljp/wasabeef/blurry/Blurry$BitmapComposer;)Landroid/content/Context;
    .registers 1

    .line 127
    iget-object p0, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->context:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public into(Landroid/widget/ImageView;)V
    .registers 7

    .line 142
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->width:I

    .line 143
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->height:I

    .line 145
    iget-boolean v0, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->async:Z

    if-eqz v0, :cond_2e

    .line 146
    new-instance v0, Ljp/wasabeef/blurry/BlurTask;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->bitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    new-instance v4, Ljp/wasabeef/blurry/Blurry$BitmapComposer$1;

    invoke-direct {v4, p0, p1}, Ljp/wasabeef/blurry/Blurry$BitmapComposer$1;-><init>(Ljp/wasabeef/blurry/Blurry$BitmapComposer;Landroid/widget/ImageView;)V

    invoke-direct {v0, v1, v2, v3, v4}, Ljp/wasabeef/blurry/BlurTask;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;Ljp/wasabeef/blurry/BlurFactor;Ljp/wasabeef/blurry/BlurTask$Callback;)V

    .line 153
    invoke-virtual {v0}, Ljp/wasabeef/blurry/BlurTask;->execute()V

    goto :goto_48

    .line 155
    :cond_2e
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 156
    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    invoke-static {v2, v3, v4}, Ljp/wasabeef/blurry/Blur;->of(Landroid/content/Context;Landroid/graphics/Bitmap;Ljp/wasabeef/blurry/BlurFactor;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 157
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_48
    return-void
.end method

###### Class jp.wasabeef.blurry.Blurry.BitmapComposer.AnonymousClass1 (jp.wasabeef.blurry.Blurry$BitmapComposer$1)
.class Ljp/wasabeef/blurry/Blurry$BitmapComposer$1;
.super Ljava/lang/Object;
.source "Blurry.java"

# interfaces
.implements Ljp/wasabeef/blurry/BlurTask$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/wasabeef/blurry/Blurry$BitmapComposer;->into(Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/wasabeef/blurry/Blurry$BitmapComposer;

.field final synthetic val$target:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Ljp/wasabeef/blurry/Blurry$BitmapComposer;Landroid/widget/ImageView;)V
    .registers 3

    .line 146
    iput-object p1, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer$1;->this$0:Ljp/wasabeef/blurry/Blurry$BitmapComposer;

    iput-object p2, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer$1;->val$target:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Landroid/graphics/Bitmap;)V
    .registers 4

    .line 149
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer$1;->this$0:Ljp/wasabeef/blurry/Blurry$BitmapComposer;

    invoke-static {v1}, Ljp/wasabeef/blurry/Blurry$BitmapComposer;->access$400(Ljp/wasabeef/blurry/Blurry$BitmapComposer;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 150
    iget-object p1, p0, Ljp/wasabeef/blurry/Blurry$BitmapComposer$1;->val$target:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class jp.wasabeef.blurry.Blurry.Composer (jp.wasabeef.blurry.Blurry$Composer)
.class public Ljp/wasabeef/blurry/Blurry$Composer;
.super Ljava/lang/Object;
.source "Blurry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/wasabeef/blurry/Blurry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Composer"
.end annotation


# instance fields
.field private animate:Z

.field private async:Z

.field private final blurredView:Landroid/view/View;

.field private final context:Landroid/content/Context;

.field private duration:I

.field private final factor:Ljp/wasabeef/blurry/BlurFactor;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x12c

    .line 49
    iput v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->duration:I

    .line 52
    iput-object p1, p0, Ljp/wasabeef/blurry/Blurry$Composer;->context:Landroid/content/Context;

    .line 53
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->blurredView:Landroid/view/View;

    .line 54
    invoke-static {}, Ljp/wasabeef/blurry/Blurry;->access$000()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 55
    new-instance p1, Ljp/wasabeef/blurry/BlurFactor;

    invoke-direct {p1}, Ljp/wasabeef/blurry/BlurFactor;-><init>()V

    iput-object p1, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    return-void
.end method

.method static synthetic access$100(Ljp/wasabeef/blurry/Blurry$Composer;)Landroid/content/Context;
    .registers 1

    .line 42
    iget-object p0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Ljp/wasabeef/blurry/Blurry$Composer;)Ljp/wasabeef/blurry/BlurFactor;
    .registers 1

    .line 42
    iget-object p0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    return-object p0
.end method

.method static synthetic access$300(Ljp/wasabeef/blurry/Blurry$Composer;Landroid/view/ViewGroup;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Ljp/wasabeef/blurry/Blurry$Composer;->addView(Landroid/view/ViewGroup;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private addView(Landroid/view/ViewGroup;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    .line 118
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->blurredView:Landroid/view/View;

    invoke-virtual {v0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 119
    iget-object p2, p0, Ljp/wasabeef/blurry/Blurry$Composer;->blurredView:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 121
    iget-boolean p1, p0, Ljp/wasabeef/blurry/Blurry$Composer;->animate:Z

    if-eqz p1, :cond_15

    .line 122
    iget-object p1, p0, Ljp/wasabeef/blurry/Blurry$Composer;->blurredView:Landroid/view/View;

    iget p2, p0, Ljp/wasabeef/blurry/Blurry$Composer;->duration:I

    invoke-static {p1, p2}, Ljp/wasabeef/blurry/Helper;->animate(Landroid/view/View;I)V

    :cond_15
    return-void
.end method


# virtual methods
.method public animate()Ljp/wasabeef/blurry/Blurry$Composer;
    .registers 2

    const/4 v0, 0x1

    .line 79
    iput-boolean v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->animate:Z

    return-object p0
.end method

.method public animate(I)Ljp/wasabeef/blurry/Blurry$Composer;
    .registers 3

    const/4 v0, 0x1

    .line 84
    iput-boolean v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->animate:Z

    .line 85
    iput p1, p0, Ljp/wasabeef/blurry/Blurry$Composer;->duration:I

    return-object p0
.end method

.method public async()Ljp/wasabeef/blurry/Blurry$Composer;
    .registers 2

    const/4 v0, 0x1

    .line 74
    iput-boolean v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->async:Z

    return-object p0
.end method

.method public capture(Landroid/view/View;)Ljp/wasabeef/blurry/Blurry$ImageComposer;
    .registers 6

    .line 90
    new-instance v0, Ljp/wasabeef/blurry/Blurry$ImageComposer;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$Composer;->context:Landroid/content/Context;

    iget-object v2, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-boolean v3, p0, Ljp/wasabeef/blurry/Blurry$Composer;->async:Z

    invoke-direct {v0, v1, p1, v2, v3}, Ljp/wasabeef/blurry/Blurry$ImageComposer;-><init>(Landroid/content/Context;Landroid/view/View;Ljp/wasabeef/blurry/BlurFactor;Z)V

    return-object v0
.end method

.method public color(I)Ljp/wasabeef/blurry/Blurry$Composer;
    .registers 3

    .line 69
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iput p1, v0, Ljp/wasabeef/blurry/BlurFactor;->color:I

    return-object p0
.end method

.method public from(Landroid/graphics/Bitmap;)Ljp/wasabeef/blurry/Blurry$BitmapComposer;
    .registers 6

    .line 94
    new-instance v0, Ljp/wasabeef/blurry/Blurry$BitmapComposer;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$Composer;->context:Landroid/content/Context;

    iget-object v2, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-boolean v3, p0, Ljp/wasabeef/blurry/Blurry$Composer;->async:Z

    invoke-direct {v0, v1, p1, v2, v3}, Ljp/wasabeef/blurry/Blurry$BitmapComposer;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;Ljp/wasabeef/blurry/BlurFactor;Z)V

    return-object v0
.end method

.method public onto(Landroid/view/ViewGroup;)V
    .registers 5

    .line 98
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->width:I

    .line 99
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->height:I

    .line 101
    iget-boolean v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->async:Z

    if-eqz v0, :cond_24

    .line 102
    new-instance v0, Ljp/wasabeef/blurry/BlurTask;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    new-instance v2, Ljp/wasabeef/blurry/Blurry$Composer$1;

    invoke-direct {v2, p0, p1}, Ljp/wasabeef/blurry/Blurry$Composer$1;-><init>(Ljp/wasabeef/blurry/Blurry$Composer;Landroid/view/ViewGroup;)V

    invoke-direct {v0, p1, v1, v2}, Ljp/wasabeef/blurry/BlurTask;-><init>(Landroid/view/View;Ljp/wasabeef/blurry/BlurFactor;Ljp/wasabeef/blurry/BlurTask$Callback;)V

    .line 110
    invoke-virtual {v0}, Ljp/wasabeef/blurry/BlurTask;->execute()V

    goto :goto_38

    .line 112
    :cond_24
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$Composer;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    invoke-static {p1, v2}, Ljp/wasabeef/blurry/Blur;->of(Landroid/view/View;Ljp/wasabeef/blurry/BlurFactor;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 113
    invoke-direct {p0, p1, v0}, Ljp/wasabeef/blurry/Blurry$Composer;->addView(Landroid/view/ViewGroup;Landroid/graphics/drawable/Drawable;)V

    :goto_38
    return-void
.end method

.method public radius(I)Ljp/wasabeef/blurry/Blurry$Composer;
    .registers 3

    .line 59
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iput p1, v0, Ljp/wasabeef/blurry/BlurFactor;->radius:I

    return-object p0
.end method

.method public sampling(I)Ljp/wasabeef/blurry/Blurry$Composer;
    .registers 3

    .line 64
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$Composer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iput p1, v0, Ljp/wasabeef/blurry/BlurFactor;->sampling:I

    return-object p0
.end method

###### Class jp.wasabeef.blurry.Blurry.Composer.AnonymousClass1 (jp.wasabeef.blurry.Blurry$Composer$1)
.class Ljp/wasabeef/blurry/Blurry$Composer$1;
.super Ljava/lang/Object;
.source "Blurry.java"

# interfaces
.implements Ljp/wasabeef/blurry/BlurTask$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/wasabeef/blurry/Blurry$Composer;->onto(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/wasabeef/blurry/Blurry$Composer;

.field final synthetic val$target:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Ljp/wasabeef/blurry/Blurry$Composer;Landroid/view/ViewGroup;)V
    .registers 3

    .line 102
    iput-object p1, p0, Ljp/wasabeef/blurry/Blurry$Composer$1;->this$0:Ljp/wasabeef/blurry/Blurry$Composer;

    iput-object p2, p0, Ljp/wasabeef/blurry/Blurry$Composer$1;->val$target:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Landroid/graphics/Bitmap;)V
    .registers 6

    .line 105
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$Composer$1;->val$target:Landroid/view/ViewGroup;

    .line 106
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Ljp/wasabeef/blurry/Blurry$Composer$1;->this$0:Ljp/wasabeef/blurry/Blurry$Composer;

    invoke-static {v2}, Ljp/wasabeef/blurry/Blurry$Composer;->access$100(Ljp/wasabeef/blurry/Blurry$Composer;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Ljp/wasabeef/blurry/Blurry$Composer$1;->this$0:Ljp/wasabeef/blurry/Blurry$Composer;

    invoke-static {v3}, Ljp/wasabeef/blurry/Blurry$Composer;->access$200(Ljp/wasabeef/blurry/Blurry$Composer;)Ljp/wasabeef/blurry/BlurFactor;

    move-result-object v3

    invoke-static {v2, p1, v3}, Ljp/wasabeef/blurry/Blur;->of(Landroid/content/Context;Landroid/graphics/Bitmap;Ljp/wasabeef/blurry/BlurFactor;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 107
    iget-object p1, p0, Ljp/wasabeef/blurry/Blurry$Composer$1;->this$0:Ljp/wasabeef/blurry/Blurry$Composer;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$Composer$1;->val$target:Landroid/view/ViewGroup;

    invoke-static {p1, v1, v0}, Ljp/wasabeef/blurry/Blurry$Composer;->access$300(Ljp/wasabeef/blurry/Blurry$Composer;Landroid/view/ViewGroup;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class jp.wasabeef.blurry.Blurry.ImageComposer (jp.wasabeef.blurry.Blurry$ImageComposer)
.class public Ljp/wasabeef/blurry/Blurry$ImageComposer;
.super Ljava/lang/Object;
.source "Blurry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/wasabeef/blurry/Blurry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ImageComposer"
.end annotation


# instance fields
.field private final async:Z

.field private final capture:Landroid/view/View;

.field private final context:Landroid/content/Context;

.field private final factor:Ljp/wasabeef/blurry/BlurFactor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Ljp/wasabeef/blurry/BlurFactor;Z)V
    .registers 5

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    iput-object p1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->context:Landroid/content/Context;

    .line 171
    iput-object p2, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    .line 172
    iput-object p3, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    .line 173
    iput-boolean p4, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->async:Z

    return-void
.end method

.method static synthetic access$500(Ljp/wasabeef/blurry/Blurry$ImageComposer;)Landroid/content/Context;
    .registers 1

    .line 162
    iget-object p0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->context:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public get()Landroid/graphics/Bitmap;
    .registers 3

    .line 196
    iget-boolean v0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->async:Z

    if-nez v0, :cond_21

    .line 197
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->width:I

    .line 198
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->height:I

    .line 199
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    invoke-static {v0, v1}, Ljp/wasabeef/blurry/Blur;->of(Landroid/view/View;Ljp/wasabeef/blurry/BlurFactor;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 196
    :cond_21
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Use getAsync() instead of async()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAsync(Ljp/wasabeef/blurry/BlurTask$Callback;)V
    .registers 5

    .line 203
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->width:I

    .line 204
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->height:I

    .line 205
    new-instance v0, Ljp/wasabeef/blurry/BlurTask;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    iget-object v2, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    invoke-direct {v0, v1, v2, p1}, Ljp/wasabeef/blurry/BlurTask;-><init>(Landroid/view/View;Ljp/wasabeef/blurry/BlurFactor;Ljp/wasabeef/blurry/BlurTask$Callback;)V

    invoke-virtual {v0}, Ljp/wasabeef/blurry/BlurTask;->execute()V

    return-void
.end method

.method public into(Landroid/widget/ImageView;)V
    .registers 6

    .line 177
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->width:I

    .line 178
    iget-object v0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iput v1, v0, Ljp/wasabeef/blurry/BlurFactor;->height:I

    .line 180
    iget-boolean v0, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->async:Z

    if-eqz v0, :cond_2a

    .line 181
    new-instance v0, Ljp/wasabeef/blurry/BlurTask;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    iget-object v2, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    new-instance v3, Ljp/wasabeef/blurry/Blurry$ImageComposer$1;

    invoke-direct {v3, p0, p1}, Ljp/wasabeef/blurry/Blurry$ImageComposer$1;-><init>(Ljp/wasabeef/blurry/Blurry$ImageComposer;Landroid/widget/ImageView;)V

    invoke-direct {v0, v1, v2, v3}, Ljp/wasabeef/blurry/BlurTask;-><init>(Landroid/view/View;Ljp/wasabeef/blurry/BlurFactor;Ljp/wasabeef/blurry/BlurTask$Callback;)V

    .line 188
    invoke-virtual {v0}, Ljp/wasabeef/blurry/BlurTask;->execute()V

    goto :goto_40

    .line 190
    :cond_2a
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->capture:Landroid/view/View;

    iget-object v3, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer;->factor:Ljp/wasabeef/blurry/BlurFactor;

    invoke-static {v2, v3}, Ljp/wasabeef/blurry/Blur;->of(Landroid/view/View;Ljp/wasabeef/blurry/BlurFactor;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 191
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_40
    return-void
.end method

###### Class jp.wasabeef.blurry.Blurry.ImageComposer.AnonymousClass1 (jp.wasabeef.blurry.Blurry$ImageComposer$1)
.class Ljp/wasabeef/blurry/Blurry$ImageComposer$1;
.super Ljava/lang/Object;
.source "Blurry.java"

# interfaces
.implements Ljp/wasabeef/blurry/BlurTask$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/wasabeef/blurry/Blurry$ImageComposer;->into(Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/wasabeef/blurry/Blurry$ImageComposer;

.field final synthetic val$target:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Ljp/wasabeef/blurry/Blurry$ImageComposer;Landroid/widget/ImageView;)V
    .registers 3

    .line 181
    iput-object p1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer$1;->this$0:Ljp/wasabeef/blurry/Blurry$ImageComposer;

    iput-object p2, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer$1;->val$target:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Landroid/graphics/Bitmap;)V
    .registers 4

    .line 184
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer$1;->this$0:Ljp/wasabeef/blurry/Blurry$ImageComposer;

    invoke-static {v1}, Ljp/wasabeef/blurry/Blurry$ImageComposer;->access$500(Ljp/wasabeef/blurry/Blurry$ImageComposer;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 185
    iget-object p1, p0, Ljp/wasabeef/blurry/Blurry$ImageComposer$1;->val$target:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
