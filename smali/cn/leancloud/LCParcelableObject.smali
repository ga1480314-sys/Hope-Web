###### Class cn.leancloud.LCParcelableObject (cn.leancloud.LCParcelableObject)
.class public Lcn/leancloud/LCParcelableObject;
.super Ljava/lang/Object;
.source "LCParcelableObject.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCParcelableObject$LCObjectCreator;
    }
.end annotation


# static fields
.field public static final transient CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcn/leancloud/LCParcelableObject;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOGGER:Lcn/leancloud/LCLogger;


# instance fields
.field private instance:Lcn/leancloud/LCObject;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 10
    const-class v0, Lcn/leancloud/LCParcelableObject;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/LCParcelableObject;->LOGGER:Lcn/leancloud/LCLogger;

    .line 41
    sget-object v0, Lcn/leancloud/LCParcelableObject$LCObjectCreator;->instance:Lcn/leancloud/LCParcelableObject$LCObjectCreator;

    sput-object v0, Lcn/leancloud/LCParcelableObject;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lcn/leancloud/LCParcelableObject;->instance:Lcn/leancloud/LCObject;

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcn/leancloud/LCParcelableObject;->instance:Lcn/leancloud/LCObject;

    return-void
.end method

.method static synthetic access$000()Lcn/leancloud/LCLogger;
    .registers 1

    .line 9
    sget-object v0, Lcn/leancloud/LCParcelableObject;->LOGGER:Lcn/leancloud/LCLogger;

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public object()Lcn/leancloud/LCObject;
    .registers 2

    .line 25
    iget-object v0, p0, Lcn/leancloud/LCParcelableObject;->instance:Lcn/leancloud/LCObject;

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 35
    iget-object p2, p0, Lcn/leancloud/LCParcelableObject;->instance:Lcn/leancloud/LCObject;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcn/leancloud/ArchivedRequests;->getArchiveContent(Lcn/leancloud/LCObject;Z)Ljava/lang/String;

    move-result-object p2

    .line 36
    iget-object v0, p0, Lcn/leancloud/LCParcelableObject;->instance:Lcn/leancloud/LCObject;

    invoke-virtual {v0}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 37
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 38
    sget-object p1, Lcn/leancloud/LCParcelableObject;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "writeToParcel with archivedContent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class cn.leancloud.LCParcelableObject.LCObjectCreator (cn.leancloud.LCParcelableObject$LCObjectCreator)
.class public Lcn/leancloud/LCParcelableObject$LCObjectCreator;
.super Ljava/lang/Object;
.source "LCParcelableObject.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCParcelableObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LCObjectCreator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcn/leancloud/LCParcelableObject;",
        ">;"
    }
.end annotation


# static fields
.field public static instance:Lcn/leancloud/LCParcelableObject$LCObjectCreator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    new-instance v0, Lcn/leancloud/LCParcelableObject$LCObjectCreator;

    invoke-direct {v0}, Lcn/leancloud/LCParcelableObject$LCObjectCreator;-><init>()V

    sput-object v0, Lcn/leancloud/LCParcelableObject$LCObjectCreator;->instance:Lcn/leancloud/LCParcelableObject$LCObjectCreator;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcn/leancloud/LCParcelableObject;
    .registers 6

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-static {}, Lcn/leancloud/LCParcelableObject;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createFromParcel with archivedContent: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", className: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 55
    invoke-static {p1}, Lcn/leancloud/ArchivedRequests;->parseAVObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p1

    .line 56
    new-instance v1, Lcn/leancloud/LCParcelableObject;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p1

    invoke-direct {v1, p1}, Lcn/leancloud/LCParcelableObject;-><init>(Lcn/leancloud/LCObject;)V

    return-object v1
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 43
    invoke-virtual {p0, p1}, Lcn/leancloud/LCParcelableObject$LCObjectCreator;->createFromParcel(Landroid/os/Parcel;)Lcn/leancloud/LCParcelableObject;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcn/leancloud/LCParcelableObject;
    .registers 2

    .line 61
    new-array p1, p1, [Lcn/leancloud/LCParcelableObject;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 43
    invoke-virtual {p0, p1}, Lcn/leancloud/LCParcelableObject$LCObjectCreator;->newArray(I)[Lcn/leancloud/LCParcelableObject;

    move-result-object p1

    return-object p1
.end method
