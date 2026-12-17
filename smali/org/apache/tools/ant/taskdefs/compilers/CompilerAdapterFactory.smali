###### Class org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory (org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory)
.class public final Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;
.super Ljava/lang/Object;
.source "CompilerAdapterFactory.java"


# static fields
.field private static final CLASSIC_JDK_COMPILERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final COMPILER_CLASSIC:Ljava/lang/String; = "classic"

.field public static final COMPILER_EXTJAVAC:Ljava/lang/String; = "extJavac"

.field public static final COMPILER_EXTJAVAC_CLASSNAME:Ljava/lang/String;

.field public static final COMPILER_GCJ:Ljava/lang/String; = "gcj"

.field public static final COMPILER_JAVAC_10_PLUS:Ljava/lang/String; = "javac10+"

.field public static final COMPILER_JAVAC_1_1:Ljava/lang/String; = "javac1.1"

.field public static final COMPILER_JAVAC_1_2:Ljava/lang/String; = "javac1.2"

.field public static final COMPILER_JAVAC_1_3:Ljava/lang/String; = "javac1.3"

.field public static final COMPILER_JAVAC_1_4:Ljava/lang/String; = "javac1.4"

.field public static final COMPILER_JAVAC_1_5:Ljava/lang/String; = "javac1.5"

.field public static final COMPILER_JAVAC_1_6:Ljava/lang/String; = "javac1.6"

.field public static final COMPILER_JAVAC_1_7:Ljava/lang/String; = "javac1.7"

.field public static final COMPILER_JAVAC_1_8:Ljava/lang/String; = "javac1.8"

.field public static final COMPILER_JAVAC_9:Ljava/lang/String; = "javac9"

.field public static final COMPILER_JAVAC_9_ALIAS:Ljava/lang/String; = "javac1.9"

.field public static final COMPILER_JIKES:Ljava/lang/String; = "jikes"

.field public static final COMPILER_JVC:Ljava/lang/String; = "jvc"

.field public static final COMPILER_JVC_ALIAS:Ljava/lang/String; = "microsoft"

.field public static final COMPILER_KJC:Ljava/lang/String; = "kjc"

.field public static final COMPILER_MODERN:Ljava/lang/String; = "modern"

.field public static final COMPILER_MODERN_CLASSNAME:Ljava/lang/String;

.field public static final COMPILER_SYMANTEC:Ljava/lang/String; = "symantec"

.field public static final COMPILER_SYMANTEC_ALIAS:Ljava/lang/String; = "sj"

.field private static final FORKED_JDK_COMPILERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final JDK_COMPILERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final JDK_COMPILER_NICKNAMES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MODERN_COMPILER:Ljava/lang/String; = "com.sun.tools.javac.Main"

.field private static final MODERN_JDK_COMPILERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$oZW16v9rTa6UcKX8WG8T_p1OKII(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 25

    .line 63
    const-class v0, Lorg/apache/tools/ant/taskdefs/compilers/Javac13;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->COMPILER_MODERN_CLASSNAME:Ljava/lang/String;

    .line 64
    const-class v1, Lorg/apache/tools/ant/taskdefs/compilers/JavacExternal;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->COMPILER_EXTJAVAC_CLASSNAME:Ljava/lang/String;

    const/16 v2, 0x10

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "javac1.1"

    aput-object v4, v2, v3

    const/4 v5, 0x1

    const-string v6, "javac1.2"

    aput-object v6, v2, v5

    const/4 v7, 0x2

    const-string v8, "javac1.3"

    aput-object v8, v2, v7

    const/4 v9, 0x3

    const-string v10, "javac1.4"

    aput-object v10, v2, v9

    const/4 v11, 0x4

    const-string v12, "javac1.5"

    aput-object v12, v2, v11

    const/4 v13, 0x5

    const-string v14, "javac1.6"

    aput-object v14, v2, v13

    const/4 v15, 0x6

    const-string v16, "javac1.7"

    aput-object v16, v2, v15

    const/16 v17, 0x7

    const-string v18, "javac1.8"

    aput-object v18, v2, v17

    const/16 v19, 0x8

    const-string v20, "javac1.9"

    aput-object v20, v2, v19

    const/16 v21, 0x9

    const-string v22, "javac9"

    aput-object v22, v2, v21

    const-string v23, "javac10+"

    const/16 v15, 0xa

    aput-object v23, v2, v15

    const/16 v23, 0xb

    const-string v24, "classic"

    aput-object v24, v2, v23

    const/16 v23, 0xc

    const-string v24, "modern"

    aput-object v24, v2, v23

    const/16 v23, 0xd

    const-string v24, "extJavac"

    aput-object v24, v2, v23

    const/16 v23, 0xe

    aput-object v0, v2, v23

    const/16 v23, 0xf

    aput-object v1, v2, v23

    .line 66
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    sput-object v2, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->JDK_COMPILERS:Ljava/util/List;

    new-array v2, v7, [Ljava/lang/String;

    aput-object v24, v2, v3

    aput-object v1, v2, v5

    .line 85
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    sput-object v2, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->FORKED_JDK_COMPILERS:Ljava/util/List;

    new-array v2, v13, [Ljava/lang/String;

    const-string v23, "classic"

    aput-object v23, v2, v3

    const-string v23, "modern"

    aput-object v23, v2, v5

    aput-object v24, v2, v7

    aput-object v0, v2, v9

    aput-object v1, v2, v11

    .line 90
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->JDK_COMPILER_NICKNAMES:Ljava/util/List;

    .line 98
    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->CLASSIC_JDK_COMPILERS:Ljava/util/List;

    new-array v1, v15, [Ljava/lang/String;

    aput-object v8, v1, v3

    aput-object v10, v1, v5

    aput-object v12, v1, v7

    aput-object v14, v1, v9

    aput-object v16, v1, v11

    aput-object v18, v1, v13

    const/4 v2, 0x6

    aput-object v20, v1, v2

    aput-object v22, v1, v17

    const-string v2, "javac10+"

    aput-object v2, v1, v19

    aput-object v0, v1, v21

    .line 103
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->MODERN_JDK_COMPILERS:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static containsIgnoreCase(Ljava/util/List;Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    if-eqz p1, :cond_16

    .line 314
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method private static doesModernCompilerExist()Z
    .registers 3

    const-string v0, "com.sun.tools.javac.Main"

    const/4 v1, 0x1

    .line 229
    :try_start_3
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_6
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_6} :catch_7

    return v1

    .line 233
    :catch_7
    :try_start_7
    const-class v2, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 235
    invoke-virtual {v2, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_12
    .catch Ljava/lang/ClassNotFoundException; {:try_start_7 .. :try_end_12} :catch_13

    return v1

    :catch_13
    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method public static getCompiler(Ljava/lang/String;Lorg/apache/tools/ant/Task;)Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 147
    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->getCompiler(Ljava/lang/String;Lorg/apache/tools/ant/Task;Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;

    move-result-object p0

    return-object p0
.end method

.method public static getCompiler(Ljava/lang/String;Lorg/apache/tools/ant/Task;Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "jikes"

    .line 180
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 181
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Jikes;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Jikes;-><init>()V

    return-object p0

    .line 183
    :cond_e
    invoke-static {p0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->isForkedJavac(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 184
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/JavacExternal;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/JavacExternal;-><init>()V

    return-object p0

    :cond_1a
    const-string v0, "classic"

    .line 186
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "modern"

    const/4 v2, 0x1

    if-nez v0, :cond_2b

    .line 187
    invoke-static {p0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->isClassicJdkCompiler(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    :cond_2b
    const-string p0, "This version of java does not support the classic compiler; upgrading to modern"

    .line 188
    invoke-virtual {p1, p0, v2}, Lorg/apache/tools/ant/Task;->log(Ljava/lang/String;I)V

    move-object p0, v1

    .line 193
    :cond_31
    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_95

    .line 194
    invoke-static {p0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->isModernJdkCompiler(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e

    goto :goto_95

    :cond_3e
    const-string v0, "jvc"

    .line 204
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8f

    const-string v0, "microsoft"

    .line 205
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4f

    goto :goto_8f

    :cond_4f
    const-string v0, "kjc"

    .line 208
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 209
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Kjc;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Kjc;-><init>()V

    return-object p0

    :cond_5d
    const-string v0, "gcj"

    .line 211
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 212
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Gcj;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Gcj;-><init>()V

    return-object p0

    :cond_6b
    const-string v0, "sj"

    .line 214
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_89

    const-string v0, "symantec"

    .line 215
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7c

    goto :goto_89

    .line 220
    :cond_7c
    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object p1

    .line 218
    invoke-static {p0, p1}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->resolveClassName(Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;

    move-result-object p0

    return-object p0

    .line 216
    :cond_89
    :goto_89
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Sj;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Sj;-><init>()V

    return-object p0

    .line 206
    :cond_8f
    :goto_8f
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Jvc;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Jvc;-><init>()V

    return-object p0

    .line 196
    :cond_95
    :goto_95
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->doesModernCompilerExist()Z

    move-result p0

    if-eqz p0, :cond_a1

    .line 197
    new-instance p0, Lorg/apache/tools/ant/taskdefs/compilers/Javac13;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/compilers/Javac13;-><init>()V

    return-object p0

    .line 199
    :cond_a1
    new-instance p0, Lorg/apache/tools/ant/BuildException;

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string v0, "com.sun.tools.javac.Main"

    aput-object v0, p1, p2

    .line 201
    invoke-static {}, Lorg/apache/tools/ant/util/JavaEnvUtils;->getJavaHome()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v2

    const-string p2, "Unable to find a javac compiler;\n%s is not on the classpath.\nPerhaps JAVA_HOME does not point to the JDK.\nIt is currently set to \"%s\""

    invoke-direct {p0, p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public static isClassicJdkCompiler(Ljava/lang/String;)Z
    .registers 2

    .line 300
    sget-object v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->CLASSIC_JDK_COMPILERS:Ljava/util/List;

    invoke-static {v0, p0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->containsIgnoreCase(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isForkedJavac(Ljava/lang/String;)Z
    .registers 2

    .line 270
    sget-object v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->FORKED_JDK_COMPILERS:Ljava/util/List;

    invoke-static {v0, p0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->containsIgnoreCase(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isJdkCompiler(Ljava/lang/String;)Z
    .registers 2

    .line 280
    sget-object v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->JDK_COMPILERS:Ljava/util/List;

    invoke-static {v0, p0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->containsIgnoreCase(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isJdkCompilerNickname(Ljava/lang/String;)Z
    .registers 2

    .line 290
    sget-object v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->JDK_COMPILER_NICKNAMES:Ljava/util/List;

    invoke-static {v0, p0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->containsIgnoreCase(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isModernJdkCompiler(Ljava/lang/String;)Z
    .registers 2

    .line 310
    sget-object v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->MODERN_JDK_COMPILERS:Ljava/util/List;

    invoke-static {v0, p0}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->containsIgnoreCase(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static resolveClassName(Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    if-eqz p1, :cond_3

    goto :goto_9

    .line 259
    :cond_3
    const-class p1, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    :goto_9
    const-class v0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;

    .line 257
    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapter;

    return-object p0
.end method

###### Class org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.compilers.CompilerAdapterFactory$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/compilers/CompilerAdapterFactory;->$r8$lambda$oZW16v9rTa6UcKX8WG8T_p1OKII(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
