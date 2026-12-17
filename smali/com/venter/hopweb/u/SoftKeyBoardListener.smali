###### Class com.venter.hopweb.u.SoftKeyBoardListener (com.venter.hopweb.u.SoftKeyBoardListener)
.class public Lcom/venter/hopweb/u/SoftKeyBoardListener;
.super Ljava/lang/Object;
.source "SoftKeyBoardListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;
    }
.end annotation


# instance fields
.field private onSoftKeyBoardChangeListener:Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;

.field private final rootView:Landroid/view/View;

.field rootViewVisibleHeight:I


# direct methods
.method public static synthetic $r8$lambda$3BkUFC3B3nTFG-PVLp64u2hMlGg(Lcom/venter/hopweb/u/SoftKeyBoardListener;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/u/SoftKeyBoardListener;->lambda$new$0()V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener;->rootView:Landroid/view/View;

    .line 15
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lcom/venter/hopweb/u/SoftKeyBoardListener$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/u/SoftKeyBoardListener$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/u/SoftKeyBoardListener;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 5

    .line 16
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 17
    iget-object v1, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener;->rootView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 19
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 20
    iget v1, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener;->rootViewVisibleHeight:I

    if-nez v1, :cond_15

    .line 21
    iput v0, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener;->rootViewVisibleHeight:I

    return-void

    :cond_15
    if-ne v1, v0, :cond_18

    return-void

    :cond_18
    sub-int v2, v1, v0

    const/16 v3, 0xc8

    if-le v2, v3, :cond_29

    .line 30
    iget-object v2, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener;->onSoftKeyBoardChangeListener:Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;

    if-eqz v2, :cond_26

    sub-int/2addr v1, v0

    .line 31
    invoke-interface {v2, v1}, Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;->keyBoardShow(I)V

    .line 33
    :cond_26
    iput v0, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener;->rootViewVisibleHeight:I

    return-void

    :cond_29
    sub-int v2, v0, v1

    if-le v2, v3, :cond_38

    .line 38
    iget-object v2, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener;->onSoftKeyBoardChangeListener:Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;

    if-eqz v2, :cond_36

    sub-int v1, v0, v1

    .line 39
    invoke-interface {v2, v1}, Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;->keyBoardHide(I)V

    .line 41
    :cond_36
    iput v0, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener;->rootViewVisibleHeight:I

    :cond_38
    return-void
.end method

.method public static setListener(Landroid/app/Activity;Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;)V
    .registers 3

    .line 58
    new-instance v0, Lcom/venter/hopweb/u/SoftKeyBoardListener;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/u/SoftKeyBoardListener;-><init>(Landroid/app/Activity;)V

    .line 59
    invoke-direct {v0, p1}, Lcom/venter/hopweb/u/SoftKeyBoardListener;->setOnSoftKeyBoardChangeListener(Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;)V

    return-void
.end method

.method private setOnSoftKeyBoardChangeListener(Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener;->onSoftKeyBoardChangeListener:Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;

    return-void
.end method

###### Class com.venter.hopweb.u.SoftKeyBoardListener.OnSoftKeyBoardChangeListener (com.venter.hopweb.u.SoftKeyBoardListener$OnSoftKeyBoardChangeListener)
.class public interface abstract Lcom/venter/hopweb/u/SoftKeyBoardListener$OnSoftKeyBoardChangeListener;
.super Ljava/lang/Object;
.source "SoftKeyBoardListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/u/SoftKeyBoardListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSoftKeyBoardChangeListener"
.end annotation


# virtual methods
.method public abstract keyBoardHide(I)V
.end method

.method public abstract keyBoardShow(I)V
.end method

###### Class com.venter.hopweb.u.SoftKeyBoardListener$$ExternalSyntheticLambda0 (com.venter.hopweb.u.SoftKeyBoardListener$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/u/SoftKeyBoardListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/u/SoftKeyBoardListener;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/u/SoftKeyBoardListener;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/SoftKeyBoardListener;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/u/SoftKeyBoardListener$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/SoftKeyBoardListener;

    invoke-static {v0}, Lcom/venter/hopweb/u/SoftKeyBoardListener;->$r8$lambda$3BkUFC3B3nTFG-PVLp64u2hMlGg(Lcom/venter/hopweb/u/SoftKeyBoardListener;)V

    return-void
.end method
