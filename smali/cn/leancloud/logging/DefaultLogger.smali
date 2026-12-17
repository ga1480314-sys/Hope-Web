###### Class cn.leancloud.logging.DefaultLogger (cn.leancloud.logging.DefaultLogger)
.class public Lcn/leancloud/logging/DefaultLogger;
.super Lcn/leancloud/logging/InternalLogger;
.source "DefaultLogger.java"


# instance fields
.field private tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 8
    invoke-direct {p0}, Lcn/leancloud/logging/InternalLogger;-><init>()V

    .line 9
    iput-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;)V
    .registers 4

    .line 12
    sget-object v0, Lcn/leancloud/logging/DefaultLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    invoke-virtual {p1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_2a

    goto :goto_29

    .line 27
    :pswitch_c
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 24
    :pswitch_12
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 21
    :pswitch_18
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 18
    :pswitch_1e
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 15
    :pswitch_24
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    return-void

    :pswitch_data_2a
    .packed-switch 0x1
        :pswitch_24
        :pswitch_24
        :pswitch_1e
        :pswitch_18
        :pswitch_12
        :pswitch_c
    .end packed-switch
.end method

.method protected internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    .line 35
    sget-object v0, Lcn/leancloud/logging/DefaultLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    invoke-virtual {p1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_2a

    goto :goto_29

    .line 50
    :pswitch_c
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_29

    .line 47
    :pswitch_12
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_29

    .line 44
    :pswitch_18
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_29

    .line 41
    :pswitch_1e
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_29

    .line 38
    :pswitch_24
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2, p3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_29
    return-void

    :pswitch_data_2a
    .packed-switch 0x1
        :pswitch_24
        :pswitch_24
        :pswitch_1e
        :pswitch_18
        :pswitch_12
        :pswitch_c
    .end packed-switch
.end method

.method protected internalWriteLog(Lcn/leancloud/LCLogger$Level;Ljava/lang/Throwable;)V
    .registers 4

    .line 58
    sget-object v0, Lcn/leancloud/logging/DefaultLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    invoke-virtual {p1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_c

    goto :goto_11

    .line 60
    :cond_c
    iget-object p1, p0, Lcn/leancloud/logging/DefaultLogger;->tag:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_11
    return-void
.end method

###### Class cn.leancloud.logging.DefaultLogger.AnonymousClass1 (cn.leancloud.logging.DefaultLogger$1)
.class synthetic Lcn/leancloud/logging/DefaultLogger$1;
.super Ljava/lang/Object;
.source "DefaultLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/logging/DefaultLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$cn$leancloud$LCLogger$Level:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 12
    invoke-static {}, Lcn/leancloud/LCLogger$Level;->values()[Lcn/leancloud/LCLogger$Level;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcn/leancloud/logging/DefaultLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    :try_start_9
    sget-object v1, Lcn/leancloud/LCLogger$Level;->ALL:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcn/leancloud/logging/DefaultLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->VERBOSE:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcn/leancloud/logging/DefaultLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->DEBUG:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcn/leancloud/logging/DefaultLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->INFO:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcn/leancloud/logging/DefaultLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->WARNING:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcn/leancloud/logging/DefaultLogger$1;->$SwitchMap$cn$leancloud$LCLogger$Level:[I

    sget-object v1, Lcn/leancloud/LCLogger$Level;->ERROR:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    return-void
.end method
