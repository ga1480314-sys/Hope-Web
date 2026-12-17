###### Class org.apache.tools.ant.types.resources.MultiRootFileSet (org.apache.tools.ant.types.resources.MultiRootFileSet)
.class public Lorg/apache/tools/ant/types/resources/MultiRootFileSet;
.super Lorg/apache/tools/ant/types/AbstractFileSet;
.source "MultiRootFileSet.java"

# interfaces
.implements Lorg/apache/tools/ant/types/ResourceCollection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;,
        Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;
    }
.end annotation


# instance fields
.field private baseDirs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private cache:Z

.field private type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

.field private union:Lorg/apache/tools/ant/types/resources/Union;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Lorg/apache/tools/ant/types/AbstractFileSet;-><init>()V

    .line 41
    sget-object v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->file:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    const/4 v0, 0x1

    .line 42
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->cache:Z

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->baseDirs:Ljava/util/List;

    return-void
.end method

.method private getRef()Lorg/apache/tools/ant/types/resources/MultiRootFileSet;
    .registers 2

    .line 171
    const-class v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->getCheckedRef(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;

    return-object v0
.end method

.method private declared-synchronized merge()Lorg/apache/tools/ant/types/resources/Union;
    .registers 3

    monitor-enter p0

    .line 175
    :try_start_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->cache:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->union:Lorg/apache/tools/ant/types/resources/Union;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_1b

    if-eqz v0, :cond_b

    .line 176
    monitor-exit p0

    return-object v0

    .line 178
    :cond_b
    :try_start_b
    new-instance v0, Lorg/apache/tools/ant/types/resources/Union;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Union;-><init>()V

    .line 179
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->setup(Lorg/apache/tools/ant/types/resources/Union;)V

    .line 180
    iget-boolean v1, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->cache:Z

    if-eqz v1, :cond_19

    .line 181
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->union:Lorg/apache/tools/ant/types/resources/Union;
    :try_end_19
    .catchall {:try_start_b .. :try_end_19} :catchall_1b

    .line 183
    :cond_19
    monitor-exit p0

    return-object v0

    :catchall_1b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private setup(Lorg/apache/tools/ant/types/resources/Union;)V
    .registers 7

    .line 187
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->baseDirs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 188
    new-instance v2, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;

    iget-object v3, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    const/4 v4, 0x0

    invoke-direct {v2, p0, v3, v1, v4}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;-><init>(Lorg/apache/tools/ant/types/resources/MultiRootFileSet;Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;Ljava/io/File;Lorg/apache/tools/ant/types/resources/MultiRootFileSet$1;)V

    invoke-virtual {p1, v2}, Lorg/apache/tools/ant/types/resources/Union;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    goto :goto_6

    :cond_1e
    return-void
.end method


# virtual methods
.method public addConfiguredBaseDir(Lorg/apache/tools/ant/types/resources/FileResource;)V
    .registers 3

    .line 94
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->isReference()Z

    move-result v0

    if-nez v0, :cond_10

    .line 97
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->baseDirs:Ljava/util/List;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/FileResource;->getFile()Ljava/io/File;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 95
    :cond_10
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public clone()Ljava/lang/Object;
    .registers 4

    .line 115
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 116
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->getRef()Lorg/apache/tools/ant/types/resources/MultiRootFileSet;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 118
    :cond_f
    invoke-super {p0}, Lorg/apache/tools/ant/types/AbstractFileSet;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;

    .line 119
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->baseDirs:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->baseDirs:Ljava/util/List;

    const/4 v1, 0x0

    .line 120
    iput-object v1, v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->union:Lorg/apache/tools/ant/types/resources/Union;

    return-object v0
.end method

.method public isFilesystemOnly()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    .line 130
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 131
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->getRef()Lorg/apache/tools/ant/types/resources/MultiRootFileSet;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 133
    :cond_f
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->merge()Lorg/apache/tools/ant/types/resources/Union;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Union;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public setBaseDirs(Ljava/lang/String;)V
    .registers 7

    .line 79
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->isReference()Z

    move-result v0

    if-nez v0, :cond_2b

    if-eqz p1, :cond_2a

    .line 82
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, ","

    .line 83
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_16
    if-ge v1, v0, :cond_2a

    aget-object v2, p1, v1

    .line 84
    iget-object v3, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->baseDirs:Ljava/util/List;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-virtual {v4, v2}, Lorg/apache/tools/ant/Project;->resolveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_2a
    return-void

    .line 80
    :cond_2b
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public declared-synchronized setCache(Z)V
    .registers 3

    monitor-enter p0

    .line 68
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->isReference()Z

    move-result v0

    if-nez v0, :cond_b

    .line 71
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->cache:Z
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_10

    .line 72
    monitor-exit p0

    return-void

    .line 69
    :cond_b
    :try_start_b
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_10

    :catchall_10
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setDir(Ljava/io/File;)V
    .registers 4

    .line 48
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->getDataTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " doesn\'t support the dir attribute"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 102
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->baseDirs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 105
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/AbstractFileSet;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 103
    :cond_c
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setType(Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;)V
    .registers 3

    .line 57
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->isReference()Z

    move-result v0

    if-nez v0, :cond_9

    .line 60
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    return-void

    .line 58
    :cond_9
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public size()I
    .registers 2

    .line 142
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 143
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->getRef()Lorg/apache/tools/ant/types/resources/MultiRootFileSet;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->size()I

    move-result v0

    return v0

    .line 145
    :cond_f
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->merge()Lorg/apache/tools/ant/types/resources/Union;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Union;->size()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 164
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 165
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->getRef()Lorg/apache/tools/ant/types/resources/MultiRootFileSet;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 167
    :cond_f
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet;->merge()Lorg/apache/tools/ant/types/resources/Union;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Union;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.types.resources.MultiRootFileSet.AnonymousClass1 (org.apache.tools.ant.types.resources.MultiRootFileSet$1)
.class synthetic Lorg/apache/tools/ant/types/resources/MultiRootFileSet$1;
.super Ljava/lang/Object;
.source "MultiRootFileSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/MultiRootFileSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.tools.ant.types.resources.MultiRootFileSet.SetType (org.apache.tools.ant.types.resources.MultiRootFileSet$SetType)
.class public final enum Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;
.super Ljava/lang/Enum;
.source "MultiRootFileSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/MultiRootFileSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SetType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

.field public static final enum both:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

.field public static final enum dir:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

.field public static final enum file:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;


# direct methods
.method private static synthetic $values()[Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    const/4 v1, 0x0

    .line 195
    sget-object v2, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->file:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->dir:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->both:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 196
    new-instance v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    const-string v1, "file"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->file:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    new-instance v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    const-string v1, "dir"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->dir:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    new-instance v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    const-string v1, "both"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->both:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    .line 195
    invoke-static {}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->$values()[Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->$VALUES:[Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;
    .registers 2

    .line 195
    const-class v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    return-object p0
.end method

.method public static values()[Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;
    .registers 1

    .line 195
    sget-object v0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->$VALUES:[Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    invoke-virtual {v0}, [Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    return-object v0
.end method

###### Class org.apache.tools.ant.types.resources.MultiRootFileSet.Worker (org.apache.tools.ant.types.resources.MultiRootFileSet$Worker)
.class Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;
.super Lorg/apache/tools/ant/types/AbstractFileSet;
.source "MultiRootFileSet.java"

# interfaces
.implements Lorg/apache/tools/ant/types/ResourceCollection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/MultiRootFileSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Worker"
.end annotation


# instance fields
.field private final type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/types/resources/MultiRootFileSet;Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;Ljava/io/File;)V
    .registers 4

    .line 205
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/AbstractFileSet;-><init>(Lorg/apache/tools/ant/types/AbstractFileSet;)V

    .line 206
    iput-object p2, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    .line 207
    invoke-virtual {p0, p3}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->setDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/MultiRootFileSet;Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;Ljava/io/File;Lorg/apache/tools/ant/types/resources/MultiRootFileSet$1;)V
    .registers 5

    .line 199
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;-><init>(Lorg/apache/tools/ant/types/resources/MultiRootFileSet;Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public isFilesystemOnly()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    .line 217
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->getDirectoryScanner()Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v0

    .line 218
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    sget-object v2, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->file:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    if-ne v1, v2, :cond_f

    .line 219
    invoke-virtual {v0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v1

    goto :goto_13

    .line 220
    :cond_f
    invoke-virtual {v0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedDirectories()[Ljava/lang/String;

    move-result-object v1

    .line 221
    :goto_13
    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    sget-object v3, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->both:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    if-ne v2, v3, :cond_2d

    .line 222
    invoke-virtual {v0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v0

    .line 223
    array-length v2, v1

    array-length v3, v0

    add-int/2addr v2, v3

    new-array v2, v2, [Ljava/lang/String;

    .line 224
    array-length v3, v1

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 225
    array-length v1, v1

    array-length v3, v0

    invoke-static {v0, v4, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v2

    .line 228
    :cond_2d
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->getDir(Lorg/apache/tools/ant/Project;)Ljava/io/File;

    move-result-object v3

    invoke-direct {v0, v2, v3, v1}, Lorg/apache/tools/ant/types/resources/FileResourceIterator;-><init>(Lorg/apache/tools/ant/Project;Ljava/io/File;[Ljava/lang/String;)V

    return-object v0
.end method

.method public size()I
    .registers 5

    .line 234
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->getDirectoryScanner()Lorg/apache/tools/ant/DirectoryScanner;

    move-result-object v0

    .line 235
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    sget-object v2, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->file:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    if-ne v1, v2, :cond_f

    .line 236
    invoke-virtual {v0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFilesCount()I

    move-result v1

    goto :goto_13

    .line 237
    :cond_f
    invoke-virtual {v0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedDirsCount()I

    move-result v1

    .line 238
    :goto_13
    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$Worker;->type:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    sget-object v3, Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;->both:Lorg/apache/tools/ant/types/resources/MultiRootFileSet$SetType;

    if-ne v2, v3, :cond_1e

    .line 239
    invoke-virtual {v0}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFilesCount()I

    move-result v0

    add-int/2addr v1, v0

    :cond_1e
    return v1
.end method
