###### Class com.umeng.analytics.pro.at (com.umeng.analytics.pro.at)
.class public Lcom/umeng/analytics/pro/at;
.super Ljava/lang/Object;
.source "PathCenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/analytics/pro/at$a;
    }
.end annotation


# static fields
.field public static final A:Ljava/lang/String; = "rtd"

.field public static final B:Ljava/lang/String; = "lepd"

.field public static final C:Ljava/lang/String; = "ccfg"

.field private static D:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static E:Ljava/lang/String; = null

.field public static final a:Ljava/lang/String; = "env"

.field public static final b:Ljava/lang/String; = "exp"

.field public static final c:Ljava/lang/String; = "imp"

.field public static final d:Ljava/lang/String; = "ua"

.field public static final e:Ljava/lang/String; = "zc"

.field public static final f:Ljava/lang/String; = "id"

.field public static final g:Ljava/lang/String; = "zf"

.field public static final h:Ljava/lang/String; = "exid"

.field public static final i:Ljava/lang/String; = "ucc"

.field public static final j:Ljava/lang/String; = "ugc"

.field public static final k:Ljava/lang/String; = "usi"

.field public static final l:Ljava/lang/String; = "uso"

.field public static final m:Ljava/lang/String; = "user"

.field public static final n:Ljava/lang/String; = "uspi"

.field public static final o:Ljava/lang/String; = "dtfn"

.field public static final p:Ljava/lang/String; = "pr"

.field public static final q:Ljava/lang/String; = "upg"

.field public static final r:Ljava/lang/String; = "pri"

.field public static final s:Ljava/lang/String; = "probe"

.field public static final t:Ljava/lang/String; = "bl"

.field public static final u:Ljava/lang/String; = "wl"

.field public static final v:Ljava/lang/String; = "subp"

.field public static final w:Ljava/lang/String; = "subua"

.field public static final x:Ljava/lang/String; = "sta"

.field public static final y:Ljava/lang/String; = "emi"

.field public static final z:Ljava/lang/String; = "sli"


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v1, ""

    .line 11
    sput-object v1, Lcom/umeng/analytics/pro/at;->E:Ljava/lang/String;

    const-string v2, "env"

    const-string v3, "envelope"

    .line 55
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "exp"

    const-string v3, ".umeng"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "imp"

    const-string v3, ".imprint"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "ua"

    const-string/jumbo v3, "ua.db"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "zc"

    const-string/jumbo v3, "umeng_zero_cache.db"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "id"

    const-string/jumbo v3, "umeng_it.cache"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "zf"

    const-string/jumbo v3, "umeng_zcfg_flag"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "exid"

    const-string v3, "exid.dat"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "ucc"

    const-string/jumbo v3, "umeng_common_config"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "ugc"

    const-string/jumbo v3, "umeng_general_config"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "usi"

    const-string/jumbo v3, "um_session_id"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "uso"

    const-string/jumbo v3, "umeng_sp_oaid"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "user"

    const-string v3, "mobclick_agent_user_"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "uspi"

    const-string/jumbo v3, "umeng_subprocess_info"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "dtfn"

    const-string v3, "delayed_transmission_flag_new"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "pr"

    const-string/jumbo v3, "umeng_policy_result_flag"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "upg"

    const-string/jumbo v3, "um_policy_grant"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "pri"

    const-string/jumbo v3, "um_pri"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "probe"

    const-string v3, "UM_PROBE_DATA"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "bl"

    const-string v3, "ekv_bl"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "wl"

    const-string v3, "ekv_wl"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "subp"

    const-string/jumbo v3, "subprocess/"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "subua"

    const-string/jumbo v3, "ua_"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string/jumbo v2, "sta"

    const-string/jumbo v3, "stateless"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "emi"

    const-string v3, ".emitter"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "sli"

    const-string/jumbo v3, "um_slmode_sp"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "rtd"

    const-string/jumbo v3, "um_rtd_conf"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v2, "lepd"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    const-string v1, "ccfg"

    const-string v2, ".dmpvedpogjhejs.cfg"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/umeng/analytics/pro/at$1;)V
    .registers 2

    .line 8
    invoke-direct {p0}, Lcom/umeng/analytics/pro/at;-><init>()V

    return-void
.end method

.method public static b()Lcom/umeng/analytics/pro/at;
    .registers 1

    .line 143
    invoke-static {}, Lcom/umeng/analytics/pro/at$a;->a()Lcom/umeng/analytics/pro/at;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()V
    .registers 2

    const-string v0, ""

    .line 116
    sput-object v0, Lcom/umeng/analytics/pro/at;->E:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 6

    .line 102
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 105
    :cond_7
    sget-object v0, Lcom/umeng/analytics/pro/at;->E:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    return-void

    .line 108
    :cond_10
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "_"

    const/4 v2, 0x3

    if-le v0, v2, :cond_32

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/umeng/analytics/pro/at;->E:Ljava/lang/String;

    goto :goto_45

    .line 111
    :cond_32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/umeng/analytics/pro/at;->E:Ljava/lang/String;

    :goto_45
    return-void
.end method

.method public b(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 121
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string p1, ""

    return-object p1

    .line 125
    :cond_b
    sget-object v0, Lcom/umeng/analytics/pro/at;->D:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "exp"

    .line 126
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_40

    const-string v1, "imp"

    .line 127
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_40

    const-string v1, "emi"

    .line 128
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2c

    goto :goto_40

    .line 131
    :cond_2c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/umeng/analytics/pro/at;->E:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_5a

    .line 129
    :cond_40
    :goto_40
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/umeng/analytics/pro/at;->E:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_5a
    return-object p1
.end method

###### Class com.umeng.analytics.pro.at.AnonymousClass1 (com.umeng.analytics.pro.at$1)
.class synthetic Lcom/umeng/analytics/pro/at$1;
.super Ljava/lang/Object;
.source "PathCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/at;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class com.umeng.analytics.pro.at.a (com.umeng.analytics.pro.at$a)
.class Lcom/umeng/analytics/pro/at$a;
.super Ljava/lang/Object;
.source "PathCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/at;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/umeng/analytics/pro/at;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 139
    new-instance v0, Lcom/umeng/analytics/pro/at;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/at;-><init>(Lcom/umeng/analytics/pro/at$1;)V

    sput-object v0, Lcom/umeng/analytics/pro/at$a;->a:Lcom/umeng/analytics/pro/at;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/umeng/analytics/pro/at;
    .registers 1

    .line 138
    sget-object v0, Lcom/umeng/analytics/pro/at$a;->a:Lcom/umeng/analytics/pro/at;

    return-object v0
.end method
