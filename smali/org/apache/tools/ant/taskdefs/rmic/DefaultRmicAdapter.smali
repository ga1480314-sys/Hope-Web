###### Class org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter (org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter)
.class public abstract Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;
.super Ljava/lang/Object;
.source "DefaultRmicAdapter.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;
    }
.end annotation


# static fields
.field private static final RAND:Ljava/util/Random;

.field public static final RMI_SKEL_SUFFIX:Ljava/lang/String; = "_Skel"

.field public static final RMI_STUB_SUFFIX:Ljava/lang/String; = "_Stub"

.field public static final RMI_TIE_SUFFIX:Ljava/lang/String; = "_Tie"

.field public static final STUB_1_1:Ljava/lang/String; = "-v1.1"

.field public static final STUB_1_2:Ljava/lang/String; = "-v1.2"

.field public static final STUB_COMPAT:Ljava/lang/String; = "-vcompat"

.field public static final STUB_OPTION_1_1:Ljava/lang/String; = "1.1"

.field public static final STUB_OPTION_1_2:Ljava/lang/String; = "1.2"

.field public static final STUB_OPTION_COMPAT:Ljava/lang/String; = "compat"


# instance fields
.field private attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

.field private mapper:Lorg/apache/tools/ant/util/FileNameMapper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->RAND:Ljava/util/Random;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;
    .registers 1

    .line 44
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    return-object p0
.end method

.method static synthetic access$200()Ljava/util/Random;
    .registers 1

    .line 44
    sget-object v0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->RAND:Ljava/util/Random;

    return-object v0
.end method

.method static synthetic lambda$logAndAddFilesToCompile$0(Lorg/apache/tools/ant/types/Commandline;Ljava/lang/String;)V
    .registers 2

    .line 356
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method private verifyArguments(Lorg/apache/tools/ant/types/Commandline;)V
    .registers 6

    const-string v0, "9"

    .line 362
    invoke-static {v0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->isAtLeastJavaVersion(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 363
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->getArguments()[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_e
    if-ge v1, v0, :cond_25

    aget-object v2, p1, v1

    const-string v3, "-Xnew"

    .line 364
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 365
    :cond_1d
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "JDK9 has removed support for -Xnew"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_25
    return-void
.end method


# virtual methods
.method protected addStubVersionOptions()Ljava/lang/String;
    .registers 6

    .line 284
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getStubVersion()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-vcompat"

    if-eqz v0, :cond_3e

    const-string v2, "1.1"

    .line 288
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v0, "-v1.1"

    goto :goto_3f

    :cond_15
    const-string v2, "1.2"

    .line 290
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    const-string v0, "-v1.2"

    goto :goto_3f

    :cond_20
    const-string v2, "compat"

    .line 292
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    move-object v0, v1

    goto :goto_3f

    .line 296
    :cond_2a
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unknown stub option "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;)V

    :cond_3e
    const/4 v0, 0x0

    :goto_3f
    if-nez v0, :cond_52

    .line 302
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    .line 303
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIiop()Z

    move-result v2

    if-nez v2, :cond_52

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    .line 304
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIdl()Z

    move-result v2

    if-nez v2, :cond_52

    goto :goto_53

    :cond_52
    move-object v1, v0

    :goto_53
    return-object v1
.end method

.method protected areIiopAndIdlSupported()Z
    .registers 2

    const-string v0, "11"

    .line 187
    invoke-static {v0}, Lorg/apache/tools/ant/util/JavaEnvUtils;->isAtLeastJavaVersion(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method protected filterJvmCompilerArgs([Ljava/lang/String;)[Ljava/lang/String;
    .registers 10

    .line 330
    array-length v0, p1

    .line 331
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 332
    array-length v0, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    if-ge v3, v0, :cond_36

    aget-object v4, p1, v3

    const-string v5, "-J"

    .line 333
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_30

    .line 334
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Dropping "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " from compiler arguments"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;)V

    goto :goto_33

    .line 336
    :cond_30
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_36
    new-array p1, v2, [Ljava/lang/String;

    .line 339
    invoke-interface {v1, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method public getClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 2

    .line 146
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getCompileClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method protected getCompileClasspath()Lorg/apache/tools/ant/types/Path;
    .registers 4

    .line 154
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    .line 157
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getBase()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Path;->setLocation(Ljava/io/File;)V

    .line 162
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    if-nez v1, :cond_27

    .line 164
    new-instance v1, Lorg/apache/tools/ant/types/Path;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    .line 166
    :cond_27
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIncludeantruntime()Z

    move-result v2

    if-eqz v2, :cond_39

    const-string v2, "last"

    .line 167
    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Path;->concatSystemClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Path;->addExisting(Lorg/apache/tools/ant/types/Path;)V

    goto :goto_42

    :cond_39
    const-string v2, "ignore"

    .line 169
    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Path;->concatSystemClasspath(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Path;->addExisting(Lorg/apache/tools/ant/types/Path;)V

    .line 172
    :goto_42
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIncludejavaruntime()Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 173
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->addJavaRuntime()V

    :cond_4d
    return-object v0
.end method

.method public getMapper()Lorg/apache/tools/ant/util/FileNameMapper;
    .registers 2

    .line 137
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    return-object v0
.end method

.method public getRmic()Lorg/apache/tools/ant/taskdefs/Rmic;
    .registers 2

    .line 91
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    return-object v0
.end method

.method protected getSkelClassSuffix()Ljava/lang/String;
    .registers 2

    const-string v0, "_Skel"

    return-object v0
.end method

.method protected getStubClassSuffix()Ljava/lang/String;
    .registers 2

    const-string v0, "_Stub"

    return-object v0
.end method

.method protected getTieClassSuffix()Ljava/lang/String;
    .registers 2

    const-string v0, "_Tie"

    return-object v0
.end method

.method protected logAndAddFilesToCompile(Lorg/apache/tools/ant/types/Commandline;)V
    .registers 7

    .line 349
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Rmic;->getCompileList()Ljava/util/Vector;

    move-result-object v0

    .line 351
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Compilation "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Commandline;->describeArguments()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v1, v2, v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    .line 354
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_2e

    const-string v2, "File"

    goto :goto_30

    :cond_2e
    const-string v2, "Files"

    :goto_30
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to be compiled:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 356
    invoke-virtual {v0}, Ljava/util/Vector;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/types/Commandline;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->peek(Ljava/util/function/Consumer;)Ljava/util/stream/Stream;

    move-result-object p1

    const-string v0, "    "

    .line 357
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 358
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v0, p1, v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    return-void
.end method

.method protected preprocessCompilerArgs([Ljava/lang/String;)[Ljava/lang/String;
    .registers 2

    return-object p1
.end method

.method public setRmic(Lorg/apache/tools/ant/taskdefs/Rmic;)V
    .registers 3

    .line 82
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    .line 83
    new-instance p1, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;-><init>(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$1;)V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    return-void
.end method

.method protected setupRmicCommand()Lorg/apache/tools/ant/types/Commandline;
    .registers 2

    const/4 v0, 0x0

    .line 195
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->setupRmicCommand([Ljava/lang/String;)Lorg/apache/tools/ant/types/Commandline;

    move-result-object v0

    return-object v0
.end method

.method protected setupRmicCommand([Ljava/lang/String;)Lorg/apache/tools/ant/types/Commandline;
    .registers 7

    .line 205
    new-instance v0, Lorg/apache/tools/ant/types/Commandline;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Commandline;-><init>()V

    if-eqz p1, :cond_17

    .line 208
    array-length v1, p1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_17

    aget-object v3, p1, v2

    .line 209
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 213
    :cond_17
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getCompileClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object p1

    .line 215
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    const-string v2, "-d"

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 216
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->getOutputDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setFile(Ljava/io/File;)V

    .line 218
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getExtdirs()Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    if-eqz v1, :cond_4f

    .line 219
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    const-string v2, "-extdirs"

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 220
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->getExtdirs()Lorg/apache/tools/ant/types/Path;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setPath(Lorg/apache/tools/ant/types/Path;)V

    .line 223
    :cond_4f
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    const-string v2, "-classpath"

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 224
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setPath(Lorg/apache/tools/ant/types/Path;)V

    .line 225
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->addStubVersionOptions()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_6c

    .line 228
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 232
    :cond_6c
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getSourceBase()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_7d

    .line 233
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    const-string v1, "-keepgenerated"

    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 236
    :cond_7d
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIiop()Z

    move-result p1

    const/4 v1, 0x2

    if-eqz p1, :cond_d4

    .line 237
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->areIiopAndIdlSupported()Z

    move-result p1

    if-eqz p1, :cond_cc

    .line 240
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    const-string v2, "IIOP has been turned on."

    invoke-virtual {p1, v2, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    .line 241
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    const-string v2, "-iiop"

    invoke-virtual {p1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 242
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIiopopts()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d4

    .line 243
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IIOP Options: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIiopopts()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    .line 245
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIiopopts()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    goto :goto_d4

    .line 238
    :cond_cc
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "this rmic implementation doesn\'t support the -iiop switch"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 249
    :cond_d4
    :goto_d4
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIdl()Z

    move-result p1

    if-eqz p1, :cond_12a

    .line 250
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->areIiopAndIdlSupported()Z

    move-result p1

    if-eqz p1, :cond_122

    .line 253
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    const-string v2, "-idl"

    invoke-virtual {p1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 254
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    const-string v2, "IDL has been turned on."

    invoke-virtual {p1, v2, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    .line 255
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIdlopts()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_12a

    .line 256
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIdlopts()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 257
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IDL Options: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIdlopts()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    goto :goto_12a

    .line 251
    :cond_122
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "this rmic implementation doesn\'t support the -idl switch"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 262
    :cond_12a
    :goto_12a
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getDebug()Z

    move-result p1

    if-eqz p1, :cond_13b

    .line 263
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p1

    const-string v1, "-g"

    invoke-virtual {p1, v1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    .line 266
    :cond_13b
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->attributes:Lorg/apache/tools/ant/taskdefs/Rmic;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getCurrentCompilerArgs()[Ljava/lang/String;

    move-result-object p1

    .line 267
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->preprocessCompilerArgs([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 268
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Commandline;->addArguments([Ljava/lang/String;)V

    .line 270
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->verifyArguments(Lorg/apache/tools/ant/types/Commandline;)V

    .line 272
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->logAndAddFilesToCompile(Lorg/apache/tools/ant/types/Commandline;)V

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter.AnonymousClass1 (org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter$1)
.class synthetic Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$1;
.super Ljava/lang/Object;
.source "DefaultRmicAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter.RmicFileNameMapper (org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter$RmicFileNameMapper)
.class Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;
.super Ljava/lang/Object;
.source "DefaultRmicAdapter.java"

# interfaces
.implements Lorg/apache/tools/ant/util/FileNameMapper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RmicFileNameMapper"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)V
    .registers 2

    .line 386
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$1;)V
    .registers 3

    .line 386
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;-><init>(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)V

    return-void
.end method


# virtual methods
.method public mapFileName(Ljava/lang/String;)[Ljava/lang/String;
    .registers 16

    const-string v0, "Unable to verify class "

    const/4 v1, 0x0

    if-eqz p1, :cond_270

    const-string v2, ".class"

    .line 404
    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_270

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 405
    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getStubClassSuffix()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_270

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 406
    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getSkelClassSuffix()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_270

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 407
    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getTieClassSuffix()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_66

    goto/16 :goto_270

    .line 413
    :cond_66
    invoke-static {p1, v2}, Lorg/apache/tools/ant/util/StringUtils;->removeSuffix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 415
    sget-char v4, Ljava/io/File;->separatorChar:C

    const/16 v5, 0x2e

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    .line 416
    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {v6}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object v6

    invoke-virtual {v6}, Lorg/apache/tools/ant/taskdefs/Rmic;->getVerify()Z

    move-result v6

    if-eqz v6, :cond_8b

    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 417
    invoke-static {v6}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object v6

    invoke-virtual {v6, v4}, Lorg/apache/tools/ant/taskdefs/Rmic;->isValidRmiRemote(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8b

    return-object v1

    :cond_8b
    const/4 v1, 0x1

    new-array v6, v1, [Ljava/lang/String;

    .line 429
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v7, ".tmp."

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$200()Ljava/util/Random;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Random;->nextLong()J

    move-result-wide v7

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v7, 0x0

    aput-object p1, v6, v7

    .line 431
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIiop()Z

    move-result p1

    const/4 v8, 0x2

    if-nez p1, :cond_13a

    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIdl()Z

    move-result p1

    if-nez p1, :cond_13a

    .line 433
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getStubVersion()Ljava/lang/String;

    move-result-object p1

    const-string v0, "1.2"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_fc

    new-array v6, v1, [Ljava/lang/String;

    .line 434
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 435
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getStubClassSuffix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v6, v7

    goto/16 :goto_26f

    :cond_fc
    new-array v6, v8, [Ljava/lang/String;

    .line 438
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 439
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getStubClassSuffix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v6, v7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 440
    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getSkelClassSuffix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v6, v1

    goto/16 :goto_26f

    .line 443
    :cond_13a
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Rmic;->getIdl()Z

    move-result p1

    if-nez p1, :cond_26f

    .line 444
    sget-char p1, Ljava/io/File;->separatorChar:C

    invoke-virtual {v3, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    const-string v9, ""

    const/4 v10, -0x1

    if-ne p1, v10, :cond_154

    move p1, v7

    move-object v11, v9

    goto :goto_159

    :cond_154
    add-int/2addr p1, v1

    .line 457
    invoke-virtual {v3, v7, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    .line 460
    :goto_159
    invoke-virtual {v3, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 463
    :try_start_15d
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object v3

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->getLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 465
    invoke-virtual {v3}, Ljava/lang/Class;->isInterface()Z

    move-result v12
    :try_end_16f
    .catch Ljava/lang/ClassNotFoundException; {:try_start_15d .. :try_end_16f} :catch_253
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_15d .. :try_end_16f} :catch_236
    .catchall {:try_start_15d .. :try_end_16f} :catchall_210

    const-string v13, "_"

    if-eqz v12, :cond_19d

    :try_start_173
    new-array v3, v1, [Ljava/lang/String;

    .line 467
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 468
    invoke-virtual {v5}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getStubClassSuffix()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v7

    move-object v6, v3

    goto/16 :goto_26f

    .line 476
    :cond_19d
    iget-object v12, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {v12}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object v12

    invoke-virtual {v12, v3}, Lorg/apache/tools/ant/taskdefs/Rmic;->getRemoteInterface(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v3

    .line 477
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 480
    invoke-virtual {v3, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v12

    if-ne v12, v10, :cond_1b3

    move v12, v7

    goto :goto_1be

    :cond_1b3
    add-int/2addr v12, v1

    .line 487
    invoke-virtual {v3, v7, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 488
    sget-char v10, Ljava/io/File;->separatorChar:C

    invoke-virtual {v9, v5, v10}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    :goto_1be
    new-array v5, v8, [Ljava/lang/String;

    .line 491
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v8, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 492
    invoke-virtual {v8}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getTieClassSuffix()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 494
    invoke-virtual {v3, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    .line 495
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->getStubClassSuffix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v1
    :try_end_20e
    .catch Ljava/lang/ClassNotFoundException; {:try_start_173 .. :try_end_20e} :catch_253
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_173 .. :try_end_20e} :catch_236
    .catchall {:try_start_173 .. :try_end_20e} :catchall_210

    move-object v6, v5

    goto :goto_26f

    :catchall_210
    move-exception p1

    .line 506
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ". Loading caused Exception: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 508
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 506
    invoke-virtual {v2, p1, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    goto :goto_26f

    .line 503
    :catch_236
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ". It is not defined."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    goto :goto_26f

    .line 499
    :catch_253
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$RmicFileNameMapper;->this$0:Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->access$100(Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;)Lorg/apache/tools/ant/taskdefs/Rmic;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ". It could not be found."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Lorg/apache/tools/ant/taskdefs/Rmic;->log(Ljava/lang/String;I)V

    :cond_26f
    :goto_26f
    return-object v6

    :cond_270
    :goto_270
    return-object v1
.end method

.method public setFrom(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public setTo(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.rmic.DefaultRmicAdapter$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/Commandline;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/Commandline;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/Commandline;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/Commandline;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/rmic/DefaultRmicAdapter;->lambda$logAndAddFilesToCompile$0(Lorg/apache/tools/ant/types/Commandline;Ljava/lang/String;)V

    return-void
.end method
