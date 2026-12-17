###### Class com.umeng.analytics.pro.ac (com.umeng.analytics.pro.ac)
.class public Lcom/umeng/analytics/pro/ac;
.super Ljava/lang/Object;
.source "DelayedStartCondition.java"

# interfaces
.implements Lcom/umeng/analytics/pro/aa;


# instance fields
.field private a:J


# direct methods
.method public constructor <init>(J)V
    .registers 3

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-wide p1, p0, Lcom/umeng/analytics/pro/ac;->a:J

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public b()Z
    .registers 2

    .line 18
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/ac;->a()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public c()J
    .registers 3

    .line 23
    iget-wide v0, p0, Lcom/umeng/analytics/pro/ac;->a:J

    return-wide v0
.end method
