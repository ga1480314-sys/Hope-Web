###### Class com.venter.filepicker.FileType (com.venter.filepicker.FileType)
.class public final enum Lcom/venter/filepicker/FileType;
.super Ljava/lang/Enum;
.source "FileModel.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/venter/filepicker/FileType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0005\u0008\u0086\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/venter/filepicker/FileType;",
        "",
        "(Ljava/lang/String;I)V",
        "FILE",
        "IMAGE",
        "FOLDER",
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


# static fields
.field private static final synthetic $VALUES:[Lcom/venter/filepicker/FileType;

.field public static final enum FILE:Lcom/venter/filepicker/FileType;

.field public static final enum FOLDER:Lcom/venter/filepicker/FileType;

.field public static final enum IMAGE:Lcom/venter/filepicker/FileType;


# direct methods
.method private static final synthetic $values()[Lcom/venter/filepicker/FileType;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/venter/filepicker/FileType;

    const/4 v1, 0x0

    sget-object v2, Lcom/venter/filepicker/FileType;->FILE:Lcom/venter/filepicker/FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/venter/filepicker/FileType;->IMAGE:Lcom/venter/filepicker/FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/venter/filepicker/FileType;->FOLDER:Lcom/venter/filepicker/FileType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 7
    new-instance v0, Lcom/venter/filepicker/FileType;

    const-string v1, "FILE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/venter/filepicker/FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/filepicker/FileType;->FILE:Lcom/venter/filepicker/FileType;

    .line 8
    new-instance v0, Lcom/venter/filepicker/FileType;

    const-string v1, "IMAGE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/venter/filepicker/FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/filepicker/FileType;->IMAGE:Lcom/venter/filepicker/FileType;

    .line 9
    new-instance v0, Lcom/venter/filepicker/FileType;

    const-string v1, "FOLDER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/venter/filepicker/FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/filepicker/FileType;->FOLDER:Lcom/venter/filepicker/FileType;

    invoke-static {}, Lcom/venter/filepicker/FileType;->$values()[Lcom/venter/filepicker/FileType;

    move-result-object v0

    sput-object v0, Lcom/venter/filepicker/FileType;->$VALUES:[Lcom/venter/filepicker/FileType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/venter/filepicker/FileType;
    .registers 2

    const-class v0, Lcom/venter/filepicker/FileType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/venter/filepicker/FileType;

    return-object p0
.end method

.method public static values()[Lcom/venter/filepicker/FileType;
    .registers 1

    sget-object v0, Lcom/venter/filepicker/FileType;->$VALUES:[Lcom/venter/filepicker/FileType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/venter/filepicker/FileType;

    return-object v0
.end method
