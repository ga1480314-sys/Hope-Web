###### Class org.apache.tools.ant.types.selectors.modifiedselector.LastModifiedAlgorithm (org.apache.tools.ant.types.selectors.modifiedselector.LastModifiedAlgorithm)
.class public Lorg/apache/tools/ant/types/selectors/modifiedselector/LastModifiedAlgorithm;
.super Ljava/lang/Object;
.source "LastModifiedAlgorithm.java"

# interfaces
.implements Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .line 46
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_c

    const/4 p1, 0x0

    return-object p1

    .line 51
    :cond_c
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public isValid()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
