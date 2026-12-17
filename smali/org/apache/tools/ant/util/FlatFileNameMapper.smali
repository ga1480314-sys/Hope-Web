###### Class org.apache.tools.ant.util.FlatFileNameMapper (org.apache.tools.ant.util.FlatFileNameMapper)
.class public Lorg/apache/tools/ant/util/FlatFileNameMapper;
.super Ljava/lang/Object;
.source "FlatFileNameMapper.java"

# interfaces
.implements Lorg/apache/tools/ant/util/FileNameMapper;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public mapFileName(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_14

    :cond_4
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 58
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    move-object p1, v0

    :goto_14
    return-object p1
.end method

.method public setFrom(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public setTo(Ljava/lang/String;)V
    .registers 2

    return-void
.end method
