###### Class com.umeng.analytics.pro.bp (com.umeng.analytics.pro.bp)
.class public Lcom/umeng/analytics/pro/bp;
.super Lcom/umeng/analytics/pro/bw;
.source "TApplicationException.java"


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x1

.field public static final c:I = 0x2

.field public static final d:I = 0x3

.field public static final e:I = 0x4

.field public static final f:I = 0x5

.field public static final g:I = 0x6

.field public static final h:I = 0x7

.field private static final j:Lcom/umeng/analytics/pro/cu;

.field private static final k:Lcom/umeng/analytics/pro/ck;

.field private static final l:Lcom/umeng/analytics/pro/ck;

.field private static final m:J = 0x1L


# instance fields
.field protected i:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 34
    new-instance v0, Lcom/umeng/analytics/pro/cu;

    const-string v1, "TApplicationException"

    invoke-direct {v0, v1}, Lcom/umeng/analytics/pro/cu;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/umeng/analytics/pro/bp;->j:Lcom/umeng/analytics/pro/cu;

    .line 35
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const/16 v1, 0xb

    const/4 v2, 0x1

    const-string v3, "message"

    invoke-direct {v0, v3, v1, v2}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bp;->k:Lcom/umeng/analytics/pro/ck;

    .line 36
    new-instance v0, Lcom/umeng/analytics/pro/ck;

    const/16 v1, 0x8

    const/4 v2, 0x2

    const-string/jumbo v3, "type"

    invoke-direct {v0, v3, v1, v2}, Lcom/umeng/analytics/pro/ck;-><init>(Ljava/lang/String;BS)V

    sput-object v0, Lcom/umeng/analytics/pro/bp;->l:Lcom/umeng/analytics/pro/ck;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 52
    invoke-direct {p0}, Lcom/umeng/analytics/pro/bw;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput v0, p0, Lcom/umeng/analytics/pro/bp;->i:I

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 56
    invoke-direct {p0}, Lcom/umeng/analytics/pro/bw;-><init>()V

    .line 57
    iput p1, p0, Lcom/umeng/analytics/pro/bp;->i:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 61
    invoke-direct {p0, p2}, Lcom/umeng/analytics/pro/bw;-><init>(Ljava/lang/String;)V

    .line 62
    iput p1, p0, Lcom/umeng/analytics/pro/bp;->i:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 66
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/bw;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lcom/umeng/analytics/pro/bp;->i:I

    return-void
.end method

.method public static a(Lcom/umeng/analytics/pro/cp;)Lcom/umeng/analytics/pro/bp;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 75
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->j()Lcom/umeng/analytics/pro/cu;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 81
    :goto_5
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->l()Lcom/umeng/analytics/pro/ck;

    move-result-object v2

    .line 82
    iget-byte v3, v2, Lcom/umeng/analytics/pro/ck;->b:B

    if-nez v3, :cond_16

    .line 106
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->k()V

    .line 108
    new-instance p0, Lcom/umeng/analytics/pro/bp;

    invoke-direct {p0, v1, v0}, Lcom/umeng/analytics/pro/bp;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 85
    :cond_16
    iget-short v3, v2, Lcom/umeng/analytics/pro/ck;->c:S

    const/4 v4, 0x1

    if-eq v3, v4, :cond_35

    const/4 v4, 0x2

    if-eq v3, v4, :cond_24

    .line 101
    iget-byte v2, v2, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p0, v2}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto :goto_45

    .line 94
    :cond_24
    iget-byte v3, v2, Lcom/umeng/analytics/pro/ck;->b:B

    const/16 v4, 0x8

    if-ne v3, v4, :cond_2f

    .line 95
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->w()I

    move-result v1

    goto :goto_45

    .line 97
    :cond_2f
    iget-byte v2, v2, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p0, v2}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    goto :goto_45

    .line 87
    :cond_35
    iget-byte v3, v2, Lcom/umeng/analytics/pro/ck;->b:B

    const/16 v4, 0xb

    if-ne v3, v4, :cond_40

    .line 88
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->z()Ljava/lang/String;

    move-result-object v0

    goto :goto_45

    .line 90
    :cond_40
    iget-byte v2, v2, Lcom/umeng/analytics/pro/ck;->b:B

    invoke-static {p0, v2}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;B)V

    .line 104
    :goto_45
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->m()V

    goto :goto_5
.end method


# virtual methods
.method public a()I
    .registers 2

    .line 70
    iget v0, p0, Lcom/umeng/analytics/pro/bp;->i:I

    return v0
.end method

.method public b(Lcom/umeng/analytics/pro/cp;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 112
    sget-object v0, Lcom/umeng/analytics/pro/bp;->j:Lcom/umeng/analytics/pro/cu;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/cu;)V

    .line 113
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bp;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 114
    sget-object v0, Lcom/umeng/analytics/pro/bp;->k:Lcom/umeng/analytics/pro/ck;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 115
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/bp;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 118
    :cond_1a
    sget-object v0, Lcom/umeng/analytics/pro/bp;->l:Lcom/umeng/analytics/pro/ck;

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(Lcom/umeng/analytics/pro/ck;)V

    .line 119
    iget v0, p0, Lcom/umeng/analytics/pro/bp;->i:I

    invoke-virtual {p1, v0}, Lcom/umeng/analytics/pro/cp;->a(I)V

    .line 120
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->c()V

    .line 121
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->d()V

    .line 122
    invoke-virtual {p1}, Lcom/umeng/analytics/pro/cp;->b()V

    return-void
.end method
