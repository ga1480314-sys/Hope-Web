###### Class org.apache.tools.ant.util.ClasspathUtils (org.apache.tools.ant.util.ClasspathUtils)
.class public Lorg/apache/tools/ant/util/ClasspathUtils;
.super Ljava/lang/Object;
.source "ClasspathUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;
    }
.end annotation


# static fields
.field public static final REUSE_LOADER_REF:Ljava/lang/String; = "ant.reuse.loader"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 298
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/Project;)Z
    .registers 1

    .line 73
    invoke-static {p0}, Lorg/apache/tools/ant/util/ClasspathUtils;->isMagicPropertySet(Lorg/apache/tools/ant/Project;)Z

    move-result p0

    return p0
.end method

.method public static getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Ljava/lang/String;)Ljava/lang/ClassLoader;
    .registers 4

    const/4 v0, 0x0

    .line 133
    invoke-static {p0, p1, p2, v0}, Lorg/apache/tools/ant/util/ClasspathUtils;->getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Ljava/lang/String;Z)Ljava/lang/ClassLoader;

    move-result-object p0

    return-object p0
.end method

.method public static getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Ljava/lang/String;Z)Ljava/lang/ClassLoader;
    .registers 5

    .line 153
    invoke-static {p0}, Lorg/apache/tools/ant/util/ClasspathUtils;->isMagicPropertySet(Lorg/apache/tools/ant/Project;)Z

    move-result v0

    invoke-static {p0, p1, p2, p3, v0}, Lorg/apache/tools/ant/util/ClasspathUtils;->getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Ljava/lang/String;ZZ)Ljava/lang/ClassLoader;

    move-result-object p0

    return-object p0
.end method

.method public static getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Ljava/lang/String;ZZ)Ljava/lang/ClassLoader;
    .registers 7

    if-eqz p2, :cond_20

    if-eqz p4, :cond_20

    .line 179
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 180
    instance-of v1, v0, Ljava/lang/ClassLoader;

    if-eqz v1, :cond_f

    goto :goto_1d

    .line 181
    :cond_f
    new-instance p0, Lorg/apache/tools/ant/BuildException;

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p3, 0x0

    aput-object p2, p1, p3

    const-string p2, "The specified loader id %s does not reference a class loader"

    invoke-direct {p0, p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 185
    :cond_1d
    :goto_1d
    check-cast v0, Ljava/lang/ClassLoader;

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    if-nez v0, :cond_2e

    .line 188
    invoke-static {p0, p1, p3}, Lorg/apache/tools/ant/util/ClasspathUtils;->getUniqueClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Z)Ljava/lang/ClassLoader;

    move-result-object v0

    if-eqz p2, :cond_2e

    if-eqz p4, :cond_2e

    .line 190
    invoke-virtual {p0, p2, v0}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2e
    return-object v0
.end method

.method public static getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Reference;)Ljava/lang/ClassLoader;
    .registers 3

    const/4 v0, 0x0

    .line 91
    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/util/ClasspathUtils;->getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Reference;Z)Ljava/lang/ClassLoader;

    move-result-object p0

    return-object p0
.end method

.method public static getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Reference;Z)Ljava/lang/ClassLoader;
    .registers 6

    .line 110
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 112
    instance-of v1, v0, Lorg/apache/tools/ant/types/Path;

    if-eqz v1, :cond_22

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ant.loader."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 118
    check-cast v0, Lorg/apache/tools/ant/types/Path;

    invoke-static {p0, v0, p1, p2}, Lorg/apache/tools/ant/util/ClasspathUtils;->getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Ljava/lang/String;Z)Ljava/lang/ClassLoader;

    move-result-object p0

    return-object p0

    .line 113
    :cond_22
    new-instance p0, Lorg/apache/tools/ant/BuildException;

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "The specified classpathref %s does not reference a Path."

    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public static getDelegate(Lorg/apache/tools/ant/ProjectComponent;)Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;
    .registers 2

    .line 287
    new-instance v0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;-><init>(Lorg/apache/tools/ant/ProjectComponent;)V

    return-object v0
.end method

.method public static getUniqueClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Z)Ljava/lang/ClassLoader;
    .registers 3

    .line 211
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object p0

    if-eqz p2, :cond_d

    const/4 p1, 0x0

    .line 213
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/AntClassLoader;->setParentFirst(Z)V

    .line 214
    invoke-virtual {p0}, Lorg/apache/tools/ant/AntClassLoader;->addJavaLibraries()V

    :cond_d
    return-object p0
.end method

.method private static isMagicPropertySet(Lorg/apache/tools/ant/Project;)Z
    .registers 2

    const-string v0, "ant.reuse.loader"

    .line 295
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public static newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .registers 3

    .line 231
    const-class v0, Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const-string v0, "Could not instantiate "

    const-string v1, "Abstract class "

    const/4 v2, 0x1

    .line 254
    :try_start_5
    invoke-static {p0, v2, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 255
    invoke-virtual {p1}, Ljava/lang/Class;->getModifiers()I

    move-result v3

    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v3

    if-nez v3, :cond_36

    const/4 v1, 0x0

    new-array v3, v1, [Ljava/lang/Class;

    .line 258
    invoke-virtual {p1, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 259
    invoke-virtual {p2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27

    return-object p1

    .line 260
    :cond_27
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v3, "Class of unexpected Type: %s expected : %s"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p0, v4, v1

    aput-object p2, v4, v2

    invoke-direct {p1, v3, v4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 256
    :cond_36
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_49
    .catch Ljava/lang/ClassNotFoundException; {:try_start_5 .. :try_end_49} :catch_9d
    .catch Ljava/lang/InstantiationException; {:try_start_5 .. :try_end_49} :catch_83
    .catch Ljava/lang/IllegalAccessException; {:try_start_5 .. :try_end_49} :catch_69
    .catch Ljava/lang/NoSuchMethodException; {:try_start_5 .. :try_end_49} :catch_67
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_5 .. :try_end_49} :catch_65
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_49} :catch_49

    :catch_49
    move-exception p1

    .line 274
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " could not be loaded because of an invalid dependency."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_65
    move-exception p1

    goto :goto_6a

    :catch_67
    move-exception p1

    goto :goto_6a

    :catch_69
    move-exception p1

    .line 271
    :goto_6a
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ". Specified class should have a public constructor."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_83
    move-exception p1

    .line 268
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ". Specified class should have a no argument constructor."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_9d
    move-exception p1

    .line 266
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Class not found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class org.apache.tools.ant.util.ClasspathUtils.Delegate (org.apache.tools.ant.util.ClasspathUtils$Delegate)
.class public Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;
.super Ljava/lang/Object;
.source "ClasspathUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/util/ClasspathUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Delegate"
.end annotation


# instance fields
.field private className:Ljava/lang/String;

.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private classpathId:Ljava/lang/String;

.field private final component:Lorg/apache/tools/ant/ProjectComponent;

.field private loaderId:Ljava/lang/String;

.field private reverseLoader:Z


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/ProjectComponent;)V
    .registers 3

    .line 331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 325
    iput-boolean v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->reverseLoader:Z

    .line 332
    iput-object p1, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->component:Lorg/apache/tools/ant/ProjectComponent;

    return-void
.end method

.method private getContextProject()Lorg/apache/tools/ant/Project;
    .registers 2

    .line 431
    iget-object v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->component:Lorg/apache/tools/ant/ProjectComponent;

    invoke-virtual {v0}, Lorg/apache/tools/ant/ProjectComponent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 359
    iget-object v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_11

    .line 360
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    iget-object v1, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->component:Lorg/apache/tools/ant/ProjectComponent;

    invoke-virtual {v1}, Lorg/apache/tools/ant/ProjectComponent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 362
    :cond_11
    iget-object v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public getClassLoadId()Ljava/lang/String;
    .registers 3

    .line 439
    iget-object v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->loaderId:Ljava/lang/String;

    if-nez v0, :cond_19

    iget-object v1, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpathId:Ljava/lang/String;

    if-eqz v1, :cond_19

    .line 440
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ant.loader."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpathId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_19
    return-object v0
.end method

.method public getClassLoader()Ljava/lang/ClassLoader;
    .registers 6

    .line 423
    invoke-direct {p0}, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->getContextProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->getClassLoadId()Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->reverseLoader:Z

    iget-object v4, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->loaderId:Ljava/lang/String;

    if-nez v4, :cond_1d

    .line 424
    invoke-direct {p0}, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->getContextProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-static {v4}, Lorg/apache/tools/ant/util/ClasspathUtils;->access$000(Lorg/apache/tools/ant/Project;)Z

    move-result v4

    if-eqz v4, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v4, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 v4, 0x1

    .line 423
    :goto_1e
    invoke-static {v0, v1, v2, v3, v4}, Lorg/apache/tools/ant/util/ClasspathUtils;->getClassLoaderForPath(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/types/Path;Ljava/lang/String;ZZ)Ljava/lang/ClassLoader;

    move-result-object v0

    return-object v0
.end method

.method public getClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 2

    .line 461
    iget-object v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public isReverseLoader()Z
    .registers 2

    .line 469
    iget-boolean v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->reverseLoader:Z

    return v0
.end method

.method public newInstance()Ljava/lang/Object;
    .registers 3

    .line 453
    iget-object v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->className:Ljava/lang/String;

    invoke-virtual {p0}, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public setClassname(Ljava/lang/String;)V
    .registers 2

    .line 374
    iput-object p1, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->className:Ljava/lang/String;

    return-void
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .registers 3

    .line 343
    iget-object v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_7

    .line 344
    iput-object p1, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpath:Lorg/apache/tools/ant/types/Path;

    goto :goto_a

    .line 346
    :cond_7
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_a
    return-void
.end method

.method public setClasspathref(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 386
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->classpathId:Ljava/lang/String;

    .line 387
    invoke-virtual {p0}, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setLoaderRef(Lorg/apache/tools/ant/types/Reference;)V
    .registers 2

    .line 414
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->loaderId:Ljava/lang/String;

    return-void
.end method

.method public setReverseLoader(Z)V
    .registers 2

    .line 406
    iput-boolean p1, p0, Lorg/apache/tools/ant/util/ClasspathUtils$Delegate;->reverseLoader:Z

    return-void
.end method
