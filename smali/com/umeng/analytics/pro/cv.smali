###### Class com.umeng.analytics.pro.cv (com.umeng.analytics.pro.cv)
.class public final Lcom/umeng/analytics/pro/cv;
.super Lcom/umeng/analytics/pro/cj;
.source "TTupleProtocol.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/analytics/pro/cv$a;
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/umeng/analytics/pro/dd;)V
    .registers 2

    .line 40
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/cj;-><init>(Lcom/umeng/analytics/pro/dd;)V

    return-void
.end method

.method public static a([B)Ljava/util/BitSet;
    .registers 6

    .line 71
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    const/4 v1, 0x0

    .line 72
    :goto_6
    array-length v2, p0

    mul-int/lit8 v2, v2, 0x8

    if-ge v1, v2, :cond_1f

    .line 73
    array-length v2, p0

    div-int/lit8 v3, v1, 0x8

    sub-int/2addr v2, v3

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget-byte v2, p0, v2

    rem-int/lit8 v4, v1, 0x8

    shl-int/2addr v3, v4

    and-int/2addr v2, v3

    if-lez v2, :cond_1c

    .line 74
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1f
    return-object v0
.end method

.method public static b(Ljava/util/BitSet;I)[B
    .registers 8

    int-to-double v0, p1

    const-wide/high16 v2, 0x4020000000000000L    # 8.0

    div-double/2addr v0, v2

    .line 92
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    new-array v0, p1, [B

    const/4 v1, 0x0

    .line 93
    :goto_c
    invoke-virtual {p0}, Ljava/util/BitSet;->length()I

    move-result v2

    if-ge v1, v2, :cond_2a

    .line 94
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 95
    div-int/lit8 v2, v1, 0x8

    sub-int v2, p1, v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget-byte v4, v0, v2

    rem-int/lit8 v5, v1, 0x8

    shl-int/2addr v3, v5

    or-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_2a
    return-object v0
.end method


# virtual methods
.method public D()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/umeng/analytics/pro/cx;",
            ">;"
        }
    .end annotation

    .line 46
    const-class v0, Lcom/umeng/analytics/pro/da;

    return-object v0
.end method

.method public a(Ljava/util/BitSet;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 50
    invoke-static {p1, p2}, Lcom/umeng/analytics/pro/cv;->b(Ljava/util/BitSet;I)[B

    move-result-object p1

    .line 51
    array-length p2, p1

    const/4 v0, 0x0

    :goto_6
    if-ge v0, p2, :cond_10

    aget-byte v1, p1, v0

    .line 52
    invoke-virtual {p0, v1}, Lcom/umeng/analytics/pro/cv;->a(B)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_10
    return-void
.end method

.method public b(I)Ljava/util/BitSet;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    int-to-double v0, p1

    const-wide/high16 v2, 0x4020000000000000L    # 8.0

    div-double/2addr v0, v2

    .line 57
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    .line 58
    new-array v0, p1, [B

    const/4 v1, 0x0

    :goto_c
    if-ge v1, p1, :cond_17

    .line 60
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cv;->u()B

    move-result v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 62
    :cond_17
    invoke-static {v0}, Lcom/umeng/analytics/pro/cv;->a([B)Ljava/util/BitSet;

    move-result-object p1

    return-object p1
.end method

###### Class com.umeng.analytics.pro.cv.a (com.umeng.analytics.pro.cv$a)
.class public Lcom/umeng/analytics/pro/cv$a;
.super Ljava/lang/Object;
.source "TTupleProtocol.java"

# interfaces
.implements Lcom/umeng/analytics/pro/cr;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/analytics/pro/cv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/umeng/analytics/pro/dd;)Lcom/umeng/analytics/pro/cp;
    .registers 3

    .line 35
    new-instance v0, Lcom/umeng/analytics/pro/cv;

    invoke-direct {v0, p1}, Lcom/umeng/analytics/pro/cv;-><init>(Lcom/umeng/analytics/pro/dd;)V

    return-object v0
.end method
