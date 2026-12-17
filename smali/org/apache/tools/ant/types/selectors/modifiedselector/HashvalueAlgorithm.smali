###### Class org.apache.tools.ant.types.selectors.modifiedselector.HashvalueAlgorithm (org.apache.tools.ant.types.selectors.modifiedselector.HashvalueAlgorithm)
.class public Lorg/apache/tools/ant/types/selectors/modifiedselector/HashvalueAlgorithm;
.super Ljava/lang/Object;
.source "HashvalueAlgorithm.java"

# interfaces
.implements Lorg/apache/tools/ant/types/selectors/modifiedselector/Algorithm;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue(Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 56
    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 59
    :cond_8
    :try_start_8
    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_d} :catch_27

    .line 60
    :try_start_d
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->readFully(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    .line 61
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_1d

    .line 62
    :try_start_19
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_1c} :catch_27

    return-object p1

    :catchall_1d
    move-exception p1

    .line 59
    :try_start_1e
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_26

    :catchall_22
    move-exception v0

    :try_start_23
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_26
    throw p1
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_27} :catch_27

    :catch_27
    return-object v1
.end method

.method public isValid()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "HashvalueAlgorithm"

    return-object v0
.end method
