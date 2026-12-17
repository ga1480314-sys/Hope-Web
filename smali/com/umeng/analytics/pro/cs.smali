###### Class com.umeng.analytics.pro.cs (com.umeng.analytics.pro.cs)
.class public Lcom/umeng/analytics/pro/cs;
.super Ljava/lang/Object;
.source "TProtocolUtil.java"


# static fields
.field private static a:I = 0x7fffffff


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a([BLcom/umeng/analytics/pro/cr;)Lcom/umeng/analytics/pro/cr;
    .registers 4

    const/4 v0, 0x0

    .line 171
    aget-byte v0, p0, v0

    const/16 v1, 0x10

    if-le v0, v1, :cond_d

    .line 172
    new-instance p0, Lcom/umeng/analytics/pro/cj$a;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/cj$a;-><init>()V

    return-object p0

    .line 185
    :cond_d
    array-length v0, p0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1d

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_1d

    .line 186
    new-instance p0, Lcom/umeng/analytics/pro/cj$a;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/cj$a;-><init>()V

    return-object p0

    :cond_1d
    return-object p1
.end method

.method public static a(I)V
    .registers 1

    .line 49
    sput p0, Lcom/umeng/analytics/pro/cs;->a:I

    return-void
.end method

.method public static a(Lcom/umeng/analytics/pro/cp;B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    .line 60
    sget v0, Lcom/umeng/analytics/pro/cs;->a:I

    invoke-static {p0, p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;BI)V

    return-void
.end method

.method public static a(Lcom/umeng/analytics/pro/cp;BI)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/analytics/pro/bw;
        }
    .end annotation

    if-lez p2, :cond_86

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_8e

    :pswitch_6
    goto/16 :goto_85

    .line 136
    :pswitch_8
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->p()Lcom/umeng/analytics/pro/cl;

    move-result-object p1

    .line 137
    :goto_c
    iget v1, p1, Lcom/umeng/analytics/pro/cl;->b:I

    if-ge v0, v1, :cond_1a

    .line 138
    iget-byte v1, p1, Lcom/umeng/analytics/pro/cl;->a:B

    add-int/lit8 v2, p2, -0x1

    invoke-static {p0, v1, v2}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;BI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 140
    :cond_1a
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->q()V

    goto/16 :goto_85

    .line 128
    :pswitch_1f
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->r()Lcom/umeng/analytics/pro/ct;

    move-result-object p1

    .line 129
    :goto_23
    iget v1, p1, Lcom/umeng/analytics/pro/ct;->b:I

    if-ge v0, v1, :cond_31

    .line 130
    iget-byte v1, p1, Lcom/umeng/analytics/pro/ct;->a:B

    add-int/lit8 v2, p2, -0x1

    invoke-static {p0, v1, v2}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;BI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    .line 132
    :cond_31
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->s()V

    goto :goto_85

    .line 119
    :pswitch_35
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->n()Lcom/umeng/analytics/pro/cm;

    move-result-object p1

    .line 120
    :goto_39
    iget v1, p1, Lcom/umeng/analytics/pro/cm;->c:I

    if-ge v0, v1, :cond_4c

    .line 121
    iget-byte v1, p1, Lcom/umeng/analytics/pro/cm;->a:B

    add-int/lit8 v2, p2, -0x1

    invoke-static {p0, v1, v2}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;BI)V

    .line 122
    iget-byte v1, p1, Lcom/umeng/analytics/pro/cm;->b:B

    invoke-static {p0, v1, v2}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;BI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 124
    :cond_4c
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->o()V

    goto :goto_85

    .line 106
    :pswitch_50
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->j()Lcom/umeng/analytics/pro/cu;

    .line 108
    :goto_53
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->l()Lcom/umeng/analytics/pro/ck;

    move-result-object p1

    .line 109
    iget-byte v0, p1, Lcom/umeng/analytics/pro/ck;->b:B

    if-nez v0, :cond_5f

    .line 115
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->k()V

    goto :goto_85

    .line 112
    :cond_5f
    iget-byte p1, p1, Lcom/umeng/analytics/pro/ck;->b:B

    add-int/lit8 v0, p2, -0x1

    invoke-static {p0, p1, v0}, Lcom/umeng/analytics/pro/cs;->a(Lcom/umeng/analytics/pro/cp;BI)V

    .line 113
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->m()V

    goto :goto_53

    .line 102
    :pswitch_6a
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->A()Ljava/nio/ByteBuffer;

    goto :goto_85

    .line 94
    :pswitch_6e
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->x()J

    goto :goto_85

    .line 90
    :pswitch_72
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->w()I

    goto :goto_85

    .line 86
    :pswitch_76
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->v()S

    goto :goto_85

    .line 98
    :pswitch_7a
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->y()D

    goto :goto_85

    .line 82
    :pswitch_7e
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->u()B

    goto :goto_85

    .line 78
    :pswitch_82
    invoke-virtual {p0}, Lcom/umeng/analytics/pro/cp;->t()Z

    :goto_85
    return-void

    .line 74
    :cond_86
    new-instance p0, Lcom/umeng/analytics/pro/bw;

    const-string p1, "Maximum skip depth exceeded"

    invoke-direct {p0, p1}, Lcom/umeng/analytics/pro/bw;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_8e
    .packed-switch 0x2
        :pswitch_82
        :pswitch_7e
        :pswitch_7a
        :pswitch_6
        :pswitch_76
        :pswitch_6
        :pswitch_72
        :pswitch_6
        :pswitch_6e
        :pswitch_6a
        :pswitch_50
        :pswitch_35
        :pswitch_1f
        :pswitch_8
    .end packed-switch
.end method
