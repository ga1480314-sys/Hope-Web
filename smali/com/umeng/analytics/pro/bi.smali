###### Class com.umeng.analytics.pro.bi (com.umeng.analytics.pro.bi)
.class public Lcom/umeng/analytics/pro/bi;
.super Ljava/lang/Object;
.source "UMEnvelope.java"

# interfaces
.implements Lcom/umeng/analytics/pro/bq;
.implements Ljava/io/Serializable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/analytics/pro/bi$c;,
        Lcom/umeng/analytics/pro/bi$d;,
        Lcom/umeng/analytics/pro/bi$a;,
        Lcom/umeng/analytics/pro/bi$b;,
        Lcom/umeng/analytics/pro/bi$e;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/umeng/analytics/pro/bq<",
        "Lcom/umeng/analytics/pro/bi;",
        "Lcom/umeng/analytics/pro/bi$e;",
        ">;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# static fields
.field private static final A:I = 0x2

.field private static final B:I = 0x3

.field public static final k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/umeng/analytics/pro/bi$e;",
            "Lcom/umeng/analytics/pro/cc;",
            ">;"
        }
    .end annotation
.end field

.field private static final l:J = 0x5d55b037b877db0L

.field private static final m:Lcom/umeng/analytics/pro/cu;

.field private static final n:Lcom/umeng/analytics/pro/ck;

.field private static final o:Lcom/umeng/analytics/pro/ck;

.field private static final p:Lcom/umeng/analytics/pro/ck;

.field private static final q:Lcom/umeng/analytics/pro/ck;

.field private static final r:Lcom/umeng/analytics/pro/ck;

.field private static final s:Lcom/umeng/analytics/pro/ck;

.field private static final t:Lcom/umeng/analytics/pro/ck;

.field private static final u:Lcom/umeng/analytics/pro/ck;

.field private static final v:Lcom/umeng/analytics/pro/ck;

.field private static final w:Lcom/umeng/analytics/pro/ck;

.field private static final x:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/umeng/analytics/pro/cx;",
            ">;",
            "Lcom/umeng/analytics/pro/cy;",
            ">;"
        }
    .end annotation
.end field

.field private static final y:I = 0x0

.field private static final z:I = 0x1


# instance fields
.field private C:B

.field private D:[Lcom/umeng/analytics/pro/bi$e;

.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:I

.field public e:I

.field public f:I

.field public g:Ljava/nio/ByteBuffer;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:I


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 43
    new-instance v0, Lcom/umeng/analytics/pro/cu;

    const-string v1, "UMEnvelope"

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cu;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->m:Lcom/umeng/analytics/pro/cu;

    .line 46
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const-string/jumbo v1, "version"

    const/16 v2, 0xb

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->n:Lcom/umeng/analytics/pro/ck;

    .line 48
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const-string v4, "address"

    const/4 v5, 0x2

    invoke-direct {v0, v4, v2, v5}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->o:Lcom/umeng/analytics/pro/ck;

    .line 50
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const/4 v6, 0x3

    const-string v7, "signature"

    invoke-direct {v0, v7, v2, v6}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->p:Lcom/umeng/analytics/pro/ck;

    .line 52
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const/4 v6, 0x4

    const-string v8, "serial_num"

    const/16 v9, 0x8

    invoke-direct {v0, v8, v9, v6}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->q:Lcom/umeng/analytics/pro/ck;

    .line 54
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const/4 v6, 0x5

    const-string/jumbo v10, "ts_secs"

    invoke-direct {v0, v10, v9, v6}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->r:Lcom/umeng/analytics/pro/ck;

    .line 56
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const/4 v6, 0x6

    const-string v11, "length"

    invoke-direct {v0, v11, v9, v6}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->s:Lcom/umeng/analytics/pro/ck;

    .line 58
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const/4 v6, 0x7

    const-string v12, "entity"

    invoke-direct {v0, v12, v2, v6}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->t:Lcom/umeng/analytics/pro/ck;

    .line 60
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const-string v6, "guid"

    invoke-direct {v0, v6, v2, v9}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->u:Lcom/umeng/analytics/pro/ck;

    .line 62
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const/16 v13, 0x9

    const-string v14, "checksum"

    invoke-direct {v0, v14, v2, v13}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->v:Lcom/umeng/analytics/pro/ck;

    .line 64
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const/16 v13, 0xa

    const-string v15, "codex"

    invoke-direct {v0, v15, v9, v13}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->w:Lcom/umeng/analytics/pro/ck;

    .line 68
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/umeng/analytics/pro/bi;->x:Ljava/util/Map;

    .line 71
    const-class v13, Lcom/umeng/analytics/pro/cz;

    new-instance v5, Lcom/umeng/analytics/pro/bi$b;

    const/4 v9, 0x0

    invoke-direct {v5, v9}, Lcom/umeng/analytics/pro/bi$b;-><init>(Lcom/umeng/analytics/pro/bi$1;)V

    invoke-interface {v0, v13, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    const-class v5, Lcom/umeng/analytics/pro/da;

    new-instance v13, Lcom/umeng/analytics/pro/bi$d;

    invoke-direct {v13, v9}, Lcom/umeng/analytics/pro/bi$d;-><init>(Lcom/umeng/analytics/pro/bi$1;)V

    invoke-interface {v0, v5, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    new-instance v0, Ljava/util/EnumMap;

    const-class v5, Lcom/umeng/analytics/pro/bi$e;

    invoke-direct {v0, v5}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 183
    sget-object v5, Lcom/umeng/analytics/pro/bi$e;->a:Lcom/umeng/analytics/pro/bi$e;

    new-instance v9, Lcom/umeng/analytics/pro/cc;

    new-instance v13, Lcom/umeng/analytics/pro/cd;

    invoke-direct {v13, v2}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    invoke-direct {v9, v1, v3, v13}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v5, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    sget-object v1, Lcom/umeng/analytics/pro/bi$e;->b:Lcom/umeng/analytics/pro/bi$e;

    new-instance v5, Lcom/umeng/analytics/pro/cc;

    new-instance v9, Lcom/umeng/analytics/pro/cd;

    invoke-direct {v9, v2}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    invoke-direct {v5, v4, v3, v9}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    sget-object v1, Lcom/umeng/analytics/pro/bi$e;->c:Lcom/umeng/analytics/pro/bi$e;

    new-instance v4, Lcom/umeng/analytics/pro/cc;

    new-instance v5, Lcom/umeng/analytics/pro/cd;

    invoke-direct {v5, v2}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    invoke-direct {v4, v7, v3, v5}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    sget-object v1, Lcom/umeng/analytics/pro/bi$e;->d:Lcom/umeng/analytics/pro/bi$e;

    new-instance v4, Lcom/umeng/analytics/pro/cc;

    new-instance v5, Lcom/umeng/analytics/pro/cd;

    const/16 v7, 0x8

    invoke-direct {v5, v7}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    invoke-direct {v4, v8, v3, v5}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    sget-object v1, Lcom/umeng/analytics/pro/bi$e;->e:Lcom/umeng/analytics/pro/bi$e;

    new-instance v4, Lcom/umeng/analytics/pro/cc;

    new-instance v5, Lcom/umeng/analytics/pro/cd;

    invoke-direct {v5, v7}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    invoke-direct {v4, v10, v3, v5}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    sget-object v1, Lcom/umeng/analytics/pro/bi$e;->f:Lcom/umeng/analytics/pro/bi$e;

    new-instance v4, Lcom/umeng/analytics/pro/cc;

    new-instance v5, Lcom/umeng/analytics/pro/cd;

    invoke-direct {v5, v7}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    invoke-direct {v4, v11, v3, v5}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    sget-object v1, Lcom/umeng/analytics/pro/bi$e;->g:Lcom/umeng/analytics/pro/bi$e;

    new-instance v4, Lcom/umeng/analytics/pro/cc;

    new-instance v5, Lcom/umeng/analytics/pro/cd;

    invoke-direct {v5, v2, v3}, Lcom/umeng/analytics/pro/cd;-><init>(BZ)V

    invoke-direct {v4, v12, v3, v5}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    sget-object v1, Lcom/umeng/analytics/pro/bi$e;->h:Lcom/umeng/analytics/pro/bi$e;

    new-instance v4, Lcom/umeng/analytics/pro/cc;

    new-instance v5, Lcom/umeng/analytics/pro/cd;

    invoke-direct {v5, v2}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    invoke-direct {v4, v6, v3, v5}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    sget-object v1, Lcom/umeng/analytics/pro/bi$e;->i:Lcom/umeng/analytics/pro/bi$e;

    new-instance v4, Lcom/umeng/analytics/pro/cc;

    new-instance v5, Lcom/umeng/analytics/pro/cd;

    invoke-direct {v5, v2}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    invoke-direct {v4, v14, v3, v5}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    sget-object v1, Lcom/umeng/analytics/pro/bi$e;->j:Lcom/umeng/analytics/pro/bi$e;

    new-instance v2, Lcom/umeng/analytics/pro/cc;

    new-instance v3, Lcom/umeng/analytics/pro/cd;

    const/16 v4, 0x8

    invoke-direct {v3, v4}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    const/4 v4, 0x2

    invoke-direct {v2, v15, v4, v3}, Lcom/umeng/analytics/pro/cc;-><init>(Ljava/lang/String;BLcom/umeng/analytics/pro/cd;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/umeng/analytics/pro/bi;->k:Ljava/util/Map;

    .line 221
    const-class v1, Lcom/umeng/analytics/pro/bi;

    invoke-static {v1, v0}, Lcom/umeng/analytics/pro/cc;->a(Ljava/lang/Class;Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 175
    iput-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/umeng/analytics/pro/bi$e;

    .line 176
    sget-object v2, Lcom/umeng/analytics/pro/bi$e;->j:Lcom/umeng/analytics/pro/bi$e;

    aput-object v2, v1, v0

    iput-object v1, p0, Lcom/umeng/analytics/pro/bi;->D:[Lcom/umeng/analytics/pro/bi$e;

    return-void
.end method

.method public constructor <init>(Lcom/umeng/analytics/pro/bi;)V
    .registers 5

    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 175
    iput-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/umeng/analytics/pro/bi$e;

    .line 176
    sget-object v2, Lcom/umeng/analytics/pro/bi$e;->j:Lcom/umeng/analytics/pro/bi$e;

    aput-object v2, v1, v0

    iput-object v1, p0, Lcom/umeng/analytics/pro/bi;->D:[Lcom/umeng/analytics/pro/bi$e;

    .line 248
    iget-byte v0, p1, Lcom/umeng/analytics/pro/bi;->C:B

    iput-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    .line 249
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/bi;->d()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 250
    iget-object v0, p1, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    .line 252
    :cond_1d
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/bi;->g()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 253
    iget-object v0, p1, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    .line 255
    :cond_27
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/bi;->j()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 256
    iget-object v0, p1, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    .line 258
    :cond_31
    iget v0, p1, Lcom/umeng/analytics/pro/bi;->d:I

    iput v0, p0, Lcom/umeng/analytics/pro/bi;->d:I

    .line 259
    iget v0, p1, Lcom/umeng/analytics/pro/bi;->e:I

    iput v0, p0, Lcom/umeng/analytics/pro/bi;->e:I

    .line 260
    iget v0, p1, Lcom/umeng/analytics/pro/bi;->f:I

    iput v0, p0, Lcom/umeng/analytics/pro/bi;->f:I

    .line 261
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/bi;->w()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 262
    iget-object v0, p1, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lcom/umeng/analytics/pro/br;->d(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    .line 265
    :cond_4b
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/bi;->z()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 266
    iget-object v0, p1, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    .line 268
    :cond_55
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/bi;->C()Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 269
    iget-object v0, p1, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    .line 271
    :cond_5f
    iget p1, p1, Lcom/umeng/analytics/pro/bi;->j:I

    iput p1, p0, Lcom/umeng/analytics/pro/bi;->j:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/nio/ByteBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 229
    invoke-direct {p0}, Lcom/umeng/analytics/pro/bi;-><init>()V

    .line 230
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    .line 231
    iput-object p2, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    .line 232
    iput-object p3, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    .line 233
    iput p4, p0, Lcom/umeng/analytics/pro/bi;->d:I

    const/4 p1, 0x1

    .line 234
    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/bi;->d(Z)V

    .line 235
    iput p5, p0, Lcom/umeng/analytics/pro/bi;->e:I

    .line 236
    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/bi;->e(Z)V

    .line 237
    iput p6, p0, Lcom/umeng/analytics/pro/bi;->f:I

    .line 238
    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/bi;->f(Z)V

    .line 239
    iput-object p7, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    .line 240
    iput-object p8, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    .line 241
    iput-object p9, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    return-void
.end method

.method static synthetic H()Lcom/umeng/analytics/pro/cu;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->m:Lcom/umeng/analytics/pro/cu;

    return-object v0
.end method

.method static synthetic I()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->n:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method static synthetic J()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->o:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method static synthetic K()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->p:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method static synthetic L()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->q:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method static synthetic M()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->r:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method static synthetic N()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->s:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method static synthetic O()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->t:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method static synthetic P()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->u:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method static synthetic Q()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->v:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method static synthetic R()Lcom/umeng/analytics/pro/ck;
    .registers 1

    .line 39
    sget-object v0, Lcom/umeng/analytics/pro/bi;->w:Lcom/umeng/analytics/pro/ck;

    return-object v0
.end method

.method private a(Ljava/io/ObjectInputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 717
    :try_start_1
    iput-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    .line 718
    new-instance v0, Lcom/umeng/analytics/pro/cj;

    new-instance v1, Lcom/umeng/analytics/pro/db;

    invoke-direct {v1, p1}, Lcom/umeng/analytics/pro/db;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cj;-><init>(Lcom/umeng/analytics/pro/dd;)V

    invoke-virtual {p0, v0}, Lcom/umeng/analytics/pro/bi;->read(Lcom/umeng/analytics/pro/cp;)V
    :try_end_10
    .catch Lcom/umeng/analytics/pro/bw; {:try_start_1 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception p1

    .line 721
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p1}, Lcom/umeng/analytics/pro/bw;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private a(Ljava/io/ObjectOutputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 706
    :try_start_0
    new-instance v0, Lcom/umeng/analytics/pro/cj;

    new-instance v1, Lcom/umeng/analytics/pro/db;

    invoke-direct {v1, p1}, Lcom/umeng/analytics/pro/db;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cj;-><init>(Lcom/umeng/analytics/pro/dd;)V

    invoke-virtual {p0, v0}, Lcom/umeng/analytics/pro/bi;->write(Lcom/umeng/analytics/pro/cp;)V
    :try_end_d
    .catch Lcom/umeng/analytics/pro/bw; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p1

    .line 709
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p1}, Lcom/umeng/analytics/pro/bw;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .registers 2

    .line 520
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    return-object v0
.end method

.method public B()V
    .registers 2

    const/4 v0, 0x0

    .line 529
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    return-void
.end method

.method public C()Z
    .registers 2

    .line 537
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public D()I
    .registers 2

    .line 547
    iget v0, p0, Lcom/umeng/analytics/pro/bi;->j:I

    return v0
.end method

.method public E()V
    .registers 3

    .line 557
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/umeng/analytics/pro/bn;->b(BI)B

    move-result v0

    iput-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    return-void
.end method

.method public F()Z
    .registers 3

    .line 565
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/umeng/analytics/pro/bn;->a(BI)Z

    move-result v0

    return v0
.end method

.method public G()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 671
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    if-eqz v0, :cond_96

    .line 675
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    if-eqz v0, :cond_7d

    .line 679
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    if-eqz v0, :cond_64

    .line 689
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_4b

    .line 693
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    if-eqz v0, :cond_32

    .line 697
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    if-eqz v0, :cond_19

    return-void

    .line 698
    :cond_19
    new-instance v0, Lcom/umeng/analytics/pro/cq;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Required field \'checksum\' was not present! Struct: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 699
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cq;-><init>(Ljava/lang/String;)V

    throw v0

    .line 694
    :cond_32
    new-instance v0, Lcom/umeng/analytics/pro/cq;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Required field \'guid\' was not present! Struct: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 695
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cq;-><init>(Ljava/lang/String;)V

    throw v0

    .line 690
    :cond_4b
    new-instance v0, Lcom/umeng/analytics/pro/cq;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Required field \'entity\' was not present! Struct: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 691
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cq;-><init>(Ljava/lang/String;)V

    throw v0

    .line 680
    :cond_64
    new-instance v0, Lcom/umeng/analytics/pro/cq;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Required field \'signature\' was not present! Struct: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 681
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cq;-><init>(Ljava/lang/String;)V

    throw v0

    .line 676
    :cond_7d
    new-instance v0, Lcom/umeng/analytics/pro/cq;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Required field \'address\' was not present! Struct: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 677
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cq;-><init>(Ljava/lang/String;)V

    throw v0

    .line 672
    :cond_96
    new-instance v0, Lcom/umeng/analytics/pro/cq;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Required field \'version\' was not present! Struct: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 673
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cq;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a()Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 275
    new-instance v0, Lcom/umeng/analytics/pro/bi;

    invoke-direct {v0, p0}, Lcom/umeng/analytics/pro/bi;-><init>(Lcom/umeng/analytics/pro/bi;)V

    return-object v0
.end method

.method public a(I)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 382
    iput p1, p0, Lcom/umeng/analytics/pro/bi;->d:I

    const/4 p1, 0x1

    .line 383
    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/bi;->d(Z)V

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 301
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    return-object p0
.end method

.method public a(Ljava/nio/ByteBuffer;)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 470
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public a([B)Lcom/umeng/analytics/pro/bi;
    .registers 3

    if-nez p1, :cond_7

    const/4 p1, 0x0

    .line 465
    move-object v0, p1

    check-cast v0, Ljava/nio/ByteBuffer;

    goto :goto_b

    :cond_7
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    :goto_b
    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/bi;->a(Ljava/nio/ByteBuffer;)Lcom/umeng/analytics/pro/bi;

    return-object p0
.end method

.method public a(Z)V
    .registers 2

    if-nez p1, :cond_5

    const/4 p1, 0x0

    .line 319
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    :cond_5
    return-void
.end method

.method public b(I)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 408
    iput p1, p0, Lcom/umeng/analytics/pro/bi;->e:I

    const/4 p1, 0x1

    .line 409
    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/bi;->e(Z)V

    return-object p0
.end method

.method public b(Ljava/lang/String;)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 328
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    return-object p0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    .line 297
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    return-object v0
.end method

.method public b(Z)V
    .registers 2

    if-nez p1, :cond_5

    const/4 p1, 0x0

    .line 346
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    :cond_5
    return-void
.end method

.method public c(I)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 434
    iput p1, p0, Lcom/umeng/analytics/pro/bi;->f:I

    const/4 p1, 0x1

    .line 435
    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/bi;->f(Z)V

    return-object p0
.end method

.method public c(Ljava/lang/String;)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 355
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    return-object p0
.end method

.method public c()V
    .registers 2

    const/4 v0, 0x0

    .line 306
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    return-void
.end method

.method public c(Z)V
    .registers 2

    if-nez p1, :cond_5

    const/4 p1, 0x0

    .line 373
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    :cond_5
    return-void
.end method

.method public clear()V
    .registers 3

    const/4 v0, 0x0

    .line 280
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    .line 281
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    .line 282
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    const/4 v1, 0x0

    .line 283
    invoke-virtual {p0, v1}, Lcom/umeng/analytics/pro/bi;->d(Z)V

    .line 284
    iput v1, p0, Lcom/umeng/analytics/pro/bi;->d:I

    .line 285
    invoke-virtual {p0, v1}, Lcom/umeng/analytics/pro/bi;->e(Z)V

    .line 286
    iput v1, p0, Lcom/umeng/analytics/pro/bi;->e:I

    .line 287
    invoke-virtual {p0, v1}, Lcom/umeng/analytics/pro/bi;->f(Z)V

    .line 288
    iput v1, p0, Lcom/umeng/analytics/pro/bi;->f:I

    .line 289
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    .line 290
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    .line 291
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    .line 292
    invoke-virtual {p0, v1}, Lcom/umeng/analytics/pro/bi;->j(Z)V

    .line 293
    iput v1, p0, Lcom/umeng/analytics/pro/bi;->j:I

    return-void
.end method

.method public d(I)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 551
    iput p1, p0, Lcom/umeng/analytics/pro/bi;->j:I

    const/4 p1, 0x1

    .line 552
    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/bi;->j(Z)V

    return-object p0
.end method

.method public d(Ljava/lang/String;)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 497
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    return-object p0
.end method

.method public d(Z)V
    .registers 4

    .line 400
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/umeng/analytics/pro/bn;->a(BIZ)B

    move-result p1

    iput-byte p1, p0, Lcom/umeng/analytics/pro/bi;->C:B

    return-void
.end method

.method public d()Z
    .registers 2

    .line 314
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public synthetic deepCopy()Lcom/umeng/analytics/pro/bq;
    .registers 2

    .line 39
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi;->a()Lcom/umeng/analytics/pro/bi;

    move-result-object v0

    return-object v0
.end method

.method public e(I)Lcom/umeng/analytics/pro/bi$e;
    .registers 2

    .line 573
    invoke-static {p1}, Lcom/umeng/analytics/pro/bi$e;->a(I)Lcom/umeng/analytics/pro/bi$e;

    move-result-object p1

    return-object p1
.end method

.method public e(Ljava/lang/String;)Lcom/umeng/analytics/pro/bi;
    .registers 2

    .line 524
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    return-object p0
.end method

.method public e()Ljava/lang/String;
    .registers 2

    .line 324
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    return-object v0
.end method

.method public e(Z)V
    .registers 4

    .line 426
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x1

    invoke-static {v0, v1, p1}, Lcom/umeng/analytics/pro/bn;->a(BIZ)B

    move-result p1

    iput-byte p1, p0, Lcom/umeng/analytics/pro/bi;->C:B

    return-void
.end method

.method public f()V
    .registers 2

    const/4 v0, 0x0

    .line 333
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    return-void
.end method

.method public f(Z)V
    .registers 4

    .line 452
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x2

    invoke-static {v0, v1, p1}, Lcom/umeng/analytics/pro/bn;->a(BIZ)B

    move-result p1

    iput-byte p1, p0, Lcom/umeng/analytics/pro/bi;->C:B

    return-void
.end method

.method public synthetic fieldForId(I)Lcom/umeng/analytics/pro/bx;
    .registers 2

    .line 39
    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/bi;->e(I)Lcom/umeng/analytics/pro/bi$e;

    move-result-object p1

    return-object p1
.end method

.method public g(Z)V
    .registers 2

    if-nez p1, :cond_5

    const/4 p1, 0x0

    .line 488
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    :cond_5
    return-void
.end method

.method public g()Z
    .registers 2

    .line 341
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    .line 351
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    return-object v0
.end method

.method public h(Z)V
    .registers 2

    if-nez p1, :cond_5

    const/4 p1, 0x0

    .line 515
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    :cond_5
    return-void
.end method

.method public i()V
    .registers 2

    const/4 v0, 0x0

    .line 360
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    return-void
.end method

.method public i(Z)V
    .registers 2

    if-nez p1, :cond_5

    const/4 p1, 0x0

    .line 542
    iput-object p1, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    :cond_5
    return-void
.end method

.method public j(Z)V
    .registers 4

    .line 569
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x3

    invoke-static {v0, v1, p1}, Lcom/umeng/analytics/pro/bn;->a(BIZ)B

    move-result p1

    iput-byte p1, p0, Lcom/umeng/analytics/pro/bi;->C:B

    return-void
.end method

.method public j()Z
    .registers 2

    .line 368
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public k()I
    .registers 2

    .line 378
    iget v0, p0, Lcom/umeng/analytics/pro/bi;->d:I

    return v0
.end method

.method public l()V
    .registers 3

    .line 388
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/umeng/analytics/pro/bn;->b(BI)B

    move-result v0

    iput-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    return-void
.end method

.method public m()Z
    .registers 3

    .line 396
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/umeng/analytics/pro/bn;->a(BI)Z

    move-result v0

    return v0
.end method

.method public n()I
    .registers 2

    .line 404
    iget v0, p0, Lcom/umeng/analytics/pro/bi;->e:I

    return v0
.end method

.method public o()V
    .registers 3

    .line 414
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/umeng/analytics/pro/bn;->b(BI)B

    move-result v0

    iput-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    return-void
.end method

.method public p()Z
    .registers 3

    .line 422
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/umeng/analytics/pro/bn;->a(BI)Z

    move-result v0

    return v0
.end method

.method public q()I
    .registers 2

    .line 430
    iget v0, p0, Lcom/umeng/analytics/pro/bi;->f:I

    return v0
.end method

.method public r()V
    .registers 3

    .line 440
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/umeng/analytics/pro/bn;->b(BI)B

    move-result v0

    iput-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    return-void
.end method

.method public read(Lcom/umeng/analytics/pro/cp;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 578
    sget-object v0, Lcom/umeng/analytics/pro/bi;->x:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->D()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/umeng/analytics/pro/cy;

    invoke-interface {v0}, Lcom/umeng/analytics/pro/cy;->b()Lcom/umeng/analytics/pro/cx;

    move-result-object v0

    invoke-interface {v0, p1, p0}, Lcom/umeng/analytics/pro/cx;->b(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bq;)V

    return-void
.end method

.method public s()Z
    .registers 3

    .line 448
    iget-byte v0, p0, Lcom/umeng/analytics/pro/bi;->C:B

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/umeng/analytics/pro/bn;->a(BI)Z

    move-result v0

    return v0
.end method

.method public t()[B
    .registers 2

    .line 456
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lcom/umeng/analytics/pro/br;->c(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/umeng/analytics/pro/bi;->a(Ljava/nio/ByteBuffer;)Lcom/umeng/analytics/pro/bi;

    .line 457
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_f

    const/4 v0, 0x0

    goto :goto_13

    :cond_f
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 588
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UMEnvelope("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string/jumbo v1, "version:"

    .line 591
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 592
    iget-object v1, p0, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    const-string v2, "null"

    if-nez v1, :cond_17

    .line 593
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1a

    .line 595
    :cond_17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1a
    const-string v1, ", "

    .line 599
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "address:"

    .line 600
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 601
    iget-object v3, p0, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    if-nez v3, :cond_2c

    .line 602
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2f

    .line 604
    :cond_2c
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 608
    :goto_2f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "signature:"

    .line 609
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 610
    iget-object v3, p0, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    if-nez v3, :cond_3f

    .line 611
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_42

    .line 613
    :cond_3f
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 617
    :goto_42
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "serial_num:"

    .line 618
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    iget v3, p0, Lcom/umeng/analytics/pro/bi;->d:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 622
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "ts_secs:"

    .line 623
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 624
    iget v3, p0, Lcom/umeng/analytics/pro/bi;->e:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 627
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "length:"

    .line 628
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 629
    iget v3, p0, Lcom/umeng/analytics/pro/bi;->f:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 632
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "entity:"

    .line 633
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 634
    iget-object v3, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    if-nez v3, :cond_7a

    .line 635
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7d

    .line 637
    :cond_7a
    invoke-static {v3, v0}, Lcom/umeng/analytics/pro/br;->a(Ljava/nio/ByteBuffer;Ljava/lang/StringBuilder;)V

    .line 641
    :goto_7d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "guid:"

    .line 642
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 643
    iget-object v3, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    if-nez v3, :cond_8d

    .line 644
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_90

    .line 646
    :cond_8d
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 650
    :goto_90
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "checksum:"

    .line 651
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 652
    iget-object v3, p0, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    if-nez v3, :cond_a0

    .line 653
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a3

    .line 655
    :cond_a0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 658
    :goto_a3
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi;->F()Z

    move-result v2

    if-eqz v2, :cond_b6

    .line 660
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "codex:"

    .line 661
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 662
    iget v1, p0, Lcom/umeng/analytics/pro/bi;->j:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_b6
    const-string v1, ")"

    .line 665
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 666
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public u()Ljava/nio/ByteBuffer;
    .registers 2

    .line 461
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public v()V
    .registers 2

    const/4 v0, 0x0

    .line 475
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public w()Z
    .registers 2

    .line 483
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public write(Lcom/umeng/analytics/pro/cp;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 583
    sget-object v0, Lcom/umeng/analytics/pro/bi;->x:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->D()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/umeng/analytics/pro/cy;

    invoke-interface {v0}, Lcom/umeng/analytics/pro/cy;->b()Lcom/umeng/analytics/pro/cx;

    move-result-object v0

    invoke-interface {v0, p1, p0}, Lcom/umeng/analytics/pro/cx;->a(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bq;)V

    return-void
.end method

.method public x()Ljava/lang/String;
    .registers 2

    .line 493
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    return-object v0
.end method

.method public y()V
    .registers 2

    const/4 v0, 0x0

    .line 502
    iput-object v0, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    return-void
.end method

.method public z()Z
    .registers 2

    .line 510
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

###### Class com.umeng.analytics.pro.bi.AnonymousClass1 (com.umeng.analytics.pro.bi$1)
.class synthetic Lcom/umeng/analytics/pro/bi$1;
.super Ljava/lang/Object;
.source "UMEnvelope.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/bi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class com.umeng.analytics.pro.bi.a (com.umeng.analytics.pro.bi$a)
.class Lcom/umeng/analytics/pro/bi$a;
.super Lcom/umeng/analytics/pro/cz;
.source "UMEnvelope.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/bi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/analytics/pro/cz<",
        "Lcom/umeng/analytics/pro/bi;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 732
    invoke-direct {p0}, Lcom/umeng/analytics/pro/cz;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/umeng/analytics/pro/bi$1;)V
    .registers 2

    .line 732
    invoke-direct {p0}, Lcom/umeng/analytics/pro/bi$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bi;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 737
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->j()Lcom/umeng/analytics/pro/cu;

    .line 739
    :goto_3
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->l()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    .line 740
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-nez v1, :cond_6f

    .line 829
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->k()V

    .line 833
    invoke-virtual {p2}, Lcom/umeng/analytics/pro/bi;->m()Z

    move-result p1

    if-eqz p1, :cond_56

    .line 837
    invoke-virtual {p2}, Lcom/umeng/analytics/pro/bi;->p()Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 841
    invoke-virtual {p2}, Lcom/umeng/analytics/pro/bi;->s()Z

    move-result p1

    if-eqz p1, :cond_24

    .line 845
    invoke-virtual {p2}, Lcom/umeng/analytics/pro/bi;->G()V

    return-void

    .line 842
    :cond_24
    new-instance p1, Lcom/umeng/analytics/pro/cq;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Required field \'length\' was not found in serialized data! Struct: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 843
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/umeng/analytics/pro/cq;-><init>(Ljava/lang/String;)V

    throw p1

    .line 838
    :cond_3d
    new-instance p1, Lcom/umeng/analytics/pro/cq;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Required field \'ts_secs\' was not found in serialized data! Struct: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 839
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/umeng/analytics/pro/cq;-><init>(Ljava/lang/String;)V

    throw p1

    .line 834
    :cond_56
    new-instance p1, Lcom/umeng/analytics/pro/cq;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Required field \'serial_num\' was not found in serialized data! Struct: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 835
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/umeng/analytics/pro/cq;-><init>(Ljava/lang/String;)V

    throw p1

    .line 743
    :cond_6f
    iget-short v1, v0, Lcom/umeng/analytics/pro/ck;->c:S

    const/16 v2, 0x8

    const/16 v3, 0xb

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_156

    .line 825
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto/16 :goto_150

    .line 817
    :pswitch_80
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v2, :cond_8f

    .line 818
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->w()I

    move-result v0

    iput v0, p2, Lcom/umeng/analytics/pro/bi;->j:I

    .line 819
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->j(Z)V

    goto/16 :goto_150

    .line 821
    :cond_8f
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto/16 :goto_150

    .line 809
    :pswitch_96
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v3, :cond_a5

    .line 810
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->z()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    .line 811
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->i(Z)V

    goto/16 :goto_150

    .line 813
    :cond_a5
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto/16 :goto_150

    .line 801
    :pswitch_ac
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v3, :cond_bb

    .line 802
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->z()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    .line 803
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->h(Z)V

    goto/16 :goto_150

    .line 805
    :cond_bb
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto/16 :goto_150

    .line 793
    :pswitch_c2
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v3, :cond_d1

    .line 794
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->A()Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p2, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    .line 795
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->g(Z)V

    goto/16 :goto_150

    .line 797
    :cond_d1
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto/16 :goto_150

    .line 785
    :pswitch_d8
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v2, :cond_e7

    .line 786
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->w()I

    move-result v0

    iput v0, p2, Lcom/umeng/analytics/pro/bi;->f:I

    .line 787
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->f(Z)V

    goto/16 :goto_150

    .line 789
    :cond_e7
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto :goto_150

    .line 777
    :pswitch_ed
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v2, :cond_fb

    .line 778
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->w()I

    move-result v0

    iput v0, p2, Lcom/umeng/analytics/pro/bi;->e:I

    .line 779
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->e(Z)V

    goto :goto_150

    .line 781
    :cond_fb
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto :goto_150

    .line 769
    :pswitch_101
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v2, :cond_10f

    .line 770
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->w()I

    move-result v0

    iput v0, p2, Lcom/umeng/analytics/pro/bi;->d:I

    .line 771
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->d(Z)V

    goto :goto_150

    .line 773
    :cond_10f
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto :goto_150

    .line 761
    :pswitch_115
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v3, :cond_123

    .line 762
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->z()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    .line 763
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->c(Z)V

    goto :goto_150

    .line 765
    :cond_123
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto :goto_150

    .line 753
    :pswitch_129
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v3, :cond_137

    .line 754
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->z()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    .line 755
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->b(Z)V

    goto :goto_150

    .line 757
    :cond_137
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto :goto_150

    .line 745
    :pswitch_13d
    iget-byte v1, v0, Lcom/umeng/analytics/pro/ck;->b:B

    if-ne v1, v3, :cond_14b

    .line 746
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->z()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    .line 747
    invoke-virtual {p2, v4}, Lcom/umeng/analytics/pro/bi;->a(Z)V

    goto :goto_150

    .line 749
    :cond_14b
    iget-byte v0, v0, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    .line 827
    :goto_150
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->m()V

    goto/16 :goto_3

    nop

    :pswitch_data_156
    .packed-switch 0x1
        :pswitch_13d
        :pswitch_129
        :pswitch_115
        :pswitch_101
        :pswitch_ed
        :pswitch_d8
        :pswitch_c2
        :pswitch_ac
        :pswitch_96
        :pswitch_80
    .end packed-switch
.end method

.method public synthetic a(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bq;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 732
    check-cast p2, Lcom/umeng/analytics/pro/bi;

    invoke-virtual {p0, p1, p2}, Lcom/umeng/analytics/pro/bi$a;->b(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bi;)V

    return-void
.end method

.method public b(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bi;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 850
    invoke-virtual {p2}, Lcom/umeng/analytics/pro/bi;->G()V

    .line 852
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->H()Lcom/umeng/analytics/pro/cu;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/cu;)V

    .line 853
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    if-eqz v0, :cond_1d

    .line 854
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->I()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 855
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Ljava/lang/String;)V

    .line 856
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 858
    :cond_1d
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    if-eqz v0, :cond_30

    .line 859
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->J()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 860
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Ljava/lang/String;)V

    .line 861
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 863
    :cond_30
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    if-eqz v0, :cond_43

    .line 864
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->K()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 865
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Ljava/lang/String;)V

    .line 866
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 868
    :cond_43
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->L()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 869
    iget v0, p2, Lcom/umeng/analytics/pro/bi;->d:I

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(I)V

    .line 870
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 871
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->M()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 872
    iget v0, p2, Lcom/umeng/analytics/pro/bi;->e:I

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(I)V

    .line 873
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 874
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->N()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 875
    iget v0, p2, Lcom/umeng/analytics/pro/bi;->f:I

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(I)V

    .line 876
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 877
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_83

    .line 878
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->O()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 879
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Ljava/nio/ByteBuffer;)V

    .line 880
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 882
    :cond_83
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    if-eqz v0, :cond_96

    .line 883
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->P()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 884
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Ljava/lang/String;)V

    .line 885
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 887
    :cond_96
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    if-eqz v0, :cond_a9

    .line 888
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->Q()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 889
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Ljava/lang/String;)V

    .line 890
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 892
    :cond_a9
    invoke-virtual {p2}, Lcom/umeng/analytics/pro/bi;->F()Z

    move-result v0

    if-eqz v0, :cond_be

    .line 893
    invoke-static {}, Lcom/umeng/analytics/pro/bi;->R()Lcom/umeng/analytics/pro/ck;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 894
    iget p2, p2, Lcom/umeng/analytics/pro/bi;->j:I

    invoke-virtual {p1, p2}, Lcom/umeng/analytics/pro/cp;->a(I)V

    .line 895
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 897
    :cond_be
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->d()V

    .line 898
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->b()V

    return-void
.end method

.method public synthetic b(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bq;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 732
    check-cast p2, Lcom/umeng/analytics/pro/bi;

    invoke-virtual {p0, p1, p2}, Lcom/umeng/analytics/pro/bi$a;->a(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bi;)V

    return-void
.end method

###### Class com.umeng.analytics.pro.bi.b (com.umeng.analytics.pro.bi$b)
.class Lcom/umeng/analytics/pro/bi$b;
.super Ljava/lang/Object;
.source "UMEnvelope.java"

# interfaces
.implements Lcom/umeng/analytics/pro/cy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/bi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 725
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/umeng/analytics/pro/bi$1;)V
    .registers 2

    .line 725
    invoke-direct {p0}, Lcom/umeng/analytics/pro/bi$b;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/umeng/analytics/pro/bi$a;
    .registers 3

    .line 728
    new-instance v0, Lcom/umeng/analytics/pro/bi$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/bi$a;-><init>(Lcom/umeng/analytics/pro/bi$1;)V

    return-object v0
.end method

.method public synthetic b()Lcom/umeng/analytics/pro/cx;
    .registers 2

    .line 725
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi$b;->a()Lcom/umeng/analytics/pro/bi$a;

    move-result-object v0

    return-object v0
.end method

###### Class com.umeng.analytics.pro.bi.c (com.umeng.analytics.pro.bi$c)
.class Lcom/umeng/analytics/pro/bi$c;
.super Lcom/umeng/analytics/pro/da;
.source "UMEnvelope.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/bi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/analytics/pro/da<",
        "Lcom/umeng/analytics/pro/bi;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 910
    invoke-direct {p0}, Lcom/umeng/analytics/pro/da;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/umeng/analytics/pro/bi$1;)V
    .registers 2

    .line 910
    invoke-direct {p0}, Lcom/umeng/analytics/pro/bi$c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bi;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 915
    check-cast p1, Lcom/umeng/analytics/pro/cv;

    .line 916
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->a(Ljava/lang/String;)V

    .line 917
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->a(Ljava/lang/String;)V

    .line 918
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->a(Ljava/lang/String;)V

    .line 919
    iget v0, p2, Lcom/umeng/analytics/pro/bi;->d:I

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->a(I)V

    .line 920
    iget v0, p2, Lcom/umeng/analytics/pro/bi;->e:I

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->a(I)V

    .line 921
    iget v0, p2, Lcom/umeng/analytics/pro/bi;->f:I

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->a(I)V

    .line 922
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->a(Ljava/nio/ByteBuffer;)V

    .line 923
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->a(Ljava/lang/String;)V

    .line 924
    iget-object v0, p2, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->a(Ljava/lang/String;)V

    .line 925
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    .line 926
    invoke-virtual {p2}, Lcom/umeng/analytics/pro/bi;->F()Z

    move-result v1

    if-eqz v1, :cond_3e

    const/4 v1, 0x0

    .line 927
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_3e
    const/4 v1, 0x1

    .line 929
    invoke-virtual {p1, v0, v1}, Lcom/umeng/analytics/pro/cv;->a(Ljava/util/BitSet;I)V

    .line 930
    invoke-virtual {p2}, Lcom/umeng/analytics/pro/bi;->F()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 931
    iget p2, p2, Lcom/umeng/analytics/pro/bi;->j:I

    invoke-virtual {p1, p2}, Lcom/umeng/analytics/pro/cv;->a(I)V

    :cond_4d
    return-void
.end method

.method public bridge synthetic a(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bq;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 910
    check-cast p2, Lcom/umeng/analytics/pro/bi;

    invoke-virtual {p0, p1, p2}, Lcom/umeng/analytics/pro/bi$c;->a(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bi;)V

    return-void
.end method

.method public b(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bi;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 938
    check-cast p1, Lcom/umeng/analytics/pro/cv;

    .line 939
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->z()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/umeng/analytics/pro/bi;->a:Ljava/lang/String;

    const/4 v0, 0x1

    .line 940
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->a(Z)V

    .line 941
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->z()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/umeng/analytics/pro/bi;->b:Ljava/lang/String;

    .line 942
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->b(Z)V

    .line 943
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->z()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/umeng/analytics/pro/bi;->c:Ljava/lang/String;

    .line 944
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->c(Z)V

    .line 945
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->w()I

    move-result v1

    iput v1, p2, Lcom/umeng/analytics/pro/bi;->d:I

    .line 946
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->d(Z)V

    .line 947
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->w()I

    move-result v1

    iput v1, p2, Lcom/umeng/analytics/pro/bi;->e:I

    .line 948
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->e(Z)V

    .line 949
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->w()I

    move-result v1

    iput v1, p2, Lcom/umeng/analytics/pro/bi;->f:I

    .line 950
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->f(Z)V

    .line 951
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->A()Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p2, Lcom/umeng/analytics/pro/bi;->g:Ljava/nio/ByteBuffer;

    .line 952
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->g(Z)V

    .line 953
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->z()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/umeng/analytics/pro/bi;->h:Ljava/lang/String;

    .line 954
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->h(Z)V

    .line 955
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->z()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/umeng/analytics/pro/bi;->i:Ljava/lang/String;

    .line 956
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->i(Z)V

    .line 957
    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cv;->b(I)Ljava/util/BitSet;

    move-result-object v1

    const/4 v2, 0x0

    .line 958
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_68

    .line 959
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cv;->w()I

    move-result p1

    iput p1, p2, Lcom/umeng/analytics/pro/bi;->j:I

    .line 960
    invoke-virtual {p2, v0}, Lcom/umeng/analytics/pro/bi;->j(Z)V

    :cond_68
    return-void
.end method

.method public bridge synthetic b(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bq;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 910
    check-cast p2, Lcom/umeng/analytics/pro/bi;

    invoke-virtual {p0, p1, p2}, Lcom/umeng/analytics/pro/bi$c;->b(Lcom/umeng/analytics/pro/cp;Lcom/umeng/analytics/pro/bi;)V

    return-void
.end method

###### Class com.umeng.analytics.pro.bi.d (com.umeng.analytics.pro.bi$d)
.class Lcom/umeng/analytics/pro/bi$d;
.super Ljava/lang/Object;
.source "UMEnvelope.java"

# interfaces
.implements Lcom/umeng/analytics/pro/cy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/bi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "d"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 903
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/umeng/analytics/pro/bi$1;)V
    .registers 2

    .line 903
    invoke-direct {p0}, Lcom/umeng/analytics/pro/bi$d;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/umeng/analytics/pro/bi$c;
    .registers 3

    .line 906
    new-instance v0, Lcom/umeng/analytics/pro/bi$c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/bi$c;-><init>(Lcom/umeng/analytics/pro/bi$1;)V

    return-object v0
.end method

.method public synthetic b()Lcom/umeng/analytics/pro/cx;
    .registers 2

    .line 903
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bi$d;->a()Lcom/umeng/analytics/pro/bi$c;

    move-result-object v0

    return-object v0
.end method

###### Class com.umeng.analytics.pro.bi.e (com.umeng.analytics.pro.bi$e)
.class public final enum Lcom/umeng/analytics/pro/bi$e;
.super Ljava/lang/Enum;
.source "UMEnvelope.java"

# interfaces
.implements Lcom/umeng/analytics/pro/bx;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/bi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/umeng/analytics/pro/bi$e;",
        ">;",
        "Lcom/umeng/analytics/pro/bx;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/umeng/analytics/pro/bi$e;

.field public static final enum b:Lcom/umeng/analytics/pro/bi$e;

.field public static final enum c:Lcom/umeng/analytics/pro/bi$e;

.field public static final enum d:Lcom/umeng/analytics/pro/bi$e;

.field public static final enum e:Lcom/umeng/analytics/pro/bi$e;

.field public static final enum f:Lcom/umeng/analytics/pro/bi$e;

.field public static final enum g:Lcom/umeng/analytics/pro/bi$e;

.field public static final enum h:Lcom/umeng/analytics/pro/bi$e;

.field public static final enum i:Lcom/umeng/analytics/pro/bi$e;

.field public static final enum j:Lcom/umeng/analytics/pro/bi$e;

.field private static final k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/umeng/analytics/pro/bi$e;",
            ">;"
        }
    .end annotation
.end field

.field private static final synthetic n:[Lcom/umeng/analytics/pro/bi$e;


# instance fields
.field private final l:S

.field private final m:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 91
    new-instance v0, Lcom/umeng/analytics/pro/bi$e;

    const-string/jumbo v1, "version"

    const-string v2, "VERSION"

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v0, v2, v3, v4, v1}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v0, Lcom/umeng/analytics/pro/bi$e;->a:Lcom/umeng/analytics/pro/bi$e;

    new-instance v1, Lcom/umeng/analytics/pro/bi$e;

    const-string v2, "address"

    const-string v5, "ADDRESS"

    const/4 v6, 0x2

    invoke-direct {v1, v5, v4, v6, v2}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v1, Lcom/umeng/analytics/pro/bi$e;->b:Lcom/umeng/analytics/pro/bi$e;

    new-instance v2, Lcom/umeng/analytics/pro/bi$e;

    const-string v5, "signature"

    const-string v7, "SIGNATURE"

    const/4 v8, 0x3

    invoke-direct {v2, v7, v6, v8, v5}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v2, Lcom/umeng/analytics/pro/bi$e;->c:Lcom/umeng/analytics/pro/bi$e;

    new-instance v5, Lcom/umeng/analytics/pro/bi$e;

    const-string v7, "serial_num"

    const-string v9, "SERIAL_NUM"

    const/4 v10, 0x4

    invoke-direct {v5, v9, v8, v10, v7}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v5, Lcom/umeng/analytics/pro/bi$e;->d:Lcom/umeng/analytics/pro/bi$e;

    .line 92
    new-instance v7, Lcom/umeng/analytics/pro/bi$e;

    const-string/jumbo v9, "ts_secs"

    const-string v11, "TS_SECS"

    const/4 v12, 0x5

    invoke-direct {v7, v11, v10, v12, v9}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v7, Lcom/umeng/analytics/pro/bi$e;->e:Lcom/umeng/analytics/pro/bi$e;

    new-instance v9, Lcom/umeng/analytics/pro/bi$e;

    const-string v11, "length"

    const-string v13, "LENGTH"

    const/4 v14, 0x6

    invoke-direct {v9, v13, v12, v14, v11}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v9, Lcom/umeng/analytics/pro/bi$e;->f:Lcom/umeng/analytics/pro/bi$e;

    new-instance v11, Lcom/umeng/analytics/pro/bi$e;

    const-string v13, "entity"

    const-string v15, "ENTITY"

    const/4 v12, 0x7

    invoke-direct {v11, v15, v14, v12, v13}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v11, Lcom/umeng/analytics/pro/bi$e;->g:Lcom/umeng/analytics/pro/bi$e;

    .line 93
    new-instance v13, Lcom/umeng/analytics/pro/bi$e;

    const-string v15, "guid"

    const-string v14, "GUID"

    const/16 v10, 0x8

    invoke-direct {v13, v14, v12, v10, v15}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v13, Lcom/umeng/analytics/pro/bi$e;->h:Lcom/umeng/analytics/pro/bi$e;

    new-instance v14, Lcom/umeng/analytics/pro/bi$e;

    const-string v15, "checksum"

    const-string v12, "CHECKSUM"

    const/16 v8, 0x9

    invoke-direct {v14, v12, v10, v8, v15}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v14, Lcom/umeng/analytics/pro/bi$e;->i:Lcom/umeng/analytics/pro/bi$e;

    new-instance v12, Lcom/umeng/analytics/pro/bi$e;

    const-string v15, "codex"

    const-string v10, "CODEX"

    const/16 v6, 0xa

    invoke-direct {v12, v10, v8, v6, v15}, Lcom/umeng/analytics/pro/bi$e;-><init>(Ljava/lang/String;ISLjava/lang/String;)V

    sput-object v12, Lcom/umeng/analytics/pro/bi$e;->j:Lcom/umeng/analytics/pro/bi$e;

    new-array v6, v6, [Lcom/umeng/analytics/pro/bi$e;

    aput-object v0, v6, v3

    aput-object v1, v6, v4

    const/4 v0, 0x2

    aput-object v2, v6, v0

    const/4 v0, 0x3

    aput-object v5, v6, v0

    const/4 v0, 0x4

    aput-object v7, v6, v0

    const/4 v0, 0x5

    aput-object v9, v6, v0

    const/4 v0, 0x6

    aput-object v11, v6, v0

    const/4 v0, 0x7

    aput-object v13, v6, v0

    const/16 v0, 0x8

    aput-object v14, v6, v0

    aput-object v12, v6, v8

    .line 90
    sput-object v6, Lcom/umeng/analytics/pro/bi$e;->n:[Lcom/umeng/analytics/pro/bi$e;

    .line 95
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/umeng/analytics/pro/bi$e;->k:Ljava/util/Map;

    .line 98
    const-class v0, Lcom/umeng/analytics/pro/bi$e;

    invoke-static {v0}, Ljava/util/EnumSet;->allOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/EnumSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_af
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/umeng/analytics/pro/bi$e;

    .line 99
    sget-object v2, Lcom/umeng/analytics/pro/bi$e;->k:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/umeng/analytics/pro/bi$e;->b()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_af

    :cond_c5
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ISLjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(S",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 156
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 157
    iput-short p3, p0, Lcom/umeng/analytics/pro/bi$e;->l:S

    .line 158
    iput-object p4, p0, Lcom/umeng/analytics/pro/bi$e;->m:Ljava/lang/String;

    return-void
.end method

.method public static a(I)Lcom/umeng/analytics/pro/bi$e;
    .registers 1

    packed-switch p0, :pswitch_data_24

    const/4 p0, 0x0

    return-object p0

    .line 128
    :pswitch_5
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->j:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    .line 126
    :pswitch_8
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->i:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    .line 124
    :pswitch_b
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->h:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    .line 122
    :pswitch_e
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->g:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    .line 120
    :pswitch_11
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->f:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    .line 118
    :pswitch_14
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->e:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    .line 116
    :pswitch_17
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->d:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    .line 114
    :pswitch_1a
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->c:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    .line 112
    :pswitch_1d
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->b:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    .line 110
    :pswitch_20
    sget-object p0, Lcom/umeng/analytics/pro/bi$e;->a:Lcom/umeng/analytics/pro/bi$e;

    return-object p0

    nop

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static a(Ljava/lang/String;)Lcom/umeng/analytics/pro/bi$e;
    .registers 2

    .line 150
    sget-object v0, Lcom/umeng/analytics/pro/bi$e;->k:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/umeng/analytics/pro/bi$e;

    return-object p0
.end method

.method public static b(I)Lcom/umeng/analytics/pro/bi$e;
    .registers 4

    .line 139
    invoke-static {p0}, Lcom/umeng/analytics/pro/bi$e;->a(I)Lcom/umeng/analytics/pro/bi$e;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 141
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Field "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " doesn\'t exist!"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/umeng/analytics/pro/bi$e;
    .registers 2

    .line 90
    const-class v0, Lcom/umeng/analytics/pro/bi$e;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/umeng/analytics/pro/bi$e;

    return-object p0
.end method

.method public static values()[Lcom/umeng/analytics/pro/bi$e;
    .registers 1

    .line 90
    sget-object v0, Lcom/umeng/analytics/pro/bi$e;->n:[Lcom/umeng/analytics/pro/bi$e;

    invoke-virtual {v0}, [Lcom/umeng/analytics/pro/bi$e;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/umeng/analytics/pro/bi$e;

    return-object v0
.end method


# virtual methods
.method public a()S
    .registers 2

    .line 162
    iget-short v0, p0, Lcom/umeng/analytics/pro/bi$e;->l:S

    return v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    .line 166
    iget-object v0, p0, Lcom/umeng/analytics/pro/bi$e;->m:Ljava/lang/String;

    return-object v0
.end method
