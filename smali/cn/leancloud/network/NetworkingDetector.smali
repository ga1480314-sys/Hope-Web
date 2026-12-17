###### Class cn.leancloud.network.NetworkingDetector (cn.leancloud.network.NetworkingDetector)
.class public interface abstract Lcn/leancloud/network/NetworkingDetector;
.super Ljava/lang/Object;
.source "NetworkingDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/network/NetworkingDetector$NetworkType;
    }
.end annotation


# virtual methods
.method public abstract getNetworkType()Lcn/leancloud/network/NetworkingDetector$NetworkType;
.end method

.method public abstract isConnected()Z
.end method

###### Class cn.leancloud.network.NetworkingDetector.NetworkType (cn.leancloud.network.NetworkingDetector$NetworkType)
.class public final enum Lcn/leancloud/network/NetworkingDetector$NetworkType;
.super Ljava/lang/Enum;
.source "NetworkingDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/network/NetworkingDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NetworkType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/network/NetworkingDetector$NetworkType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/network/NetworkingDetector$NetworkType;

.field public static final enum Mobile:Lcn/leancloud/network/NetworkingDetector$NetworkType;

.field public static final enum None:Lcn/leancloud/network/NetworkingDetector$NetworkType;

.field public static final enum WIFI:Lcn/leancloud/network/NetworkingDetector$NetworkType;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 5
    new-instance v0, Lcn/leancloud/network/NetworkingDetector$NetworkType;

    const-string v1, "WIFI"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/network/NetworkingDetector$NetworkType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/network/NetworkingDetector$NetworkType;->WIFI:Lcn/leancloud/network/NetworkingDetector$NetworkType;

    new-instance v1, Lcn/leancloud/network/NetworkingDetector$NetworkType;

    const-string v3, "Mobile"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/network/NetworkingDetector$NetworkType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/network/NetworkingDetector$NetworkType;->Mobile:Lcn/leancloud/network/NetworkingDetector$NetworkType;

    new-instance v3, Lcn/leancloud/network/NetworkingDetector$NetworkType;

    const-string v5, "None"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcn/leancloud/network/NetworkingDetector$NetworkType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/leancloud/network/NetworkingDetector$NetworkType;->None:Lcn/leancloud/network/NetworkingDetector$NetworkType;

    const/4 v5, 0x3

    new-array v5, v5, [Lcn/leancloud/network/NetworkingDetector$NetworkType;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 4
    sput-object v5, Lcn/leancloud/network/NetworkingDetector$NetworkType;->$VALUES:[Lcn/leancloud/network/NetworkingDetector$NetworkType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/network/NetworkingDetector$NetworkType;
    .registers 2

    .line 4
    const-class v0, Lcn/leancloud/network/NetworkingDetector$NetworkType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/network/NetworkingDetector$NetworkType;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/network/NetworkingDetector$NetworkType;
    .registers 1

    .line 4
    sget-object v0, Lcn/leancloud/network/NetworkingDetector$NetworkType;->$VALUES:[Lcn/leancloud/network/NetworkingDetector$NetworkType;

    invoke-virtual {v0}, [Lcn/leancloud/network/NetworkingDetector$NetworkType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/network/NetworkingDetector$NetworkType;

    return-object v0
.end method
