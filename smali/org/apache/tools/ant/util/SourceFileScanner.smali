###### Class org.apache.tools.ant.util.SourceFileScanner (org.apache.tools.ant.util.SourceFileScanner)
.class public Lorg/apache/tools/ant/util/SourceFileScanner;
.super Ljava/lang/Object;
.source "SourceFileScanner.java"

# interfaces
.implements Lorg/apache/tools/ant/types/ResourceFactory;


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field private destDir:Ljava/io/File;

.field protected task:Lorg/apache/tools/ant/Task;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/util/SourceFileScanner;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/Task;)V
    .registers 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lorg/apache/tools/ant/util/SourceFileScanner;->task:Lorg/apache/tools/ant/Task;

    return-void
.end method

.method static synthetic lambda$restrict$1(I)[Lorg/apache/tools/ant/types/Resource;
    .registers 1

    .line 100
    new-array p0, p0, [Lorg/apache/tools/ant/types/Resource;

    return-object p0
.end method

.method static synthetic lambda$restrict$2(I)[Ljava/lang/String;
    .registers 1

    .line 107
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$restrictAsFiles$3(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 147
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$restrictAsFiles$4(I)[Ljava/io/File;
    .registers 1

    .line 147
    new-array p0, p0, [Ljava/io/File;

    return-object p0
.end method


# virtual methods
.method public getResource(Ljava/lang/String;)Lorg/apache/tools/ant/types/Resource;
    .registers 4

    .line 159
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    iget-object v1, p0, Lorg/apache/tools/ant/util/SourceFileScanner;->destDir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method synthetic lambda$restrict$0$org-apache-tools-ant-util-SourceFileScanner(Ljava/io/File;Ljava/lang/String;)Lorg/apache/tools/ant/util/SourceFileScanner$1;
    .registers 4

    .line 95
    new-instance v0, Lorg/apache/tools/ant/util/SourceFileScanner$1;

    invoke-direct {v0, p0, p1, p2, p2}, Lorg/apache/tools/ant/util/SourceFileScanner$1;-><init>(Lorg/apache/tools/ant/util/SourceFileScanner;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public restrict([Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/util/FileNameMapper;)[Ljava/lang/String;
    .registers 13

    .line 69
    sget-object v0, Lorg/apache/tools/ant/util/SourceFileScanner;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    .line 70
    invoke-virtual {v0}, Lorg/apache/tools/ant/util/FileUtils;->getFileTimestampGranularity()J

    move-result-wide v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 69
    invoke-virtual/range {v1 .. v7}, Lorg/apache/tools/ant/util/SourceFileScanner;->restrict([Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/util/FileNameMapper;J)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public restrict([Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/util/FileNameMapper;J)[Ljava/lang/String;
    .registers 13

    .line 92
    iput-object p3, p0, Lorg/apache/tools/ant/util/SourceFileScanner;->destDir:Ljava/io/File;

    .line 95
    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/util/SourceFileScanner;Ljava/io/File;)V

    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda1;-><init>()V

    .line 100
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, [Lorg/apache/tools/ant/types/Resource;

    .line 104
    iget-object v0, p0, Lorg/apache/tools/ant/util/SourceFileScanner;->task:Lorg/apache/tools/ant/Task;

    move-object v2, p4

    move-object v3, p0

    move-wide v4, p5

    .line 105
    invoke-static/range {v0 .. v5}, Lorg/apache/tools/ant/util/ResourceUtils;->selectOutOfDateSources(Lorg/apache/tools/ant/ProjectComponent;[Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/util/FileNameMapper;Lorg/apache/tools/ant/types/ResourceFactory;J)[Lorg/apache/tools/ant/types/Resource;

    move-result-object p1

    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy$$ExternalSyntheticLambda0;-><init>()V

    .line 107
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method public restrictAsFiles([Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/util/FileNameMapper;)[Ljava/io/File;
    .registers 13

    .line 124
    sget-object v0, Lorg/apache/tools/ant/util/SourceFileScanner;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    .line 125
    invoke-virtual {v0}, Lorg/apache/tools/ant/util/FileUtils;->getFileTimestampGranularity()J

    move-result-wide v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 124
    invoke-virtual/range {v1 .. v7}, Lorg/apache/tools/ant/util/SourceFileScanner;->restrictAsFiles([Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/util/FileNameMapper;J)[Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public restrictAsFiles([Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/util/FileNameMapper;J)[Ljava/io/File;
    .registers 7

    .line 146
    invoke-virtual/range {p0 .. p6}, Lorg/apache/tools/ant/util/SourceFileScanner;->restrict([Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/util/FileNameMapper;J)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda3;

    invoke-direct {p3, p2}, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda3;-><init>(Ljava/io/File;)V

    .line 147
    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda4;

    invoke-direct {p2}, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/io/File;

    return-object p1
.end method

###### Class org.apache.tools.ant.util.SourceFileScanner.AnonymousClass1 (org.apache.tools.ant.util.SourceFileScanner$1)
.class Lorg/apache/tools/ant/util/SourceFileScanner$1;
.super Lorg/apache/tools/ant/types/resources/FileResource;
.source "SourceFileScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/util/SourceFileScanner;->restrict([Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/util/FileNameMapper;J)[Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/util/SourceFileScanner;

.field final synthetic val$f:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/util/SourceFileScanner;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 95
    iput-object p1, p0, Lorg/apache/tools/ant/util/SourceFileScanner$1;->this$0:Lorg/apache/tools/ant/util/SourceFileScanner;

    iput-object p4, p0, Lorg/apache/tools/ant/util/SourceFileScanner$1;->val$f:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 98
    iget-object v0, p0, Lorg/apache/tools/ant/util/SourceFileScanner$1;->val$f:Ljava/lang/String;

    return-object v0
.end method

###### Class org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda0 (org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/SourceFileScanner;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/SourceFileScanner;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/util/SourceFileScanner;

    iput-object p2, p0, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/util/SourceFileScanner;

    iget-object v1, p0, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/util/SourceFileScanner;->lambda$restrict$0$org-apache-tools-ant-util-SourceFileScanner(Ljava/io/File;Ljava/lang/String;)Lorg/apache/tools/ant/util/SourceFileScanner$1;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda1 (org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/util/SourceFileScanner;->lambda$restrict$1(I)[Lorg/apache/tools/ant/types/Resource;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda2 (org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/util/SourceFileScanner;->lambda$restrict$2(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda3 (org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda3;->f$0:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda3;->f$0:Ljava/io/File;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/util/SourceFileScanner;->lambda$restrictAsFiles$3(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda4 (org.apache.tools.ant.util.SourceFileScanner$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/util/SourceFileScanner$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/util/SourceFileScanner;->lambda$restrictAsFiles$4(I)[Ljava/io/File;

    move-result-object p1

    return-object p1
.end method
