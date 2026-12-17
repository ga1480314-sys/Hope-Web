###### Class com.umeng.analytics.pro.cu (com.umeng.analytics.pro.cu)
.class public final Lcom/umeng/analytics/pro/cu;
.super Ljava/lang/Object;
.source "TStruct.java"


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, ""

    .line 28
    invoke-direct {p0, v0}, Lcom/umeng/analytics/pro/cu;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/umeng/analytics/pro/cu;->a:Ljava/lang/String;

    return-void
.end method
