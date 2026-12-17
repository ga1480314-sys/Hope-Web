###### Class org.apache.tools.ant.types.resources.ContentTransformingResource (org.apache.tools.ant.types.resources.ContentTransformingResource)
.class public abstract Lorg/apache/tools/ant/types/resources/ContentTransformingResource;
.super Lorg/apache/tools/ant/types/resources/ResourceDecorator;
.source "ContentTransformingResource.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x2000


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ResourceDecorator;-><init>()V

    return-void
.end method

.method protected constructor <init>(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/resources/ResourceDecorator;-><init>(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method


# virtual methods
.method public as(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 115
    const-class v0, Lorg/apache/tools/ant/types/resources/Appendable;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 116
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->isAppendSupported()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 117
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    const-class v2, Lorg/apache/tools/ant/types/resources/Appendable;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/Appendable;

    if-eqz v0, :cond_27

    .line 119
    new-instance v1, Lorg/apache/tools/ant/types/resources/ContentTransformingResource$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/types/resources/ContentTransformingResource;Lorg/apache/tools/ant/types/resources/Appendable;)V

    invoke-virtual {p1, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_27
    return-object v1

    .line 127
    :cond_28
    const-class v0, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_31

    goto :goto_39

    .line 128
    :cond_31
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    :goto_39
    return-object v1
.end method

.method public getInputStream()Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 88
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->wrapStream(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v0

    :cond_e
    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 105
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->wrapStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object v0

    :cond_e
    return-object v0
.end method

.method public getSize()J
    .registers 7

    .line 59
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->isExists()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 60
    :try_start_6
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_a} :catch_2b

    const/16 v1, 0x2000

    :try_start_c
    new-array v2, v1, [B

    const/4 v3, 0x0

    move v4, v3

    .line 64
    :goto_10
    invoke-virtual {v0, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v5
    :try_end_14
    .catchall {:try_start_c .. :try_end_14} :catchall_1f

    if-lez v5, :cond_18

    add-int/2addr v4, v5

    goto :goto_10

    :cond_18
    int-to-long v1, v4

    if-eqz v0, :cond_1e

    .line 68
    :try_start_1b
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_2b

    :cond_1e
    return-wide v1

    :catchall_1f
    move-exception v1

    if-eqz v0, :cond_2a

    .line 60
    :try_start_22
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_26

    goto :goto_2a

    :catchall_26
    move-exception v0

    :try_start_27
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2a
    :goto_2a
    throw v1
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2b} :catch_2b

    :catch_2b
    move-exception v0

    .line 69
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "caught exception while reading "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_45
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected isAppendSupported()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$as$0$org-apache-tools-ant-types-resources-ContentTransformingResource(Lorg/apache/tools/ant/types/resources/Appendable;)Ljava/io/OutputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-interface {p1}, Lorg/apache/tools/ant/types/resources/Appendable;->getAppendOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    goto :goto_c

    .line 121
    :cond_8
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->wrapStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object p1

    :goto_c
    return-object p1
.end method

.method protected abstract wrapStream(Ljava/io/InputStream;)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract wrapStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.apache.tools.ant.types.resources.ContentTransformingResource$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.resources.ContentTransformingResource$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/resources/ContentTransformingResource$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/tools/ant/types/resources/Appendable;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/resources/ContentTransformingResource;

.field public final synthetic f$1:Lorg/apache/tools/ant/types/resources/Appendable;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/ContentTransformingResource;Lorg/apache/tools/ant/types/resources/Appendable;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ContentTransformingResource$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/resources/ContentTransformingResource;

    iput-object p2, p0, Lorg/apache/tools/ant/types/resources/ContentTransformingResource$$ExternalSyntheticLambda0;->f$1:Lorg/apache/tools/ant/types/resources/Appendable;

    return-void
.end method


# virtual methods
.method public final getAppendOutputStream()Ljava/io/OutputStream;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ContentTransformingResource$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/resources/ContentTransformingResource;

    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/ContentTransformingResource$$ExternalSyntheticLambda0;->f$1:Lorg/apache/tools/ant/types/resources/Appendable;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/ContentTransformingResource;->lambda$as$0$org-apache-tools-ant-types-resources-ContentTransformingResource(Lorg/apache/tools/ant/types/resources/Appendable;)Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method
