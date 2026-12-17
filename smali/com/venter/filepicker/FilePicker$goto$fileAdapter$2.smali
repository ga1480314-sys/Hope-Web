###### Class com.venter.filepicker.FilePicker$goto$fileAdapter$2 (com.venter.filepicker.FilePicker$goto$fileAdapter$2)
.class public final Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2;
.super Ljava/lang/Object;
.source "FilePicker.kt"

# interfaces
.implements Lcom/venter/filepicker/OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/filepicker/FilePicker;->goto(Ljava/io/File;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J#\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a2\u0006\u0002\u0010\t\u00a8\u0006\n"
    }
    d2 = {
        "com/venter/filepicker/FilePicker$goto$fileAdapter$2",
        "Lcom/venter/filepicker/OnItemLongClickListener;",
        "onLongClick",
        "",
        "fileModelsArray",
        "",
        "Lcom/venter/filepicker/FileModel;",
        "position",
        "",
        "([Lcom/venter/filepicker/FileModel;I)Z",
        "VenterFilePicker_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public static synthetic $r8$lambda$UNU1xlYkC803c7KIOw1JLSK0a-0(Lcom/venter/filepicker/FilePicker;[Lcom/venter/filepicker/FileModel;ILandroid/content/DialogInterface;I)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2;->onLongClick$lambda$0(Lcom/venter/filepicker/FilePicker;[Lcom/venter/filepicker/FileModel;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2;->this$0:Lcom/venter/filepicker/FilePicker;

    .line 327
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onLongClick$lambda$0(Lcom/venter/filepicker/FilePicker;[Lcom/venter/filepicker/FileModel;ILandroid/content/DialogInterface;I)V
    .registers 5

    const-string/jumbo p3, "this$0"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$fileModelsArray"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 335
    invoke-static {p0}, Lcom/venter/filepicker/FilePicker;->access$getBookmarkManager$p(Lcom/venter/filepicker/FilePicker;)Lcom/venter/filepicker/FilePicker$BookmarkManager;

    move-result-object p0

    new-instance p3, Ljava/io/File;

    aget-object p1, p1, p2

    invoke-virtual {p1}, Lcom/venter/filepicker/FileModel;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/venter/filepicker/FilePicker$BookmarkManager;->add(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public onLongClick([Lcom/venter/filepicker/FileModel;I)Z
    .registers 6

    const-string v0, "fileModelsArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 329
    aget-object v0, p1, p2

    invoke-virtual {v0}, Lcom/venter/filepicker/FileModel;->getType()Lcom/venter/filepicker/FileType;

    move-result-object v0

    sget-object v1, Lcom/venter/filepicker/FileType;->FOLDER:Lcom/venter/filepicker/FileType;

    if-eq v0, v1, :cond_11

    const/4 p1, 0x0

    return p1

    .line 330
    :cond_11
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2;->this$0:Lcom/venter/filepicker/FilePicker;

    invoke-virtual {v1}, Lcom/venter/filepicker/FilePicker;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 331
    sget v1, Lcom/venter/filepicker/R$string;->add_bookmark_alert:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 332
    aget-object v1, p1, p2

    invoke-virtual {v1}, Lcom/venter/filepicker/FileModel;->getPath()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 333
    iget-object v1, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2;->this$0:Lcom/venter/filepicker/FilePicker;

    new-instance v2, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1, p2}, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0;-><init>(Lcom/venter/filepicker/FilePicker;[Lcom/venter/filepicker/FileModel;I)V

    const p1, 0x104000a

    invoke-virtual {v0, p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    const/high16 p1, 0x1040000

    const/4 p2, 0x0

    .line 337
    invoke-virtual {v0, p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 338
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 339
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 340
    iget-object p2, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2;->this$0:Lcom/venter/filepicker/FilePicker;

    invoke-virtual {p2}, Lcom/venter/filepicker/FilePicker;->isNightTheme()Z

    move-result p2

    if-eqz p2, :cond_55

    sget p2, Lcom/venter/filepicker/R$drawable;->dialog_night:I

    goto :goto_57

    :cond_55
    sget p2, Lcom/venter/filepicker/R$drawable;->dialog:I

    .line 339
    :goto_57
    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/4 p1, 0x1

    return p1
.end method

###### Class com.venter.filepicker.FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0 (com.venter.filepicker.FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;

.field public final synthetic f$1:[Lcom/venter/filepicker/FileModel;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;[Lcom/venter/filepicker/FileModel;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/FilePicker;

    iput-object p2, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0;->f$1:[Lcom/venter/filepicker/FileModel;

    iput p3, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/FilePicker;

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0;->f$1:[Lcom/venter/filepicker/FileModel;

    iget v2, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2$$ExternalSyntheticLambda0;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2;->$r8$lambda$UNU1xlYkC803c7KIOw1JLSK0a-0(Lcom/venter/filepicker/FilePicker;[Lcom/venter/filepicker/FileModel;ILandroid/content/DialogInterface;I)V

    return-void
.end method
