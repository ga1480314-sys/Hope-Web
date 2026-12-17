###### Class com.umeng.commonsdk.internal.utils.d (com.umeng.commonsdk.internal.utils.d)
.class public Lcom/umeng/commonsdk/internal/utils/d;
.super Ljava/lang/Object;
.source "CpuUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/commonsdk/internal/utils/d$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/umeng/commonsdk/internal/utils/d$a;
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 42
    :try_start_2
    new-instance v2, Lcom/umeng/commonsdk/internal/utils/d$a;

    invoke-direct {v2}, Lcom/umeng/commonsdk/internal/utils/d$a;-><init>()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7} :catch_132
    .catchall {:try_start_2 .. :try_end_7} :catchall_123

    .line 43
    :try_start_7
    new-instance v3, Ljava/io/FileReader;

    const-string v4, "/proc/cpuinfo"

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_e} :catch_121
    .catchall {:try_start_7 .. :try_end_e} :catchall_123

    .line 47
    :try_start_e
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_13} :catch_11e
    .catchall {:try_start_e .. :try_end_13} :catchall_11b

    .line 51
    :try_start_13
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_17} :catch_11f
    .catchall {:try_start_13 .. :try_end_17} :catchall_119

    const/4 v5, 0x1

    move v6, v1

    move v8, v6

    move v7, v5

    .line 55
    :goto_1b
    :try_start_1b
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_10f

    add-int/2addr v6, v5

    const/16 v9, 0x1e

    if-lt v6, v9, :cond_28

    goto/16 :goto_10f

    :cond_28
    const-string v9, ":\\s+"

    const/4 v10, 0x2

    .line 60
    invoke-virtual {v0, v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v7, :cond_3b

    if-eqz v0, :cond_3b

    .line 62
    array-length v9, v0

    if-le v9, v5, :cond_3b

    .line 63
    aget-object v7, v0, v5

    iput-object v7, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->a:Ljava/lang/String;

    move v7, v1

    :cond_3b
    if-eqz v0, :cond_4c

    .line 66
    array-length v9, v0

    if-le v9, v5, :cond_4c

    aget-object v9, v0, v1

    const-string v10, "processor"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_4c

    add-int/lit8 v8, v8, 0x1

    :cond_4c
    if-eqz v0, :cond_5f

    .line 69
    array-length v9, v0

    if-le v9, v5, :cond_5f

    aget-object v9, v0, v1

    const-string v10, "Features"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_5f

    .line 70
    aget-object v9, v0, v5

    iput-object v9, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->d:Ljava/lang/String;
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_5f} :catch_116
    .catchall {:try_start_1b .. :try_end_5f} :catchall_119

    :cond_5f
    const-string v9, "implementer"

    if-eqz v0, :cond_72

    .line 72
    :try_start_63
    array-length v10, v0

    if-le v10, v5, :cond_72

    aget-object v10, v0, v1

    invoke-virtual {v10, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_72

    .line 73
    aget-object v10, v0, v5

    iput-object v10, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->e:Ljava/lang/String;

    :cond_72
    if-eqz v0, :cond_85

    .line 76
    array-length v10, v0

    if-le v10, v5, :cond_85

    aget-object v10, v0, v1

    const-string v11, "architecture"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_85

    .line 77
    aget-object v10, v0, v5

    iput-object v10, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->f:Ljava/lang/String;

    :cond_85
    if-eqz v0, :cond_99

    .line 79
    array-length v10, v0

    if-le v10, v5, :cond_99

    aget-object v10, v0, v1

    const-string/jumbo v11, "variant"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_99

    .line 80
    aget-object v10, v0, v5

    iput-object v10, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->g:Ljava/lang/String;

    :cond_99
    if-eqz v0, :cond_ac

    .line 82
    array-length v10, v0

    if-le v10, v5, :cond_ac

    aget-object v10, v0, v1

    const-string v11, "part"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_ac

    .line 83
    aget-object v10, v0, v5

    iput-object v10, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->h:Ljava/lang/String;

    :cond_ac
    if-eqz v0, :cond_bf

    .line 85
    array-length v10, v0

    if-le v10, v5, :cond_bf

    aget-object v10, v0, v1

    const-string v11, "revision"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_bf

    .line 86
    aget-object v10, v0, v5

    iput-object v10, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->i:Ljava/lang/String;

    :cond_bf
    if-eqz v0, :cond_d2

    .line 88
    array-length v10, v0

    if-le v10, v5, :cond_d2

    aget-object v10, v0, v1

    const-string v11, "Hardware"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_d2

    .line 89
    aget-object v10, v0, v5

    iput-object v10, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->j:Ljava/lang/String;

    :cond_d2
    if-eqz v0, :cond_e5

    .line 91
    array-length v10, v0

    if-le v10, v5, :cond_e5

    aget-object v10, v0, v1

    const-string v11, "Revision"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_e5

    .line 92
    aget-object v10, v0, v5

    iput-object v10, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->k:Ljava/lang/String;

    :cond_e5
    if-eqz v0, :cond_f8

    .line 94
    array-length v10, v0

    if-le v10, v5, :cond_f8

    aget-object v10, v0, v1

    const-string v11, "Serial"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_f8

    .line 95
    aget-object v10, v0, v5

    iput-object v10, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->l:Ljava/lang/String;

    :cond_f8
    if-eqz v0, :cond_109

    .line 97
    array-length v10, v0

    if-le v10, v5, :cond_109

    aget-object v10, v0, v1

    invoke-virtual {v10, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_109

    .line 98
    aget-object v0, v0, v5

    iput-object v0, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->e:Ljava/lang/String;

    .line 100
    :cond_109
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_10d
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_10d} :catch_116
    .catchall {:try_start_63 .. :try_end_10d} :catchall_119

    goto/16 :goto_1b

    .line 106
    :cond_10f
    :goto_10f
    :try_start_10f
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V
    :try_end_112
    .catch Ljava/io/IOException; {:try_start_10f .. :try_end_112} :catch_112

    .line 113
    :catch_112
    :try_start_112
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_115
    .catch Ljava/io/IOException; {:try_start_112 .. :try_end_115} :catch_13f

    goto :goto_13f

    :catch_116
    move-object v0, v3

    move v1, v8

    goto :goto_134

    :catchall_119
    move-exception v0

    goto :goto_127

    :catchall_11b
    move-exception v1

    move-object v4, v0

    goto :goto_126

    :catch_11e
    move-object v4, v0

    :catch_11f
    move-object v0, v3

    goto :goto_134

    :catch_121
    move-object v4, v0

    goto :goto_134

    :catchall_123
    move-exception v1

    move-object v3, v0

    move-object v4, v3

    :goto_126
    move-object v0, v1

    :goto_127
    if-eqz v3, :cond_12c

    .line 106
    :try_start_129
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V
    :try_end_12c
    .catch Ljava/io/IOException; {:try_start_129 .. :try_end_12c} :catch_12c

    :catch_12c
    :cond_12c
    if-eqz v4, :cond_131

    .line 113
    :try_start_12e
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_131
    .catch Ljava/io/IOException; {:try_start_12e .. :try_end_131} :catch_131

    .line 119
    :catch_131
    :cond_131
    throw v0

    :catch_132
    move-object v2, v0

    move-object v4, v2

    :goto_134
    if-eqz v0, :cond_139

    .line 106
    :try_start_136
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V
    :try_end_139
    .catch Ljava/io/IOException; {:try_start_136 .. :try_end_139} :catch_139

    :catch_139
    :cond_139
    if-eqz v4, :cond_13e

    .line 113
    :try_start_13b
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_13e
    .catch Ljava/io/IOException; {:try_start_13b .. :try_end_13e} :catch_13e

    :catch_13e
    :cond_13e
    move v8, v1

    .line 120
    :catch_13f
    :goto_13f
    iput v8, v2, Lcom/umeng/commonsdk/internal/utils/d$a;->c:I

    return-object v2
.end method

.method public static b()Ljava/lang/String;
    .registers 5

    const-string v0, ""

    :try_start_2
    const-string v1, "/system/bin/cat"

    const-string v2, "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq"

    .line 131
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 133
    new-instance v2, Ljava/lang/ProcessBuilder;

    invoke-direct {v2, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 134
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 135
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/16 v2, 0x18

    new-array v2, v2, [B

    .line 137
    :goto_1b
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_39

    .line 138
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v2}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1b

    .line 140
    :cond_39
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_3c} :catch_3c

    .line 144
    :catch_3c
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static c()Ljava/lang/String;
    .registers 5

    const-string v0, ""

    :try_start_2
    const-string v1, "/system/bin/cat"

    const-string v2, "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_min_freq"

    .line 152
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 154
    new-instance v2, Ljava/lang/ProcessBuilder;

    invoke-direct {v2, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 155
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 156
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/16 v2, 0x18

    new-array v2, v2, [B

    .line 158
    :goto_1b
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_39

    .line 159
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v2}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1b

    .line 161
    :cond_39
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_3c} :catch_3c

    .line 165
    :catch_3c
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static d()Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    .line 173
    :try_start_1
    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    .line 175
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_d} :catch_26
    .catchall {:try_start_1 .. :try_end_d} :catchall_1d

    .line 176
    :try_start_d
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 177
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_15} :catch_1b
    .catchall {:try_start_d .. :try_end_15} :catchall_19

    .line 183
    :try_start_15
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_2d

    goto :goto_2d

    :catchall_19
    move-exception v0

    goto :goto_20

    :catch_1b
    move-object v0, v2

    goto :goto_26

    :catchall_1d
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    :goto_20
    if-eqz v2, :cond_25

    :try_start_22
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_25

    .line 188
    :catchall_25
    :cond_25
    throw v0

    :catch_26
    :goto_26
    if-eqz v0, :cond_2b

    .line 183
    :try_start_28
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2b

    :catchall_2b
    :cond_2b
    const-string v0, ""

    :catchall_2d
    :goto_2d
    return-object v0
.end method

###### Class com.umeng.commonsdk.internal.utils.d.a (com.umeng.commonsdk.internal.utils.d$a)
.class public Lcom/umeng/commonsdk/internal/utils/d$a;
.super Ljava/lang/Object;
.source "CpuUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/commonsdk/internal/utils/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:I

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
