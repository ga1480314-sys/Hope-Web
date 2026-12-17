###### Class com.umeng.analytics.pro.cn (com.umeng.analytics.pro.cn)
.class public final Lcom/umeng/analytics/pro/cn;
.super Ljava/lang/Object;
.source "TMessage.java"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:B

.field public final c:I


# direct methods
.method public constructor <init>()V
    .registers 3

    const-string v0, ""

    const/4 v1, 0x0

    .line 28
    invoke-direct {p0, v0, v1, v1}, Lcom/umeng/analytics/pro/cn;-><init>(Ljava/lang/String;BI)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;BI)V
    .registers 4

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/umeng/analytics/pro/cn;->a:Ljava/lang/String;

    .line 33
    iput-byte p2, p0, Lcom/umeng/analytics/pro/cn;->b:B

    .line 34
    iput p3, p0, Lcom/umeng/analytics/pro/cn;->c:I

    return-void
.end method


# virtual methods
.method public a(Lcom/umeng/analytics/pro/cn;)Z
    .registers 4

    .line 55
    iget-object v0, p0, Lcom/umeng/analytics/pro/cn;->a:Ljava/lang/String;

    iget-object v1, p1, Lcom/umeng/analytics/pro/cn;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-byte v0, p0, Lcom/umeng/analytics/pro/cn;->b:B

    iget-byte v1, p1, Lcom/umeng/analytics/pro/cn;->b:B

    if-ne v0, v1, :cond_18

    iget v0, p0, Lcom/umeng/analytics/pro/cn;->c:I

    iget p1, p1, Lcom/umeng/analytics/pro/cn;->c:I

    if-ne v0, p1, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 48
    instance-of v0, p1, Lcom/umeng/analytics/pro/cn;

    if-eqz v0, :cond_b

    .line 49
    check-cast p1, Lcom/umeng/analytics/pro/cn;

    invoke-virtual {p0, p1}, Lcom/umeng/analytics/pro/cn;->a(Lcom/umeng/analytics/pro/cn;)Z

    move-result p1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<TMessage name:\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/umeng/analytics/pro/cn;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Lcom/umeng/analytics/pro/cn;->b:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " seqid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/umeng/analytics/pro/cn;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
