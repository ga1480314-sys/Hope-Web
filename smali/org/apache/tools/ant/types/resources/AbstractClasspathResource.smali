###### Class org.apache.tools.ant.types.resources.AbstractClasspathResource (org.apache.tools.ant.types.resources.AbstractClasspathResource)
.class public abstract Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;
.super Lorg/apache/tools/ant/types/Resource;
.source "AbstractClasspathResource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;
    }
.end annotation


# instance fields
.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private loader:Lorg/apache/tools/ant/types/Reference;

.field private parentFirst:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    const/4 v0, 0x1

    .line 42
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->parentFirst:Z

    return-void
.end method


# virtual methods
.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 63
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->checkChildrenAllowed()V

    .line 64
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_12

    .line 65
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->classpath:Lorg/apache/tools/ant/types/Path;

    :cond_12
    const/4 v0, 0x0

    .line 67
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->setChecked(Z)V

    .line 68
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method protected declared-synchronized dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Stack<",
            "Ljava/lang/Object;",
            ">;",
            "Lorg/apache/tools/ant/Project;",
            ")V"
        }
    .end annotation

    monitor-enter p0

    .line 242
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->isChecked()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_20

    if-eqz v0, :cond_9

    .line 243
    monitor-exit p0

    return-void

    .line 245
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 246
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/types/Resource;->dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_1e

    .line 248
    :cond_13
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->classpath:Lorg/apache/tools/ant/types/Path;

    if-eqz v0, :cond_1a

    .line 249
    invoke-static {v0, p1, p2}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->pushAndInvokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    :cond_1a
    const/4 p1, 0x1

    .line 251
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->setChecked(Z)V
    :try_end_1e
    .catchall {:try_start_9 .. :try_end_1e} :catchall_20

    .line 253
    :goto_1e
    monitor-exit p0

    return-void

    :catchall_20
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected getClassLoader()Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;
    .registers 5

    .line 206
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->loader:Lorg/apache/tools/ant/types/Reference;

    if-eqz v0, :cond_b

    .line 207
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ClassLoader;

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    const/4 v1, 0x0

    if-nez v0, :cond_5b

    .line 211
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 212
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    const-string v2, "ignore"

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/Path;->concatSystemClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    .line 213
    iget-boolean v2, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->parentFirst:Z

    if-eqz v2, :cond_2c

    .line 214
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v0

    goto :goto_3c

    .line 216
    :cond_2c
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    .line 217
    invoke-virtual {v2}, Lorg/apache/tools/ant/Project;->getCoreLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 218
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    .line 216
    invoke-static {v2, v3, v0, v1}, Lorg/apache/tools/ant/AntClassLoader;->newAntClassLoader(Ljava/lang/ClassLoader;Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Z)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v0

    .line 221
    :goto_3c
    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->loader:Lorg/apache/tools/ant/types/Reference;

    if-nez v2, :cond_48

    const/4 v1, 0x1

    goto :goto_48

    .line 223
    :cond_42
    const-class v0, Lorg/apache/tools/ant/types/resources/JavaResource;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 225
    :cond_48
    :goto_48
    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->loader:Lorg/apache/tools/ant/types/Reference;

    if-eqz v2, :cond_5b

    if-eqz v0, :cond_5b

    .line 226
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->loader:Lorg/apache/tools/ant/types/Reference;

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    .line 229
    :cond_5b
    new-instance v2, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;

    invoke-direct {v2, v0, v1}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;-><init>(Ljava/lang/ClassLoader;Z)V

    return-object v2
.end method

.method public getClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 2

    .line 86
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 87
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getRef()Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0

    .line 89
    :cond_f
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->dieOnCircularReference()V

    .line 90
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->classpath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 172
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getRef()Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    .line 174
    :cond_f
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->dieOnCircularReference()V

    .line 176
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getClassLoader()Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;

    move-result-object v0

    .line 177
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->needsCleanup()Z

    move-result v1

    if-nez v1, :cond_25

    .line 178
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->getLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->openInputStream(Ljava/lang/ClassLoader;)Ljava/io/InputStream;

    move-result-object v0

    goto :goto_33

    .line 179
    :cond_25
    new-instance v1, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$1;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->getLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->openInputStream(Ljava/lang/ClassLoader;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, p0, v2, v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$1;-><init>(Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;Ljava/io/InputStream;Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;)V

    move-object v0, v1

    :goto_33
    return-object v0
.end method

.method public getLoader()Lorg/apache/tools/ant/types/Reference;
    .registers 2

    .line 98
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 99
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getRef()Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getLoader()Lorg/apache/tools/ant/types/Reference;

    move-result-object v0

    return-object v0

    .line 101
    :cond_f
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->dieOnCircularReference()V

    .line 102
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->loader:Lorg/apache/tools/ant/types/Reference;

    return-object v0
.end method

.method protected bridge synthetic getRef()Lorg/apache/tools/ant/types/Resource;
    .registers 2

    .line 39
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getRef()Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;

    move-result-object v0

    return-object v0
.end method

.method protected getRef()Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;
    .registers 2

    .line 257
    const-class v0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getCheckedRef(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;

    return-object v0
.end method

.method public isExists()Z
    .registers 4

    .line 153
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 154
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getRef()Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->isExists()Z

    move-result v0

    return v0

    .line 156
    :cond_f
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->dieOnCircularReference()V

    const/4 v0, 0x0

    .line 157
    :try_start_13
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_1b

    const/4 v2, 0x1

    goto :goto_1c

    :cond_1b
    move v2, v0

    :goto_1c
    if-eqz v1, :cond_21

    .line 159
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_21} :catch_22

    :cond_21
    return v2

    :catch_22
    return v0
.end method

.method protected abstract openInputStream(Ljava/lang/ClassLoader;)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .registers 3

    .line 49
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->checkAttributesAllowed()V

    .line 50
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_a

    .line 51
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->classpath:Lorg/apache/tools/ant/types/Path;

    goto :goto_d

    .line 53
    :cond_a
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_d
    const/4 p1, 0x0

    .line 55
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->setChecked(Z)V

    return-void
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 77
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->checkAttributesAllowed()V

    .line 78
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setLoaderRef(Lorg/apache/tools/ant/types/Reference;)V
    .registers 2

    .line 118
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->checkAttributesAllowed()V

    .line 119
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->loader:Lorg/apache/tools/ant/types/Reference;

    return-void
.end method

.method public setParentFirst(Z)V
    .registers 2

    .line 131
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->parentFirst:Z

    return-void
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 140
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->loader:Lorg/apache/tools/ant/types/Reference;

    if-nez v0, :cond_c

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_c

    .line 143
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/Resource;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 141
    :cond_c
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

###### Class org.apache.tools.ant.types.resources.AbstractClasspathResource.AnonymousClass1 (org.apache.tools.ant.types.resources.AbstractClasspathResource$1)
.class Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$1;
.super Ljava/io/FilterInputStream;
.source "AbstractClasspathResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;->getInputStream()Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;

.field final synthetic val$classLoader:Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;Ljava/io/InputStream;Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;)V
    .registers 4

    .line 179
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$1;->this$0:Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;

    iput-object p3, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$1;->val$classLoader:Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;

    invoke-direct {p0, p2}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$1;->in:Ljava/io/InputStream;

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 183
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$1;->val$classLoader:Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->cleanup()V

    return-void
.end method

.method protected finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 189
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$1;->close()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_7

    .line 191
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_7
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 192
    throw v0
.end method

###### Class org.apache.tools.ant.types.resources.AbstractClasspathResource.ClassLoaderWithFlag (org.apache.tools.ant.types.resources.AbstractClasspathResource$ClassLoaderWithFlag)
.class public Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;
.super Ljava/lang/Object;
.source "AbstractClasspathResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/AbstractClasspathResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClassLoaderWithFlag"
.end annotation


# instance fields
.field private final cleanup:Z

.field private final loader:Ljava/lang/ClassLoader;


# direct methods
.method constructor <init>(Ljava/lang/ClassLoader;Z)V
    .registers 3

    .line 264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 265
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->loader:Ljava/lang/ClassLoader;

    if-eqz p2, :cond_d

    .line 266
    instance-of p1, p1, Lorg/apache/tools/ant/AntClassLoader;

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->cleanup:Z

    return-void
.end method


# virtual methods
.method public cleanup()V
    .registers 2

    .line 278
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->cleanup:Z

    if-eqz v0, :cond_b

    .line 279
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->loader:Ljava/lang/ClassLoader;

    check-cast v0, Lorg/apache/tools/ant/AntClassLoader;

    invoke-virtual {v0}, Lorg/apache/tools/ant/AntClassLoader;->cleanup()V

    :cond_b
    return-void
.end method

.method public getLoader()Ljava/lang/ClassLoader;
    .registers 2

    .line 270
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->loader:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method public needsCleanup()Z
    .registers 2

    .line 274
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/resources/AbstractClasspathResource$ClassLoaderWithFlag;->cleanup:Z

    return v0
.end method
