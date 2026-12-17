###### Class cn.leancloud.LCBlockRelation (cn.leancloud.LCBlockRelation)
.class public Lcn/leancloud/LCBlockRelation;
.super Lcn/leancloud/LCObject;
.source "LCBlockRelation.java"


# annotations
.annotation runtime Lcn/leancloud/annotation/LCClassName;
    value = "_Blocklist"
.end annotation


# static fields
.field public static final ATTR_BLOCK_USER:Ljava/lang/String; = "blockedUser"

.field public static final CLASS_NAME:Ljava/lang/String; = "_Blocklist"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "_Blocklist"

    .line 12
    invoke-direct {p0, v0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 16
    invoke-direct {p0, p1}, Lcn/leancloud/LCObject;-><init>(Lcn/leancloud/LCObject;)V

    const-string p1, "_Blocklist"

    .line 17
    invoke-virtual {p0, p1}, Lcn/leancloud/LCBlockRelation;->setClassName(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getUser()Lcn/leancloud/LCUser;
    .registers 2

    const-string v0, "blockedUser"

    .line 21
    invoke-virtual {p0, v0}, Lcn/leancloud/LCBlockRelation;->getLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCUser;

    return-object v0
.end method

.method public setUser(Lcn/leancloud/LCUser;)V
    .registers 3

    const-string v0, "blockedUser"

    .line 25
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCBlockRelation;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
