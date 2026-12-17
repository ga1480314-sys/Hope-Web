###### Class cn.leancloud.sms.LCSMS (cn.leancloud.sms.LCSMS)
.class public Lcn/leancloud/sms/LCSMS;
.super Ljava/lang/Object;
.source "LCSMS.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/sms/LCSMS$TYPE;
    }
.end annotation


# static fields
.field static phoneNumPattern:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "^[1+]\\d+$"

    .line 12
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/leancloud/sms/LCSMS;->phoneNumPattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkMobilePhoneNumber(Ljava/lang/String;)Z
    .registers 2

    .line 30
    sget-object v0, Lcn/leancloud/sms/LCSMS;->phoneNumPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method public static requestSMSCodeInBackground(Ljava/lang/String;Lcn/leancloud/sms/LCSMSOption;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/sms/LCSMSOption;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 34
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_29

    invoke-static {p0}, Lcn/leancloud/sms/LCSMS;->checkMobilePhoneNumber(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_29

    :cond_d
    if-nez p1, :cond_1c

    .line 38
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "smsOption is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 40
    :cond_1c
    invoke-virtual {p1}, Lcn/leancloud/sms/LCSMSOption;->getOptionMap()Ljava/util/Map;

    move-result-object p1

    .line 41
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->requestSMSCode(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 35
    :cond_29
    :goto_29
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "mobile phone number is empty or invalid"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static verifySMSCodeInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 45
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_16

    .line 48
    :cond_d
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->verifySMSCode(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 46
    :cond_16
    :goto_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "code or mobilePhone is empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

###### Class cn.leancloud.sms.LCSMS.TYPE (cn.leancloud.sms.LCSMS$TYPE)
.class public final enum Lcn/leancloud/sms/LCSMS$TYPE;
.super Ljava/lang/Enum;
.source "LCSMS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/sms/LCSMS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/sms/LCSMS$TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/sms/LCSMS$TYPE;

.field public static final enum TEXT_SMS:Lcn/leancloud/sms/LCSMS$TYPE;

.field public static final enum VOICE_SMS:Lcn/leancloud/sms/LCSMS$TYPE;


# instance fields
.field private name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 15
    new-instance v0, Lcn/leancloud/sms/LCSMS$TYPE;

    const-string/jumbo v1, "voice"

    const-string v2, "VOICE_SMS"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcn/leancloud/sms/LCSMS$TYPE;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/leancloud/sms/LCSMS$TYPE;->VOICE_SMS:Lcn/leancloud/sms/LCSMS$TYPE;

    new-instance v1, Lcn/leancloud/sms/LCSMS$TYPE;

    const-string/jumbo v2, "sms"

    const-string v4, "TEXT_SMS"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcn/leancloud/sms/LCSMS$TYPE;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/leancloud/sms/LCSMS$TYPE;->TEXT_SMS:Lcn/leancloud/sms/LCSMS$TYPE;

    const/4 v2, 0x2

    new-array v2, v2, [Lcn/leancloud/sms/LCSMS$TYPE;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    .line 14
    sput-object v2, Lcn/leancloud/sms/LCSMS$TYPE;->$VALUES:[Lcn/leancloud/sms/LCSMS$TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 20
    iput-object p3, p0, Lcn/leancloud/sms/LCSMS$TYPE;->name:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/sms/LCSMS$TYPE;
    .registers 2

    .line 14
    const-class v0, Lcn/leancloud/sms/LCSMS$TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/sms/LCSMS$TYPE;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/sms/LCSMS$TYPE;
    .registers 1

    .line 14
    sget-object v0, Lcn/leancloud/sms/LCSMS$TYPE;->$VALUES:[Lcn/leancloud/sms/LCSMS$TYPE;

    invoke-virtual {v0}, [Lcn/leancloud/sms/LCSMS$TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/sms/LCSMS$TYPE;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    .line 25
    iget-object v0, p0, Lcn/leancloud/sms/LCSMS$TYPE;->name:Ljava/lang/String;

    return-object v0
.end method
