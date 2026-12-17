###### Class com.umeng.analytics.pro.bs (com.umeng.analytics.pro.bs)
.class public Lcom/umeng/analytics/pro/bs;
.super Ljava/io/ByteArrayOutputStream;
.source "TByteArrayOutputStream.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a()[B
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/umeng/analytics/pro/bs;->buf:[B

    return-object v0
.end method

.method public b()I
    .registers 2

    .line 43
    iget v0, p0, Lcom/umeng/analytics/pro/bs;->count:I

    return v0
.end method
