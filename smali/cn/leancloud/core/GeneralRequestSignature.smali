###### Class cn.leancloud.core.GeneralRequestSignature (cn.leancloud.core.GeneralRequestSignature)
.class public Lcn/leancloud/core/GeneralRequestSignature;
.super Ljava/lang/Object;
.source "GeneralRequestSignature.java"

# interfaces
.implements Lcn/leancloud/core/RequestSignature;


# static fields
.field private static masterKey:Ljava/lang/String; = null

.field private static useMasterKey:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static isUseMasterKey()Z
    .registers 1

    .line 43
    sget-boolean v0, Lcn/leancloud/core/GeneralRequestSignature;->useMasterKey:Z

    return v0
.end method

.method public static requestSign(JZ)Ljava/lang/String;
    .registers 4

    .line 27
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getApplicationKey()Ljava/lang/String;

    move-result-object v0

    if-eqz p2, :cond_8

    .line 28
    sget-object v0, Lcn/leancloud/core/GeneralRequestSignature;->masterKey:Ljava/lang/String;

    :cond_8
    if-eqz p2, :cond_d

    const-string p2, "master"

    goto :goto_e

    :cond_d
    const/4 p2, 0x0

    .line 29
    :goto_e
    invoke-static {v0, p0, p1, p2}, Lcn/leancloud/core/GeneralRequestSignature;->requestSign(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static requestSign(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 18
    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/leancloud/codec/MDFive;->computeMD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x2c

    .line 19
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_33

    .line 21
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    :cond_33
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setMasterKey(Ljava/lang/String;)V
    .registers 2

    .line 33
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 34
    sput-object p0, Lcn/leancloud/core/GeneralRequestSignature;->masterKey:Ljava/lang/String;

    const/4 p0, 0x1

    .line 35
    sput-boolean p0, Lcn/leancloud/core/GeneralRequestSignature;->useMasterKey:Z

    goto :goto_12

    :cond_c
    const/4 p0, 0x0

    .line 37
    sput-boolean p0, Lcn/leancloud/core/GeneralRequestSignature;->useMasterKey:Z

    const/4 p0, 0x0

    .line 38
    sput-object p0, Lcn/leancloud/core/GeneralRequestSignature;->masterKey:Ljava/lang/String;

    :goto_12
    return-void
.end method


# virtual methods
.method public generateSign()Ljava/lang/String;
    .registers 4

    .line 12
    invoke-static {}, Lcn/leancloud/utils/LCUtils;->getCurrentTimestamp()J

    move-result-wide v0

    invoke-static {}, Lcn/leancloud/core/GeneralRequestSignature;->isUseMasterKey()Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcn/leancloud/core/GeneralRequestSignature;->requestSign(JZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
