###### Class cn.leancloud.types.LCNull (cn.leancloud.types.LCNull)
.class public final Lcn/leancloud/types/LCNull;
.super Ljava/lang/Object;
.source "LCNull.java"


# static fields
.field private static final INSTANCE:Lcn/leancloud/types/LCNull;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 4
    new-instance v0, Lcn/leancloud/types/LCNull;

    invoke-direct {v0}, Lcn/leancloud/types/LCNull;-><init>()V

    sput-object v0, Lcn/leancloud/types/LCNull;->INSTANCE:Lcn/leancloud/types/LCNull;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getINSTANCE()Lcn/leancloud/types/LCNull;
    .registers 1

    .line 7
    sget-object v0, Lcn/leancloud/types/LCNull;->INSTANCE:Lcn/leancloud/types/LCNull;

    return-object v0
.end method
