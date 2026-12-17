###### Class cn.leancloud.cache.AndroidSystemSetting (cn.leancloud.cache.AndroidSystemSetting)
.class public Lcn/leancloud/cache/AndroidSystemSetting;
.super Ljava/lang/Object;
.source "AndroidSystemSetting.java"

# interfaces
.implements Lcn/leancloud/cache/SystemSetting;


# static fields
.field private static LOGGER:Lcn/leancloud/LCLogger;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    const-class v0, Lcn/leancloud/cache/AndroidSystemSetting;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getAll(Ljava/lang/String;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    const/4 v1, 0x0

    .line 73
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 74
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 6

    .line 25
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 26
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return p3

    :cond_c
    const/4 v1, 0x0

    .line 29
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 30
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getFloat(Ljava/lang/String;Ljava/lang/String;F)F
    .registers 6

    .line 43
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 44
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return p3

    :cond_c
    const/4 v1, 0x0

    .line 47
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 48
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    return p1
.end method

.method public getInteger(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 6

    .line 34
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 35
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return p3

    :cond_c
    const/4 v1, 0x0

    .line 38
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 39
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getLong(Ljava/lang/String;Ljava/lang/String;J)J
    .registers 7

    .line 52
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 53
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-wide p3

    :cond_c
    const/4 v1, 0x0

    .line 56
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 57
    invoke-interface {p1, p2, p3, p4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 61
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 62
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-object p3

    :cond_c
    const/4 v1, 0x0

    .line 65
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 66
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public removeKey(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 129
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 130
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v1, 0x0

    .line 133
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 134
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 135
    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 136
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public removeKeyZone(Ljava/lang/String;)V
    .registers 4

    .line 140
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 141
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string v0, "application context is null"

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v1, 0x0

    .line 144
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 145
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 146
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 147
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public saveBoolean(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    .line 78
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 79
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v1, 0x0

    .line 82
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 83
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 84
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 85
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public saveFloat(Ljava/lang/String;Ljava/lang/String;F)V
    .registers 6

    .line 98
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 99
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v1, 0x0

    .line 102
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 103
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 104
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 105
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public saveInteger(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 88
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 89
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v1, 0x0

    .line 92
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 93
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 94
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 95
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public saveLong(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 7

    .line 108
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 109
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v1, 0x0

    .line 112
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 113
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 114
    invoke-interface {p1, p2, p3, p4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 115
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public saveString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 118
    iget-object v0, p0, Lcn/leancloud/cache/AndroidSystemSetting;->context:Landroid/content/Context;

    if-nez v0, :cond_c

    .line 119
    sget-object p1, Lcn/leancloud/cache/AndroidSystemSetting;->LOGGER:Lcn/leancloud/LCLogger;

    const-string p2, "application context is null"

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v1, 0x0

    .line 122
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 123
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 124
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 125
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
