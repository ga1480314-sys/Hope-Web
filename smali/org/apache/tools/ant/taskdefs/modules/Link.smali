###### Class org.apache.tools.ant.taskdefs.modules.Link (org.apache.tools.ant.taskdefs.modules.Link)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link;
.super Lorg/apache/tools/ant/Task;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;,
        Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;
    }
.end annotation


# static fields
.field private static final INVALID_LAUNCHER_STRING:Ljava/lang/String; = "Launcher command must take the form name=module or name=module/mainclass"


# instance fields
.field private bindServices:Z

.field private checkDuplicateLegal:Z

.field private compression:Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;

.field private compressionLevel:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

.field private debug:Z

.field private endianness:Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;

.field private final excludedFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final excludedResources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;",
            ">;"
        }
    .end annotation
.end field

.field private ignoreSigning:Z

.field private includeHeaders:Z

.field private includeManPages:Z

.field private includeNativeCommands:Z

.field private final launchers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;",
            ">;"
        }
    .end annotation
.end field

.field private final locales:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;",
            ">;"
        }
    .end annotation
.end field

.field private modulePath:Lorg/apache/tools/ant/types/Path;

.field private final modules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;",
            ">;"
        }
    .end annotation
.end field

.field private final observableModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;",
            ">;"
        }
    .end annotation
.end field

.field private final ordering:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;",
            ">;"
        }
    .end annotation
.end field

.field private outputDir:Ljava/io/File;

.field private final releaseInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;",
            ">;"
        }
    .end annotation
.end field

.field private verboseLevel:Lorg/apache/tools/ant/types/LogLevel;

.field private vmType:Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 236
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 249
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modules:Ljava/util/List;

    .line 252
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->observableModules:Ljava/util/List;

    .line 258
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->launchers:Ljava/util/List;

    .line 264
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->locales:Ljava/util/List;

    .line 267
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->ordering:Ljava/util/List;

    .line 270
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedFiles:Ljava/util/List;

    .line 275
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedResources:Ljava/util/List;

    const/4 v0, 0x1

    .line 291
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeHeaders:Z

    .line 294
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeManPages:Z

    .line 297
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeNativeCommands:Z

    .line 300
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->debug:Z

    .line 338
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->releaseInfo:Ljava/util/List;

    return-void
.end method

.method private buildJlinkArgs()Ljava/util/Collection;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2025
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "--output"

    .line 2027
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2028
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const-string v1, "--module-path"

    .line 2030
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2031
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modulePath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Path;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const-string v1, "--add-modules"

    .line 2033
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2034
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    const-string v2, ","

    .line 2035
    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v3

    .line 2034
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2037
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->observableModules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6d

    const-string v1, "--limit-modules"

    .line 2038
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2039
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->observableModules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda6;

    invoke-direct {v3}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 2040
    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v3

    .line 2039
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2043
    :cond_6d
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->locales:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a0

    .line 2044
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "--include-locales="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->locales:Ljava/util/List;

    .line 2045
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda7;

    invoke-direct {v4}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 2046
    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v4

    .line 2045
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2044
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2049
    :cond_a0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->launchers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_bf

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;

    const-string v4, "--launcher"

    .line 2050
    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2051
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_a6

    .line 2054
    :cond_bf
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->ordering:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f2

    .line 2055
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "--order-resources="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->ordering:Ljava/util/List;

    .line 2056
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda8;

    invoke-direct {v4}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda8;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 2057
    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v4

    .line 2056
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2055
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2059
    :cond_f2
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedFiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_125

    .line 2060
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "--exclude-files="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedFiles:Ljava/util/List;

    .line 2061
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda8;

    invoke-direct {v4}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda8;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 2062
    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v4

    .line 2061
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2060
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2064
    :cond_125
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedResources:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_158

    .line 2065
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "--exclude-resources="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedResources:Ljava/util/List;

    .line 2066
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda8;

    invoke-direct {v4}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda8;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 2067
    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    .line 2066
    invoke-interface {v3, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2065
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2070
    :cond_158
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->bindServices:Z

    if-eqz v1, :cond_161

    const-string v1, "--bind-services"

    .line 2071
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2073
    :cond_161
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->ignoreSigning:Z

    if-eqz v1, :cond_16a

    const-string v1, "--ignore-signing-information"

    .line 2074
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2076
    :cond_16a
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeHeaders:Z

    if-nez v1, :cond_173

    const-string v1, "--no-header-files"

    .line 2077
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2079
    :cond_173
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeManPages:Z

    if-nez v1, :cond_17c

    const-string v1, "--no-man-pages"

    .line 2080
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2082
    :cond_17c
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeNativeCommands:Z

    if-nez v1, :cond_185

    const-string v1, "--strip-native-commands"

    .line 2083
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2085
    :cond_185
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->debug:Z

    if-nez v1, :cond_18e

    const-string v1, "--strip-debug"

    .line 2086
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2088
    :cond_18e
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->verboseLevel:Lorg/apache/tools/ant/types/LogLevel;

    if-eqz v1, :cond_197

    const-string v1, "--verbose"

    .line 2089
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2092
    :cond_197
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->endianness:Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;

    if-eqz v1, :cond_1a9

    const-string v1, "--endian"

    .line 2093
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2094
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->endianness:Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2097
    :cond_1a9
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->compressionLevel:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

    const-string v2, "--compress="

    if-eqz v1, :cond_1d6

    .line 2098
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->compression:Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;

    if-nez v1, :cond_1ca

    .line 2103
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->compressionLevel:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;->toCommandLineOption()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1d6

    .line 2099
    :cond_1ca
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "compressionLevel attribute and <compression> child element cannot both be present."

    .line 2101
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 2105
    :cond_1d6
    :goto_1d6
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->compression:Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;

    if-eqz v1, :cond_1f3

    .line 2106
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->validate()V

    .line 2107
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->compression:Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->toCommandLineOption()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2109
    :cond_1f3
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->vmType:Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;

    if-eqz v1, :cond_20f

    .line 2110
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "--vm="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->vmType:Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2112
    :cond_20f
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->checkDuplicateLegal:Z

    if-eqz v1, :cond_218

    const-string v1, "--dedup-legal-notices=error-if-not-same-content"

    .line 2113
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2115
    :cond_218
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->releaseInfo:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_21e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_235

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;

    .line 2116
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->validate()V

    .line 2117
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->toCommandLineOptions()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    goto :goto_21e

    :cond_235
    return-object v0
.end method

.method private deleteTree(Ljava/nio/file/Path;)V
    .registers 6

    .line 1990
    :try_start_0
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$1;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$1;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    invoke-static {p1, v0}, Ljava/nio/file/Files;->walkFileTree(Ljava/nio/file/Path;Ljava/nio/file/FileVisitor;)Ljava/nio/file/Path;
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception v0

    .line 2010
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Could not delete \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\": "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2011
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, p1, v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1
.end method

.method static synthetic lambda$execute$0(Lorg/apache/tools/ant/util/CompositeMapper;Ljava/nio/file/Path;)V
    .registers 3

    .line 1904
    new-instance v0, Lorg/apache/tools/ant/util/MergingMapper;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/util/MergingMapper;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/CompositeMapper;->add(Lorg/apache/tools/ant/util/FileNameMapper;)V

    return-void
.end method


# virtual methods
.method public createCompress()Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;
    .registers 4

    .line 835
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->compression:Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;

    if-nez v0, :cond_c

    .line 840
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->compression:Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;

    return-object v0

    .line 836
    :cond_c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Only one nested compression element is permitted."

    .line 838
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public createExcludeFiles()Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;
    .registers 3

    .line 507
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 508
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedFiles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createExcludeResources()Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;
    .registers 3

    .line 535
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 536
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedResources:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createLauncher()Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;
    .registers 3

    .line 452
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 453
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->launchers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createLocale()Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;
    .registers 3

    .line 479
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 480
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->locales:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createModule()Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;
    .registers 3

    .line 404
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 405
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modules:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createModulePath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 348
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modulePath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_f

    .line 349
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modulePath:Lorg/apache/tools/ant/types/Path;

    .line 351
    :cond_f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modulePath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0
.end method

.method public createObservableModule()Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;
    .registers 3

    .line 427
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 428
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->observableModules:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createReleaseInfo()Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;
    .registers 3

    .line 930
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 931
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->releaseInfo:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createResourceOrder()Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;
    .registers 3

    .line 564
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 565
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->ordering:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public execute()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "Skipping image creation, since \""

    .line 1876
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    if-eqz v1, :cond_20e

    .line 1881
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modulePath:Lorg/apache/tools/ant/types/Path;

    if-eqz v1, :cond_202

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Path;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_202

    .line 1885
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1f6

    .line 1890
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-eqz v1, :cond_aa

    .line 1891
    new-instance v6, Lorg/apache/tools/ant/util/CompositeMapper;

    invoke-direct {v6}, Lorg/apache/tools/ant/util/CompositeMapper;-><init>()V

    .line 1892
    :try_start_27
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    .line 1893
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    new-array v4, v2, [Ljava/nio/file/FileVisitOption;

    invoke-static {v1, v4}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object v1
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_33} :catch_84

    .line 1903
    :try_start_33
    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda0;

    invoke-direct {v4, v6}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/util/CompositeMapper;)V

    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1906
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modulePath:Lorg/apache/tools/ant/types/Path;

    .line 1908
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v7

    .line 1909
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v4

    invoke-virtual {v4}, Lorg/apache/tools/ant/util/FileUtils;->getFileTimestampGranularity()J

    move-result-wide v8

    move-object v4, p0

    .line 1907
    invoke-static/range {v4 .. v9}, Lorg/apache/tools/ant/util/ResourceUtils;->selectOutOfDateSources(Lorg/apache/tools/ant/ProjectComponent;Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/util/FileNameMapper;Lorg/apache/tools/ant/types/ResourceFactory;J)Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v4

    .line 1910
    invoke-interface {v4}, Lorg/apache/tools/ant/types/ResourceCollection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_72

    .line 1911
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\" is already newer than all constituent modules."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v3}, Lorg/apache/tools/ant/taskdefs/modules/Link;->log(Ljava/lang/String;I)V
    :try_end_6c
    .catchall {:try_start_33 .. :try_end_6c} :catchall_78

    if-eqz v1, :cond_71

    .line 1916
    :try_start_6e
    invoke-interface {v1}, Ljava/util/stream/Stream;->close()V

    :cond_71
    return-void

    :cond_72
    if-eqz v1, :cond_aa

    invoke-interface {v1}, Ljava/util/stream/Stream;->close()V
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_6e .. :try_end_77} :catch_84

    goto :goto_aa

    :catchall_78
    move-exception v0

    if-eqz v1, :cond_83

    .line 1892
    :try_start_7b
    invoke-interface {v1}, Ljava/util/stream/Stream;->close()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_7f

    goto :goto_83

    :catchall_7f
    move-exception v1

    :try_start_80
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_83
    :goto_83
    throw v0
    :try_end_84
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_84} :catch_84

    :catch_84
    move-exception v0

    .line 1917
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Could not scan \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" for being up-to-date: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1919
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v3

    invoke-direct {v1, v2, v0, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1

    .line 1923
    :cond_aa
    :goto_aa
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modules:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1924
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->observableModules:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1925
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->launchers:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1926
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->locales:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1927
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->ordering:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1928
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedFiles:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1929
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedResources:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1931
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->buildJlinkArgs()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "jlink"

    .line 1933
    invoke-static {v1}, Ljava/util/spi/ToolProvider;->findFirst(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v1

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda5;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    invoke-virtual {v1, v4}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/spi/ToolProvider;

    .line 1937
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_12a

    .line 1938
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Deleting existing "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v3}, Lorg/apache/tools/ant/taskdefs/modules/Link;->log(Ljava/lang/String;I)V

    .line 1939
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/apache/tools/ant/taskdefs/modules/Link;->deleteTree(Ljava/nio/file/Path;)V

    .line 1942
    :cond_12a
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Executing: jlink "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " "

    invoke-static {v5, v0}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v3}, Lorg/apache/tools/ant/taskdefs/modules/Link;->log(Ljava/lang/String;I)V

    .line 1944
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1945
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1948
    new-instance v5, Ljava/io/PrintStream;

    invoke-direct {v5, v3}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    .line 1949
    :try_start_151
    new-instance v6, Ljava/io/PrintStream;

    invoke-direct {v6, v4}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_156
    .catchall {:try_start_151 .. :try_end_156} :catchall_1ec

    :try_start_156
    new-array v2, v2, [Ljava/lang/String;

    .line 1951
    invoke-interface {v0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-interface {v1, v5, v6, v0}, Ljava/util/spi/ToolProvider;->run(Ljava/io/PrintStream;Ljava/io/PrintStream;[Ljava/lang/String;)I

    move-result v0
    :try_end_162
    .catchall {:try_start_156 .. :try_end_162} :catchall_1e2

    .line 1952
    :try_start_162
    invoke-virtual {v6}, Ljava/io/PrintStream;->close()V
    :try_end_165
    .catchall {:try_start_162 .. :try_end_165} :catchall_1ec

    invoke-virtual {v5}, Ljava/io/PrintStream;->close()V

    if-eqz v0, :cond_1a6

    .line 1955
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "jlink failed (exit code "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1956
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1957
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :cond_189

    const-string v0, ", output is: "

    .line 1958
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1960
    :cond_189
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :cond_198

    const-string v0, ", error output is: "

    .line 1961
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1964
    :cond_198
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 1967
    :cond_1a6
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->verboseLevel:Lorg/apache/tools/ant/types/LogLevel;

    if-eqz v0, :cond_1c8

    .line 1968
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/LogLevel;->getLevel()I

    move-result v0

    .line 1970
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v1

    if-lez v1, :cond_1bb

    .line 1971
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->log(Ljava/lang/String;I)V

    .line 1973
    :cond_1bb
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v1

    if-lez v1, :cond_1c8

    .line 1974
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->log(Ljava/lang/String;I)V

    .line 1978
    :cond_1c8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Created "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->log(Ljava/lang/String;I)V

    return-void

    :catchall_1e2
    move-exception v0

    .line 1948
    :try_start_1e3
    invoke-virtual {v6}, Ljava/io/PrintStream;->close()V
    :try_end_1e6
    .catchall {:try_start_1e3 .. :try_end_1e6} :catchall_1e7

    goto :goto_1eb

    :catchall_1e7
    move-exception v1

    :try_start_1e8
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1eb
    throw v0
    :try_end_1ec
    .catchall {:try_start_1e8 .. :try_end_1ec} :catchall_1ec

    :catchall_1ec
    move-exception v0

    :try_start_1ed
    invoke-virtual {v5}, Ljava/io/PrintStream;->close()V
    :try_end_1f0
    .catchall {:try_start_1ed .. :try_end_1f0} :catchall_1f1

    goto :goto_1f5

    :catchall_1f1
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1f5
    throw v0

    .line 1886
    :cond_1f6
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "At least one module must be specified."

    .line 1887
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 1882
    :cond_202
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Module path is required."

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 1877
    :cond_20e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Destination directory is required."

    .line 1878
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public getBindServices()Z
    .registers 2

    .line 600
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->bindServices:Z

    return v0
.end method

.method public getCheckDuplicateLegal()Z
    .registers 2

    .line 882
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->checkDuplicateLegal:Z

    return v0
.end method

.method public getCompress()Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;
    .registers 2

    .line 806
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->compressionLevel:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

    return-object v0
.end method

.method public getDebug()Z
    .registers 2

    .line 730
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->debug:Z

    return v0
.end method

.method public getDestDir()Ljava/io/File;
    .registers 2

    .line 781
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    return-object v0
.end method

.method public getEndianness()Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;
    .registers 2

    .line 854
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->endianness:Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;

    return-object v0
.end method

.method public getIgnoreSigning()Z
    .registers 2

    .line 625
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->ignoreSigning:Z

    return v0
.end method

.method public getIncludeHeaders()Z
    .registers 2

    .line 654
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeHeaders:Z

    return v0
.end method

.method public getIncludeManPages()Z
    .registers 2

    .line 679
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeManPages:Z

    return v0
.end method

.method public getIncludeNativeCommands()Z
    .registers 2

    .line 704
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeNativeCommands:Z

    return v0
.end method

.method public getModulePath()Lorg/apache/tools/ant/types/Path;
    .registers 2

    .line 363
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modulePath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public getVerboseLevel()Lorg/apache/tools/ant/types/LogLevel;
    .registers 2

    .line 756
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->verboseLevel:Lorg/apache/tools/ant/types/LogLevel;

    return-object v0
.end method

.method public getVmType()Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;
    .registers 2

    .line 908
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->vmType:Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;

    return-object v0
.end method

.method synthetic lambda$execute$1$org-apache-tools-ant-taskdefs-modules-Link()Lorg/apache/tools/ant/BuildException;
    .registers 4

    .line 1934
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "jlink tool not found in JDK."

    .line 1935
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    return-object v0
.end method

.method public setBindServices(Z)V
    .registers 2

    .line 612
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->bindServices:Z

    return-void
.end method

.method public setCheckDuplicateLegal(Z)V
    .registers 2

    .line 896
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->checkDuplicateLegal:Z

    return-void
.end method

.method public setCompress(Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;)V
    .registers 2

    .line 820
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->compressionLevel:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

    return-void
.end method

.method public setDebug(Z)V
    .registers 2

    .line 743
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->debug:Z

    return-void
.end method

.method public setDestDir(Ljava/io/File;)V
    .registers 2

    .line 792
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->outputDir:Ljava/io/File;

    return-void
.end method

.method public setEndianness(Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;)V
    .registers 2

    .line 868
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->endianness:Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;

    return-void
.end method

.method public setExcludeFiles(Ljava/lang/String;)V
    .registers 7

    const-string v0, ","

    .line 521
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_19

    aget-object v2, p1, v1

    .line 522
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedFiles:Ljava/util/List;

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    invoke-direct {v4, p0, v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_19
    return-void
.end method

.method public setExcludeResources(Ljava/lang/String;)V
    .registers 7

    const-string v0, ","

    .line 550
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_19

    aget-object v2, p1, v1

    .line 551
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->excludedResources:Ljava/util/List;

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    invoke-direct {v4, p0, v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_19
    return-void
.end method

.method public setIgnoreSigning(Z)V
    .registers 2

    .line 642
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->ignoreSigning:Z

    return-void
.end method

.method public setIncludeHeaders(Z)V
    .registers 2

    .line 667
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeHeaders:Z

    return-void
.end method

.method public setIncludeManPages(Z)V
    .registers 2

    .line 692
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeManPages:Z

    return-void
.end method

.method public setIncludeNativeCommands(Z)V
    .registers 2

    .line 717
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->includeNativeCommands:Z

    return-void
.end method

.method public setLaunchers(Ljava/lang/String;)V
    .registers 7

    const-string v0, ","

    .line 466
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_19

    aget-object v2, p1, v1

    .line 467
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->launchers:Ljava/util/List;

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;

    invoke-direct {v4, p0, v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_19
    return-void
.end method

.method public setLocales(Ljava/lang/String;)V
    .registers 7

    const-string v0, ","

    .line 493
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_19

    aget-object v2, p1, v1

    .line 494
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->locales:Ljava/util/List;

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;

    invoke-direct {v4, p0, v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_19
    return-void
.end method

.method public setModulePath(Lorg/apache/tools/ant/types/Path;)V
    .registers 3

    .line 377
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modulePath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_7

    .line 378
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modulePath:Lorg/apache/tools/ant/types/Path;

    goto :goto_a

    .line 380
    :cond_7
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_a
    return-void
.end method

.method public setModulePathRef(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 393
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->createModulePath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setModules(Ljava/lang/String;)V
    .registers 7

    const-string v0, ","

    .line 415
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_19

    aget-object v2, p1, v1

    .line 416
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->modules:Ljava/util/List;

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;

    invoke-direct {v4, p0, v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_19
    return-void
.end method

.method public setObservableModules(Ljava/lang/String;)V
    .registers 7

    const-string v0, ","

    .line 438
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_19

    aget-object v2, p1, v1

    .line 439
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->observableModules:Ljava/util/List;

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;

    invoke-direct {v4, p0, v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_19
    return-void
.end method

.method public setResourceOrder(Ljava/lang/String;)V
    .registers 8

    .line 581
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, ","

    .line 583
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, v1, :cond_1d

    aget-object v4, p1, v3

    .line 584
    new-instance v5, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    invoke-direct {v5, p0, v4}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 588
    :cond_1d
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->ordering:Ljava/util/List;

    invoke-interface {p1, v2, v0}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    return-void
.end method

.method public setVerboseLevel(Lorg/apache/tools/ant/types/LogLevel;)V
    .registers 2

    .line 769
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->verboseLevel:Lorg/apache/tools/ant/types/LogLevel;

    return-void
.end method

.method public setVmType(Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;)V
    .registers 2

    .line 920
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link;->vmType:Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.AnonymousClass1 (org.apache.tools.ant.taskdefs.modules.Link$1)
.class Lorg/apache/tools/ant/taskdefs/modules/Link$1;
.super Ljava/nio/file/SimpleFileVisitor;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;->deleteTree(Ljava/nio/file/Path;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/nio/file/SimpleFileVisitor<",
        "Ljava/nio/file/Path;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    .line 1990
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$1;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/nio/file/SimpleFileVisitor;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic postVisitDirectory(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1990
    check-cast p1, Ljava/nio/file/Path;

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/modules/Link$1;->postVisitDirectory(Ljava/nio/file/Path;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;

    move-result-object p1

    return-object p1
.end method

.method public postVisitDirectory(Ljava/nio/file/Path;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_5

    .line 2004
    invoke-static {p1}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 2006
    :cond_5
    invoke-super {p0, p1, p2}, Ljava/nio/file/SimpleFileVisitor;->postVisitDirectory(Ljava/lang/Object;Ljava/io/IOException;)Ljava/nio/file/FileVisitResult;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visitFile(Ljava/lang/Object;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1990
    check-cast p1, Ljava/nio/file/Path;

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/modules/Link$1;->visitFile(Ljava/nio/file/Path;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;

    move-result-object p1

    return-object p1
.end method

.method public visitFile(Ljava/nio/file/Path;Ljava/nio/file/attribute/BasicFileAttributes;)Ljava/nio/file/FileVisitResult;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1995
    invoke-static {p1}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 1996
    sget-object p1, Ljava/nio/file/FileVisitResult;->CONTINUE:Ljava/nio/file/FileVisitResult;

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.Compression (org.apache.tools.ant.taskdefs.modules.Link$Compression)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;
.super Ljava/lang/Object;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Compression"
.end annotation


# instance fields
.field private level:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

.field private final patterns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    .line 1383
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1391
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->patterns:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public createFiles()Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;
    .registers 3

    .line 1418
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 1419
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->patterns:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getLevel()Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;
    .registers 2

    .line 1399
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->level:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

    return-object v0
.end method

.method public setFiles(Ljava/lang/String;)V
    .registers 8

    .line 1433
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->patterns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-string v0, ","

    .line 1434
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_d
    if-ge v1, v0, :cond_20

    aget-object v2, p1, v1

    .line 1435
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->patterns:Ljava/util/List;

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {v4, v5, v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_20
    return-void
.end method

.method public setLevel(Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;)V
    .registers 2

    .line 1408
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->level:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

    return-void
.end method

.method public toCommandLineOption()Ljava/lang/String;
    .registers 5

    .line 1459
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->level:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

    .line 1460
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;->toCommandLineOption()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1462
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->patterns:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_35

    .line 1464
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->patterns:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-string v2, ":filter="

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    .line 1465
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->toOptionValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    goto :goto_1b

    .line 1470
    :cond_35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public validate()V
    .registers 4

    .line 1446
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->level:Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;

    if-eqz v0, :cond_f

    .line 1450
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->patterns:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void

    .line 1447
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Compression;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1448
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Compression level must be specified."

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.CompressionLevel (org.apache.tools.ant.taskdefs.modules.Link$CompressionLevel)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CompressionLevel"
.end annotation


# static fields
.field private static final KEYWORDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 1352
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "0"

    .line 1353
    invoke-interface {v0, v1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "1"

    .line 1354
    invoke-interface {v0, v2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "2"

    .line 1355
    invoke-interface {v0, v3, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "none"

    .line 1356
    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "strings"

    .line 1357
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v1, "zip"

    .line 1358
    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1360
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;->KEYWORDS:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1347
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 3

    .line 1365
    sget-object v0, Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;->KEYWORDS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method toCommandLineOption()Ljava/lang/String;
    .registers 3

    .line 1375
    sget-object v0, Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;->KEYWORDS:Ljava/util/Map;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/modules/Link$CompressionLevel;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.Endianness (org.apache.tools.ant.taskdefs.modules.Link$Endianness)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$Endianness;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Endianness"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1309
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 3

    const-string v0, "little"

    const-string v1, "big"

    .line 1313
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.Launcher (org.apache.tools.ant.taskdefs.modules.Link$Launcher)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;
.super Ljava/lang/Object;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Launcher"
.end annotation


# instance fields
.field private mainClass:Ljava/lang/String;

.field private module:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    .line 1169
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V
    .registers 7

    .line 1186
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "Text cannot be null"

    .line 1187
    invoke-static {p2, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/16 p1, 0x3d

    .line 1189
    invoke-virtual {p2, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    const-string v0, "Launcher command must take the form name=module or name=module/mainclass"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_4e

    const/4 v2, 0x0

    .line 1194
    invoke-virtual {p2, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->setName(Ljava/lang/String;)V

    const/16 v2, 0x2f

    .line 1196
    invoke-virtual {p2, v2, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-gez v2, :cond_2e

    add-int/2addr p1, v1

    .line 1198
    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->setModule(Ljava/lang/String;)V

    goto :goto_47

    :cond_2e
    add-int/2addr p1, v1

    if-le v2, p1, :cond_48

    .line 1199
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v1

    if-ge v2, v3, :cond_48

    .line 1200
    invoke-virtual {p2, p1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->setModule(Ljava/lang/String;)V

    add-int/2addr v2, v1

    .line 1201
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->setMainClass(Ljava/lang/String;)V

    :goto_47
    return-void

    .line 1203
    :cond_48
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1191
    :cond_4e
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getMainClass()Ljava/lang/String;
    .registers 2

    .line 1258
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->mainClass:Ljava/lang/String;

    return-object v0
.end method

.method public getModule()Ljava/lang/String;
    .registers 2

    .line 1237
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->module:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 1216
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setMainClass(Ljava/lang/String;)V
    .registers 2

    .line 1269
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->mainClass:Ljava/lang/String;

    return-void
.end method

.method public setModule(Ljava/lang/String;)V
    .registers 2

    .line 1247
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->module:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 1227
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->name:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1297
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->mainClass:Ljava/lang/String;

    const-string v1, "="

    if-eqz v0, :cond_2c

    .line 1298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->module:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->mainClass:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1300
    :cond_2c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->module:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public validate()V
    .registers 4

    .line 1278
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->name:Ljava/lang/String;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    .line 1282
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->module:Ljava/lang/String;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    return-void

    .line 1283
    :cond_15
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1284
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Launcher must have specify a module"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 1279
    :cond_23
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1280
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Launcher must have a name"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.LocaleSpec (org.apache.tools.ant.taskdefs.modules.Link$LocaleSpec)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;
.super Ljava/lang/Object;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LocaleSpec"
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    .line 996
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V
    .registers 3

    .line 1005
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1006
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;->setName(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 1017
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 1028
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;->name:Ljava/lang/String;

    return-void
.end method

.method public validate()V
    .registers 4

    .line 1037
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;->name:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-void

    .line 1038
    :cond_5
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1039
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "name is required for locale."

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.ModuleSpec (org.apache.tools.ant.taskdefs.modules.Link$ModuleSpec)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;
.super Ljava/lang/Object;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ModuleSpec"
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    .line 943
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V
    .registers 3

    .line 952
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 953
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;->setName(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 962
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 972
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;->name:Ljava/lang/String;

    return-void
.end method

.method public validate()V
    .registers 4

    .line 981
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;->name:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-void

    .line 982
    :cond_5
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 983
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "name is required for module."

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.PatternListEntry (org.apache.tools.ant.taskdefs.modules.Link$PatternListEntry)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;
.super Ljava/lang/Object;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PatternListEntry"
.end annotation


# instance fields
.field private file:Ljava/io/File;

.field private pattern:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    .line 1058
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V
    .registers 4

    .line 1070
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "@"

    .line 1071
    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 1072
    new-instance p1, Ljava/io/File;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->setListFile(Ljava/io/File;)V

    goto :goto_1e

    .line 1074
    :cond_1b
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->setPattern(Ljava/lang/String;)V

    :goto_1e
    return-void
.end method


# virtual methods
.method public getListFile()Ljava/io/File;
    .registers 2

    .line 1106
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->file:Ljava/io/File;

    return-object v0
.end method

.method public getPattern()Ljava/lang/String;
    .registers 2

    .line 1084
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->pattern:Ljava/lang/String;

    return-object v0
.end method

.method public setListFile(Ljava/io/File;)V
    .registers 2

    .line 1118
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->file:Ljava/io/File;

    return-void
.end method

.method public setPattern(Ljava/lang/String;)V
    .registers 2

    .line 1095
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->pattern:Ljava/lang/String;

    return-void
.end method

.method public toOptionValue()Ljava/lang/String;
    .registers 3

    .line 1145
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->pattern:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_16

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->file:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_16
    return-object v0
.end method

.method public validate()V
    .registers 4

    .line 1128
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->pattern:Ljava/lang/String;

    if-nez v0, :cond_8

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->file:Ljava/io/File;

    if-eqz v1, :cond_f

    :cond_8
    if-eqz v0, :cond_1d

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->file:Ljava/io/File;

    if-nez v0, :cond_f

    goto :goto_1d

    .line 1131
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1133
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Each entry in a pattern list must specify exactly one of pattern or file."

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    :cond_1d
    :goto_1d
    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.ReleaseInfo (org.apache.tools.ant.taskdefs.modules.Link$ReleaseInfo)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;
.super Ljava/lang/Object;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReleaseInfo"
.end annotation


# instance fields
.field private file:Ljava/io/File;

.field private final propertiesToAdd:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final propertiesToDelete:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    .line 1728
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1737
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToAdd:Ljava/util/List;

    .line 1742
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToDelete:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public createAdd()Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;
    .registers 3

    .line 1771
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 1772
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToAdd:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createDelete()Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;
    .registers 3

    .line 1784
    new-instance v0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V

    .line 1785
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToDelete:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getFile()Ljava/io/File;
    .registers 2

    .line 1751
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->file:Ljava/io/File;

    return-object v0
.end method

.method public setDelete(Ljava/lang/String;)V
    .registers 8

    const-string v0, ","

    .line 1799
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_1b

    aget-object v2, p1, v1

    .line 1800
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToDelete:Ljava/util/List;

    new-instance v4, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {v4, v5, v2}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;-><init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_1b
    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .registers 2

    .line 1761
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->file:Ljava/io/File;

    return-void
.end method

.method public toCommandLineOptions()Ljava/util/Collection;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1825
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1827
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->file:Ljava/io/File;

    if-eqz v1, :cond_1d

    .line 1828
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "--release-info="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->file:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1830
    :cond_1d
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToAdd:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_74

    .line 1831
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "--release-info=add"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1833
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToAdd:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;

    .line 1834
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->toProperties()Ljava/util/Properties;

    move-result-object v3

    .line 1835
    invoke-virtual {v3}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_32

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, ":"

    .line 1836
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1837
    invoke-virtual {v3, v5}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4a

    .line 1841
    :cond_6d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1843
    :cond_74
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToDelete:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_ac

    .line 1844
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "--release-info=del:keys="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1848
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToDelete:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-string v3, ""

    :goto_8b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;

    .line 1849
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v4}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    goto :goto_8b

    .line 1855
    :cond_a5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_ac
    return-object v0
.end method

.method public validate()V
    .registers 3

    .line 1813
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToAdd:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1814
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo;->propertiesToDelete:Ljava/util/List;

    new-instance v1, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$ReleaseInfo$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.modules.Link$ReleaseInfo$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->validate()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$ReleaseInfo$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.modules.Link$ReleaseInfo$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfo$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;->validate()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.ReleaseInfoEntry (org.apache.tools.ant.taskdefs.modules.Link$ReleaseInfoEntry)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;
.super Ljava/lang/Object;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReleaseInfoEntry"
.end annotation


# instance fields
.field private charset:Ljava/lang/String;

.field private file:Ljava/io/File;

.field private key:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    .line 1548
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1545
    sget-object p1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->charset:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1559
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1545
    sget-object p1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->charset:Ljava/lang/String;

    .line 1560
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->setKey(Ljava/lang/String;)V

    .line 1561
    invoke-virtual {p0, p3}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->setValue(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getCharset()Ljava/lang/String;
    .registers 2

    .line 1644
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->charset:Ljava/lang/String;

    return-object v0
.end method

.method public getFile()Ljava/io/File;
    .registers 2

    .line 1620
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->file:Ljava/io/File;

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 2

    .line 1572
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .registers 2

    .line 1595
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setCharset(Ljava/lang/String;)V
    .registers 2

    .line 1656
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->charset:Ljava/lang/String;

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .registers 2

    .line 1633
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->file:Ljava/io/File;

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .registers 2

    .line 1584
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->key:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 2

    .line 1607
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->value:Ljava/lang/String;

    return-void
.end method

.method public toProperties()Ljava/util/Properties;
    .registers 5

    .line 1705
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 1706
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->file:Ljava/io/File;

    if-eqz v1, :cond_54

    .line 1708
    :try_start_9
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->charset:Ljava/lang/String;

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    .line 1707
    invoke-static {v1, v2}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;

    move-result-object v1
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_17} :catch_2c

    .line 1710
    :try_start_17
    invoke-virtual {v0, v1}, Ljava/util/Properties;->load(Ljava/io/Reader;)V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_20

    if-eqz v1, :cond_5b

    .line 1711
    :try_start_1c
    invoke-virtual {v1}, Ljava/io/Reader;->close()V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1f} :catch_2c

    goto :goto_5b

    :catchall_20
    move-exception v0

    if-eqz v1, :cond_2b

    .line 1707
    :try_start_23
    invoke-virtual {v1}, Ljava/io/Reader;->close()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_2b

    :catchall_27
    move-exception v1

    :try_start_28
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2b
    :goto_2b
    throw v0
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2c} :catch_2c

    :catch_2c
    move-exception v0

    .line 1712
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot read release info file \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->file:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1714
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v3

    invoke-direct {v1, v2, v0, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1

    .line 1717
    :cond_54
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->key:Ljava/lang/String;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->value:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    :cond_5b
    :goto_5b
    return-object v0
.end method

.method public validate()V
    .registers 4

    .line 1667
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->file:Ljava/io/File;

    if-nez v0, :cond_1b

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->key:Ljava/lang/String;

    if-eqz v1, :cond_d

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->value:Ljava/lang/String;

    if-eqz v1, :cond_d

    goto :goto_1b

    .line 1668
    :cond_d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1670
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Release info must define \'key\' and \'value\' attributes, or a \'file\' attribute."

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    :cond_1b
    :goto_1b
    if-eqz v0, :cond_34

    .line 1672
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->key:Ljava/lang/String;

    if-nez v0, :cond_26

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->value:Ljava/lang/String;

    if-nez v0, :cond_26

    goto :goto_34

    .line 1673
    :cond_26
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1675
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Release info cannot define both a file attribute and key/value attributes."

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 1680
    :cond_34
    :goto_34
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->charset:Ljava/lang/String;

    if-eqz v0, :cond_49

    .line 1686
    :try_start_38
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    :try_end_3b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_38 .. :try_end_3b} :catch_3c

    return-void

    :catch_3c
    move-exception v0

    .line 1688
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1

    .line 1681
    :cond_49
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoEntry;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1682
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Charset cannot be null."

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.ReleaseInfoKey (org.apache.tools.ant.taskdefs.modules.Link$ReleaseInfoKey)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;
.super Ljava/lang/Object;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReleaseInfoKey"
.end annotation


# instance fields
.field private key:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    .line 1483
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;Ljava/lang/String;)V
    .registers 3

    .line 1492
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1493
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;->setKey(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .registers 2

    .line 1502
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;->key:Ljava/lang/String;

    return-object v0
.end method

.method public setKey(Ljava/lang/String;)V
    .registers 2

    .line 1512
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;->key:Ljava/lang/String;

    return-void
.end method

.method public validate()V
    .registers 4

    .line 1521
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;->key:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-void

    .line 1522
    :cond_5
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$ReleaseInfoKey;->this$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    .line 1524
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Release info key must define a \'key\' attribute."

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link.VMType (org.apache.tools.ant.taskdefs.modules.Link$VMType)
.class public Lorg/apache/tools/ant/taskdefs/modules/Link$VMType;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/modules/Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VMType"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1323
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 5

    const-string v0, "minimal"

    const-string v1, "all"

    const-string v2, "client"

    const-string v3, "server"

    .line 1327
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/CompositeMapper;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/CompositeMapper;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/util/CompositeMapper;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/util/CompositeMapper;

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/modules/Link;->lambda$execute$0(Lorg/apache/tools/ant/util/CompositeMapper;Ljava/nio/file/Path;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;->validate()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda2 (org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$Launcher;->validate()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda3 (org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;->validate()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda5 (org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/modules/Link;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/modules/Link;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/taskdefs/modules/Link;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/modules/Link;->lambda$execute$1$org-apache-tools-ant-taskdefs-modules-Link()Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda6 (org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$ModuleSpec;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda7 (org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda7)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$LocaleSpec;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda8 (org.apache.tools.ant.taskdefs.modules.Link$$ExternalSyntheticLambda8)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/modules/Link$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/modules/Link$PatternListEntry;->toOptionValue()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
