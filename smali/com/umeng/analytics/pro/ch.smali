###### Class com.umeng.analytics.pro.ch (com.umeng.analytics.pro.ch)
.class public Lcom/umeng/analytics/pro/ch;
.super Lcom/umeng/analytics/pro/cd;
.source "StructMetaData.java"


# instance fields
.field public final a:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/umeng/analytics/pro/bq;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(BLjava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B",
            "Ljava/lang/Class<",
            "+",
            "Lcom/umeng/analytics/pro/bq;",
            ">;)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/cd;-><init>(B)V

    .line 30
    iput-object p2, p0, Lcom/umeng/analytics/pro/ch;->a:Ljava/lang/Class;

    return-void
.end method
