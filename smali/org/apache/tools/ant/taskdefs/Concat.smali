###### Class org.apache.tools.ant.taskdefs.Concat (org.apache.tools.ant.taskdefs.Concat)
.class public Lorg/apache/tools/ant/taskdefs/Concat;
.super Lorg/apache/tools/ant/Task;
.source "Concat.java"

# interfaces
.implements Lorg/apache/tools/ant/types/ResourceCollection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;,
        Lorg/apache/tools/ant/taskdefs/Concat$TextElement;,
        Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;,
        Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;,
        Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;
    }
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x2000

.field private static final EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field private static final NOT_EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;


# instance fields
.field private append:Z

.field private binary:Z

.field private dest:Lorg/apache/tools/ant/types/Resource;

.field private encoding:Ljava/lang/String;

.field private eolString:Ljava/lang/String;

.field private filterBeforeConcat:Z

.field private filterChains:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lorg/apache/tools/ant/types/FilterChain;",
            ">;"
        }
    .end annotation
.end field

.field private fixLastLine:Z

.field private footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

.field private force:Z

.field private forceOverwrite:Z

.field private header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

.field private identityReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory<",
            "Ljava/io/Reader;",
            ">;"
        }
    .end annotation
.end field

.field private ignoreEmpty:Z

.field private outputEncoding:Ljava/lang/String;

.field private outputWriter:Ljava/io/Writer;

.field private rc:Lorg/apache/tools/ant/types/resources/Resources;

.field private resourceName:Ljava/lang/String;

.field private resourceReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation
.end field

.field private textBuffer:Ljava/lang/StringBuffer;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 83
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Concat;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    .line 85
    new-instance v0, Lorg/apache/tools/ant/types/resources/selectors/Exists;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/selectors/Exists;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Concat;->EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    .line 86
    new-instance v1, Lorg/apache/tools/ant/types/resources/selectors/Not;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/types/resources/selectors/Not;-><init>(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    sput-object v1, Lorg/apache/tools/ant/taskdefs/Concat;->NOT_EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 590
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x1

    .line 556
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->forceOverwrite:Z

    const/4 v1, 0x0

    .line 558
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->force:Z

    .line 564
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    const/4 v1, 0x0

    .line 568
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputWriter:Ljava/io/Writer;

    .line 571
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->ignoreEmpty:Z

    .line 575
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$1;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Concat$1;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->resourceReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    .line 585
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Concat$$ExternalSyntheticLambda0;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->identityReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    .line 591
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->reset()V

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    return-object p0
.end method

.method static synthetic access$1200(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->identityReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    return-object p0
.end method

.method static synthetic access$1300(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->resourceName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1500(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->encoding:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)Ljava/io/Reader;
    .registers 2

    .line 78
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Concat;->getFilteredReader(Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lorg/apache/tools/ant/taskdefs/Concat;)Z
    .registers 1

    .line 78
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    return p0
.end method

.method static synthetic access$400(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/StringBuffer;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    return-object p0
.end method

.method static synthetic access$500(Lorg/apache/tools/ant/taskdefs/Concat;)Z
    .registers 1

    .line 78
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    return p0
.end method

.method static synthetic access$600(Lorg/apache/tools/ant/taskdefs/Concat;)Z
    .registers 1

    .line 78
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterBeforeConcat:Z

    return p0
.end method

.method static synthetic access$700(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->resourceReaderFactory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    return-object p0
.end method

.method static synthetic access$900(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    return-object p0
.end method

.method private getFilteredReader(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 4

    .line 1033
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    if-nez v0, :cond_5

    return-object p1

    .line 1036
    :cond_5
    new-instance v0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;

    invoke-direct {v0}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;-><init>()V

    const/16 v1, 0x2000

    .line 1037
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setBufferSize(I)V

    .line 1038
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setPrimaryReader(Ljava/io/Reader;)V

    .line 1039
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setFilterChains(Ljava/util/Vector;)V

    .line 1040
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 1042
    invoke-virtual {v0}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->getAssembledReader()Lorg/apache/tools/ant/filters/util/ChainReaderHelper$ChainReader;

    move-result-object p1

    return-object p1
.end method

.method private getResources()Lorg/apache/tools/ant/types/ResourceCollection;
    .registers 5

    .line 989
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_14

    .line 990
    new-instance v0, Lorg/apache/tools/ant/types/resources/StringResource;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/types/resources/StringResource;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    return-object v0

    .line 992
    :cond_14
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    const/4 v1, 0x0

    if-eqz v0, :cond_45

    .line 993
    new-instance v0, Lorg/apache/tools/ant/types/resources/Intersect;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Intersect;-><init>()V

    .line 994
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/resources/Intersect;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 995
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/resources/Intersect;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 996
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/resources/Intersect;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 997
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Intersect;->size()I

    move-result v0

    if-gtz v0, :cond_36

    goto :goto_45

    .line 998
    :cond_36
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    aput-object v3, v2, v1

    const-string v1, "Destination resource %s was specified as an input resource."

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 1003
    :cond_45
    :goto_45
    new-instance v0, Lorg/apache/tools/ant/types/resources/Restrict;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Restrict;-><init>()V

    .line 1004
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Concat;->NOT_EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    .line 1005
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 1006
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/Restrict;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/types/Resource;

    .line 1007
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " does not exist."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v1}, Lorg/apache/tools/ant/taskdefs/Concat;->log(Ljava/lang/String;I)V

    goto :goto_58

    .line 1009
    :cond_7b
    new-instance v0, Lorg/apache/tools/ant/types/resources/Restrict;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Restrict;-><init>()V

    .line 1010
    sget-object v1, Lorg/apache/tools/ant/taskdefs/Concat;->EXISTS:Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;)V

    .line 1011
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Restrict;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-object v0
.end method

.method private isUpToDate(Lorg/apache/tools/ant/types/ResourceCollection;)Z
    .registers 3

    .line 1016
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->forceOverwrite:Z

    if-nez v0, :cond_19

    .line 1017
    invoke-interface {p1}, Lorg/apache/tools/ant/types/ResourceCollection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/Concat$$ExternalSyntheticLambda1;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 p1, 0x1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    return p1
.end method

.method static synthetic lambda$new$0(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-object p0
.end method

.method private sanitizeText()V
    .registers 2

    .line 1027
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x0

    .line 1028
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    :cond_15
    return-void
.end method

.method private validate()V
    .registers 3

    .line 942
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->sanitizeText()V

    .line 945
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    if-eqz v0, :cond_4c

    .line 946
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-nez v0, :cond_44

    .line 950
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->encoding:Ljava/lang/String;

    if-nez v0, :cond_3c

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    if-nez v0, :cond_3c

    .line 954
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    if-nez v0, :cond_34

    .line 958
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    if-nez v0, :cond_2c

    .line 962
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    if-nez v0, :cond_24

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    if-nez v0, :cond_24

    goto :goto_4c

    .line 963
    :cond_24
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Nested header or footer is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 959
    :cond_2c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Setting fixlastline is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 955
    :cond_34
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Setting filters is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 951
    :cond_3c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Setting input or output encoding is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 947
    :cond_44
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Nested text is incompatible with binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 967
    :cond_4c
    :goto_4c
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_5d

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputWriter:Ljava/io/Writer;

    if-nez v0, :cond_55

    goto :goto_5d

    .line 968
    :cond_55
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot specify both a destination resource and an output writer"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 972
    :cond_5d
    :goto_5d
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_6e

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-eqz v1, :cond_66

    goto :goto_6e

    .line 974
    :cond_66
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "At least one resource must be provided, or some text."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6e
    :goto_6e
    if-eqz v0, :cond_7d

    .line 977
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-nez v0, :cond_75

    goto :goto_7d

    .line 980
    :cond_75
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot include inline text when using resources."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7d
    :goto_7d
    return-void
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 4

    .line 758
    monitor-enter p0

    .line 759
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_19

    .line 760
    new-instance v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    .line 761
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Resources;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 762
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Resources;->setCache(Z)V

    .line 764
    :cond_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_20

    .line 765
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void

    :catchall_20
    move-exception p1

    .line 764
    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw p1
.end method

.method public addFilelist(Lorg/apache/tools/ant/types/FileList;)V
    .registers 2

    .line 749
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Concat;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addFileset(Lorg/apache/tools/ant/types/FileSet;)V
    .registers 2

    .line 741
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Concat;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addFilterChain(Lorg/apache/tools/ant/types/FilterChain;)V
    .registers 3

    .line 774
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    if-nez v0, :cond_b

    .line 775
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    .line 777
    :cond_b
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addFooter(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)V
    .registers 2

    .line 811
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    return-void
.end method

.method public addHeader(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)V
    .registers 2

    .line 802
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    return-void
.end method

.method public addText(Ljava/lang/String;)V
    .registers 4

    .line 785
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    if-nez v0, :cond_f

    .line 788
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    .line 793
    :cond_f
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public createPath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 731
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    .line 732
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Concat;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-object v0
.end method

.method public execute()V
    .registers 14

    .line 881
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->validate()V

    .line 882
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_c

    goto :goto_14

    .line 883
    :cond_c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "dest|destfile attribute is required for binary concatenation"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 886
    :cond_14
    :goto_14
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getResources()Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v0

    .line 887
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Concat;->isUpToDate(Lorg/apache/tools/ant/types/ResourceCollection;)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 888
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is up-to-date."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Concat;->log(Ljava/lang/String;I)V

    return-void

    .line 891
    :cond_38
    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_43

    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->ignoreEmpty:Z

    if-eqz v1, :cond_43

    return-void

    .line 896
    :cond_43
    :try_start_43
    new-instance v2, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;

    const/4 v1, 0x0

    invoke-direct {v2, p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/taskdefs/Concat$1;)V

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_53

    .line 897
    new-instance v0, Lorg/apache/tools/ant/types/resources/LogOutputResource;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/types/resources/LogOutputResource;-><init>(Lorg/apache/tools/ant/ProjectComponent;I)V

    :cond_53
    move-object v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 898
    iget-boolean v8, p0, Lorg/apache/tools/ant/taskdefs/Concat;->append:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 900
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v11

    iget-boolean v12, p0, Lorg/apache/tools/ant/taskdefs/Concat;->force:Z

    .line 896
    invoke-static/range {v2 .. v12}, Lorg/apache/tools/ant/util/ResourceUtils;->copyResource(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/FilterSetCollection;Ljava/util/Vector;ZZZLjava/lang/String;Ljava/lang/String;Lorg/apache/tools/ant/Project;Z)V
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_65} :catch_66

    return-void

    :catch_66
    move-exception v0

    .line 902
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "error concatenating content to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public isFilesystemOnly()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    .line 912
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->validate()V

    .line 913
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;

    .line 914
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat;->getResources()Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/taskdefs/Concat$1;)V

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 915
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$isUpToDate$1$org-apache-tools-ant-taskdefs-Concat(Lorg/apache/tools/ant/types/Resource;)Z
    .registers 5

    .line 1017
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    sget-object v1, Lorg/apache/tools/ant/taskdefs/Concat;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v1}, Lorg/apache/tools/ant/util/FileUtils;->getFileTimestampGranularity()J

    move-result-wide v1

    invoke-static {p1, v0, v1, v2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->isOutOfDate(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;J)Z

    move-result p1

    return p1
.end method

.method public reset()V
    .registers 5

    const/4 v0, 0x0

    .line 598
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->append:Z

    const/4 v1, 0x1

    .line 599
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->forceOverwrite:Z

    const/4 v2, 0x0

    .line 600
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    .line 601
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->encoding:Ljava/lang/String;

    .line 602
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    .line 603
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    .line 604
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterChains:Ljava/util/Vector;

    .line 605
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->footer:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    .line 606
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->header:Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    .line 607
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    .line 608
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputWriter:Ljava/io/Writer;

    .line 609
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->textBuffer:Ljava/lang/StringBuffer;

    .line 610
    invoke-static {}, Ljava/lang/System;->lineSeparator()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    .line 611
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat;->rc:Lorg/apache/tools/ant/types/resources/Resources;

    .line 612
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->ignoreEmpty:Z

    .line 613
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->force:Z

    return-void
.end method

.method public setAppend(Z)V
    .registers 2

    .line 643
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->append:Z

    return-void
.end method

.method public setBinary(Z)V
    .registers 2

    .line 862
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->binary:Z

    return-void
.end method

.method public setDest(Lorg/apache/tools/ant/types/Resource;)V
    .registers 2

    .line 632
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->dest:Lorg/apache/tools/ant/types/Resource;

    return-void
.end method

.method public setDestfile(Ljava/io/File;)V
    .registers 3

    .line 623
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Concat;->setDest(Lorg/apache/tools/ant/types/Resource;)V

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 3

    .line 652
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->encoding:Ljava/lang/String;

    .line 653
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    if-nez v0, :cond_8

    .line 654
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    :cond_8
    return-void
.end method

.method public setEol(Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;)V
    .registers 3

    .line 834
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/FixCRLF$CrLf;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v0, "cr"

    .line 835
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    const-string v0, "mac"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_40

    :cond_15
    const-string v0, "lf"

    .line 837
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "unix"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_3b

    :cond_26
    const-string v0, "crlf"

    .line 839
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    const-string v0, "dos"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    :cond_36
    const-string p1, "\r\n"

    .line 840
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    goto :goto_44

    :cond_3b
    :goto_3b
    const-string p1, "\n"

    .line 838
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    goto :goto_44

    :cond_40
    :goto_40
    const-string p1, "\r"

    .line 836
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->eolString:Ljava/lang/String;

    :cond_44
    :goto_44
    return-void
.end method

.method public setFilterBeforeConcat(Z)V
    .registers 2

    .line 873
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->filterBeforeConcat:Z

    return-void
.end method

.method public setFixLastLine(Z)V
    .registers 2

    .line 822
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->fixLastLine:Z

    return-void
.end method

.method public setForce(Z)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 677
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->forceOverwrite:Z

    return-void
.end method

.method public setForceReadOnly(Z)V
    .registers 2

    .line 700
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->force:Z

    return-void
.end method

.method public setIgnoreEmpty(Z)V
    .registers 2

    .line 711
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->ignoreEmpty:Z

    return-void
.end method

.method public setOutputEncoding(Ljava/lang/String;)V
    .registers 2

    .line 664
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputEncoding:Ljava/lang/String;

    return-void
.end method

.method public setOverwrite(Z)V
    .registers 2

    .line 688
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Concat;->setForce(Z)V

    return-void
.end method

.method public setResourceName(Ljava/lang/String;)V
    .registers 2

    .line 720
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->resourceName:Ljava/lang/String;

    return-void
.end method

.method public setWriter(Ljava/io/Writer;)V
    .registers 2

    .line 851
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat;->outputWriter:Ljava/io/Writer;

    return-void
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.apache.tools.ant.taskdefs.Concat.AnonymousClass1 (org.apache.tools.ant.taskdefs.Concat$1)
.class Lorg/apache/tools/ant/taskdefs/Concat$1;
.super Ljava/lang/Object;
.source "Concat.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Concat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory<",
        "Lorg/apache/tools/ant/types/Resource;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Concat;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;)V
    .registers 2

    .line 575
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$1;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic getReader(Ljava/lang/Object;)Ljava/io/Reader;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 575
    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Concat$1;->getReader(Lorg/apache/tools/ant/types/Resource;)Ljava/io/Reader;

    move-result-object p1

    return-object p1
.end method

.method public getReader(Lorg/apache/tools/ant/types/Resource;)Ljava/io/Reader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 578
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 579
    new-instance v0, Ljava/io/BufferedReader;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$1;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1500(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_14

    .line 580
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    goto :goto_1f

    .line 581
    :cond_14
    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$1;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1500(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    :goto_1f
    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.Concat.ConcatResource (org.apache.tools.ant.taskdefs.Concat$ConcatResource)
.class final Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;
.super Lorg/apache/tools/ant/types/Resource;
.source "Concat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Concat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ConcatResource"
.end annotation


# instance fields
.field private c:Lorg/apache/tools/ant/types/ResourceCollection;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Concat;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 3

    .line 453
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    .line 454
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->c:Lorg/apache/tools/ant/types/ResourceCollection;

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;Lorg/apache/tools/ant/taskdefs/Concat$1;)V
    .registers 4

    .line 450
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method


# virtual methods
.method public getInputStream()Ljava/io/InputStream;
    .registers 11

    .line 458
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$500(Lorg/apache/tools/ant/taskdefs/Concat;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 459
    new-instance v0, Lorg/apache/tools/ant/util/ConcatResourceInputStream;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->c:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/util/ConcatResourceInputStream;-><init>(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 460
    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/util/ConcatResourceInputStream;->setManagingComponent(Lorg/apache/tools/ant/ProjectComponent;)V

    return-object v0

    .line 464
    :cond_13
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$600(Lorg/apache/tools/ant/taskdefs/Concat;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 465
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->c:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-interface {v1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    .line 466
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$700(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;ZLorg/apache/tools/ant/taskdefs/Concat$1;)V

    goto :goto_4e

    .line 468
    :cond_32
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    new-instance v7, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->c:Lorg/apache/tools/ant/types/ResourceCollection;

    .line 469
    invoke-interface {v1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$700(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;ZLorg/apache/tools/ant/taskdefs/Concat$1;)V

    .line 468
    invoke-static {v0, v7}, Lorg/apache/tools/ant/taskdefs/Concat;->access$200(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object v0

    .line 472
    :goto_4e
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$900(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v1

    if-nez v1, :cond_60

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1000(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v1

    if-nez v1, :cond_60

    goto/16 :goto_f5

    .line 476
    :cond_60
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$900(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_6b

    const/4 v1, 0x2

    goto :goto_6c

    :cond_6b
    move v1, v2

    .line 479
    :goto_6c
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1000(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v3

    if-eqz v3, :cond_76

    add-int/lit8 v1, v1, 0x1

    .line 482
    :cond_76
    new-array v1, v1, [Ljava/io/Reader;

    .line 484
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$900(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_a9

    .line 485
    new-instance v3, Ljava/io/StringReader;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v5}, Lorg/apache/tools/ant/taskdefs/Concat;->access$900(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v5

    invoke-virtual {v5}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    aput-object v3, v1, v4

    .line 486
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$900(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v3

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->access$1100(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)Z

    move-result v3

    if-eqz v3, :cond_aa

    .line 487
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    aget-object v5, v1, v4

    invoke-static {v3, v5}, Lorg/apache/tools/ant/taskdefs/Concat;->access$200(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object v3

    aput-object v3, v1, v4

    goto :goto_aa

    :cond_a9
    move v2, v4

    :cond_aa
    :goto_aa
    add-int/lit8 v3, v2, 0x1

    .line 491
    aput-object v0, v1, v2

    .line 492
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1000(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v0

    if-eqz v0, :cond_dd

    .line 493
    new-instance v0, Ljava/io/StringReader;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1000(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    aput-object v0, v1, v3

    .line 494
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1000(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$TextElement;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->access$1100(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)Z

    move-result v0

    if-eqz v0, :cond_dd

    .line 495
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    aget-object v2, v1, v3

    invoke-static {v0, v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$200(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object v0

    aput-object v0, v1, v3

    .line 498
    :cond_dd
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    .line 499
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1200(Lorg/apache/tools/ant/taskdefs/Concat;)Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;ZLorg/apache/tools/ant/taskdefs/Concat$1;)V

    .line 501
    :goto_f5
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1300(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_103

    new-instance v1, Lorg/apache/tools/ant/util/ReaderInputStream;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/util/ReaderInputStream;-><init>(Ljava/io/Reader;)V

    goto :goto_10e

    .line 502
    :cond_103
    new-instance v1, Lorg/apache/tools/ant/util/ReaderInputStream;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1300(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/util/ReaderInputStream;-><init>(Ljava/io/Reader;Ljava/lang/String;)V

    :goto_10e
    return-object v1
.end method

.method public getName()Ljava/lang/String;
    .registers 3

    .line 506
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1400(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_20

    .line 507
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "concat ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->c:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_26

    :cond_20
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$ConcatResource;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$1400(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v0

    :goto_26
    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.Concat.LastLineFixingReader (org.apache.tools.ant.taskdefs.Concat$LastLineFixingReader)
.class final Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;
.super Ljava/io/Reader;
.source "Concat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Concat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LastLineFixingReader"
.end annotation


# instance fields
.field private final lastChars:[C

.field private lastPos:I

.field private needAddSeparator:Z

.field private final reader:Ljava/io/Reader;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Concat;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)V
    .registers 4

    .line 224
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    const/4 v0, 0x0

    .line 220
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastPos:I

    .line 221
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-array p1, p1, [C

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastChars:[C

    .line 222
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->needAddSeparator:Z

    .line 225
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->reader:Ljava/io/Reader;

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;Lorg/apache/tools/ant/taskdefs/Concat$1;)V
    .registers 4

    .line 218
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)V

    return-void
.end method

.method private addLastChar(C)V
    .registers 6

    .line 329
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastChars:[C

    array-length v1, v0

    add-int/lit8 v1, v1, -0x2

    const/4 v2, 0x1

    add-int/2addr v1, v2

    const/4 v3, 0x0

    invoke-static {v0, v2, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 330
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastChars:[C

    array-length v1, v0

    sub-int/2addr v1, v2

    aput-char p1, v0, v1

    return-void
.end method

.method private isMissingEndOfLine()Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 338
    :goto_2
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastChars:[C

    array-length v3, v2

    if-ge v1, v3, :cond_1a

    .line 339
    aget-char v2, v2, v1

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_17

    const/4 v0, 0x1

    return v0

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1a
    return v0
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->reader:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    return-void
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->needAddSeparator:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_25

    .line 238
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastPos:I

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v0, v2, :cond_14

    return v1

    .line 241
    :cond_14
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastPos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    return v0

    .line 244
    :cond_25
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->reader:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    if-ne v0, v1, :cond_45

    .line 246
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->isMissingEndOfLine()Z

    move-result v0

    if-eqz v0, :cond_44

    const/4 v0, 0x1

    .line 247
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->needAddSeparator:Z

    .line 248
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastPos:I

    .line 249
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    return v0

    :cond_44
    return v1

    :cond_45
    int-to-char v1, v0

    .line 252
    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->addLastChar(C)V

    return v0
.end method

.method public read([CII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 272
    :cond_2
    :goto_2
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->needAddSeparator:Z

    const/4 v3, -0x1

    if-eqz v2, :cond_31

    .line 273
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastPos:I

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v4}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v2, v4, :cond_16

    goto :goto_64

    .line 276
    :cond_16
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Concat;->access$000(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastPos:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastPos:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    aput-char v2, p1, p2

    add-int/lit8 p3, p3, -0x1

    add-int/lit8 p2, p2, 0x1

    add-int/lit8 v1, v1, 0x1

    if-nez p3, :cond_2

    return v1

    .line 285
    :cond_31
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->reader:Ljava/io/Reader;

    invoke-virtual {v2, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result v2

    const/4 v4, 0x1

    if-eq v2, v3, :cond_59

    if-nez v2, :cond_3d

    goto :goto_59

    :cond_3d
    move v3, v2

    .line 295
    :goto_3e
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastChars:[C

    array-length v5, v5

    sub-int v5, v2, v5

    if-le v3, v5, :cond_53

    if-gtz v3, :cond_48

    goto :goto_53

    :cond_48
    add-int v5, p2, v3

    sub-int/2addr v5, v4

    .line 300
    aget-char v5, p1, v5

    invoke-direct {p0, v5}, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->addLastChar(C)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_3e

    :cond_53
    :goto_53
    sub-int/2addr p3, v2

    add-int/2addr p2, v2

    add-int/2addr v1, v2

    if-nez p3, :cond_2

    return v1

    .line 287
    :cond_59
    :goto_59
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->isMissingEndOfLine()Z

    move-result v2

    if-eqz v2, :cond_64

    .line 288
    iput-boolean v4, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->needAddSeparator:Z

    .line 289
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;->lastPos:I

    goto :goto_2

    :cond_64
    :goto_64
    if-nez v1, :cond_67

    return v3

    :cond_67
    return v1
.end method

###### Class org.apache.tools.ant.taskdefs.Concat.MultiReader (org.apache.tools.ant.taskdefs.Concat$MultiReader)
.class final Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;
.super Ljava/io/Reader;
.source "Concat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Concat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MultiReader"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/io/Reader;"
    }
.end annotation


# instance fields
.field private factory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory<",
            "TS;>;"
        }
    .end annotation
.end field

.field private final filterBeforeConcat:Z

.field private reader:Ljava/io/Reader;

.field private readerSources:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "TS;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Concat;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "TS;>;",
            "Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory<",
            "TS;>;Z)V"
        }
    .end annotation

    .line 359
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    const/4 p1, 0x0

    .line 353
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    .line 360
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->readerSources:Ljava/util/Iterator;

    .line 361
    iput-object p3, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->factory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    .line 362
    iput-boolean p4, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->filterBeforeConcat:Z

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;ZLorg/apache/tools/ant/taskdefs/Concat$1;)V
    .registers 6

    .line 352
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/util/Iterator;Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;Z)V

    return-void
.end method

.method private getReader()Ljava/io/Reader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 366
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    if-nez v0, :cond_3a

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->readerSources:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 367
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->factory:Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->readerSources:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;->getReader(Ljava/lang/Object;)Ljava/io/Reader;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    .line 368
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->isFixLastLine()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 369
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lorg/apache/tools/ant/taskdefs/Concat$LastLineFixingReader;-><init>(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;Lorg/apache/tools/ant/taskdefs/Concat$1;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    .line 371
    :cond_2c
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->filterBeforeConcat:Z

    if-eqz v0, :cond_3a

    .line 372
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    invoke-static {v0, v1}, Lorg/apache/tools/ant/taskdefs/Concat;->access$200(Lorg/apache/tools/ant/taskdefs/Concat;Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    .line 375
    :cond_3a
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    return-object v0
.end method

.method private isFixLastLine()Z
    .registers 2

    .line 446
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$300(Lorg/apache/tools/ant/taskdefs/Concat;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->this$0:Lorg/apache/tools/ant/taskdefs/Concat;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Concat;->access$400(Lorg/apache/tools/ant/taskdefs/Concat;)Ljava/lang/StringBuffer;

    move-result-object v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method private nextReader()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 379
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->close()V

    const/4 v0, 0x0

    .line 380
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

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

    .line 440
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->reader:Ljava/io/Reader;

    if-eqz v0, :cond_7

    .line 441
    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    :cond_7
    return-void
.end method

.method public read()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 392
    :goto_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->getReader()Ljava/io/Reader;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_16

    .line 393
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->getReader()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    if-ne v0, v1, :cond_15

    .line 395
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->nextReader()V

    goto :goto_0

    :cond_15
    return v0

    :cond_16
    return v1
.end method

.method public read([CII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 416
    :cond_1
    :goto_1
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->getReader()Ljava/io/Reader;

    move-result-object v1

    const/4 v2, -0x1

    if-eqz v1, :cond_1f

    .line 417
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->getReader()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result v1

    if-eq v1, v2, :cond_1b

    if-nez v1, :cond_15

    goto :goto_1b

    :cond_15
    sub-int/2addr p3, v1

    add-int/2addr p2, v1

    add-int/2addr v0, v1

    if-nez p3, :cond_1

    return v0

    .line 419
    :cond_1b
    :goto_1b
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$MultiReader;->nextReader()V

    goto :goto_1

    :cond_1f
    if-nez v0, :cond_22

    return v2

    :cond_22
    return v0
.end method

###### Class org.apache.tools.ant.taskdefs.Concat.ReaderFactory (org.apache.tools.ant.taskdefs.Concat$ReaderFactory)
.class interface abstract Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;
.super Ljava/lang/Object;
.source "Concat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Concat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "ReaderFactory"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract getReader(Ljava/lang/Object;)Ljava/io/Reader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;)",
            "Ljava/io/Reader;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.apache.tools.ant.taskdefs.Concat.TextElement (org.apache.tools.ant.taskdefs.Concat$TextElement)
.class public Lorg/apache/tools/ant/taskdefs/Concat$TextElement;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "Concat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Concat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextElement"
.end annotation


# instance fields
.field private encoding:Ljava/lang/String;

.field private filtering:Z

.field private trim:Z

.field private trimLeading:Z

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 91
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const-string v0, ""

    .line 92
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    const/4 v0, 0x0

    .line 93
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trimLeading:Z

    .line 94
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trim:Z

    const/4 v0, 0x1

    .line 95
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->filtering:Z

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->encoding:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$1100(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)Z
    .registers 1

    .line 91
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->getFiltering()Z

    move-result p0

    return p0
.end method

.method private getFiltering()Z
    .registers 2

    .line 111
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->filtering:Z

    return v0
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .registers 4

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    return-void
.end method

.method public getValue()Ljava/lang/String;
    .registers 10

    .line 180
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_8

    .line 181
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    .line 183
    :cond_8
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 184
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    .line 186
    :cond_16
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trimLeading:Z

    if-eqz v0, :cond_4f

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 189
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    move v5, v3

    move v6, v4

    :goto_2a
    if-ge v5, v2, :cond_49

    aget-char v7, v1, v5

    if-eqz v6, :cond_3a

    const/16 v8, 0x20

    if-eq v7, v8, :cond_46

    const/16 v8, 0x9

    if-ne v7, v8, :cond_39

    goto :goto_46

    :cond_39
    move v6, v3

    .line 196
    :cond_3a
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v8, 0xa

    if-eq v7, v8, :cond_45

    const/16 v8, 0xd

    if-ne v7, v8, :cond_46

    :cond_45
    move v6, v4

    :cond_46
    :goto_46
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    .line 201
    :cond_49
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    .line 203
    :cond_4f
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trim:Z

    if-eqz v0, :cond_5b

    .line 204
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    .line 206
    :cond_5b
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 2

    .line 120
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 131
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_46

    const/4 v0, 0x0

    .line 137
    :try_start_8
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->encoding:Ljava/lang/String;

    if-nez v2, :cond_18

    .line 138
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v0, v1

    goto :goto_2f

    .line 140
    :cond_18
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    .line 141
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    new-array v1, v1, [Ljava/nio/file/OpenOption;

    invoke-static {p1, v1}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object p1

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->encoding:Ljava/lang/String;

    invoke-direct {v3, p1, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v0, v2

    .line 144
    :goto_2f
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->safeReadFully(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_35} :catch_3b
    .catchall {:try_start_8 .. :try_end_35} :catchall_39

    .line 148
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    return-void

    :catchall_39
    move-exception p1

    goto :goto_42

    :catch_3b
    move-exception p1

    .line 146
    :try_start_3c
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_42
    .catchall {:try_start_3c .. :try_end_42} :catchall_39

    .line 148
    :goto_42
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    .line 149
    throw p1

    .line 132
    :cond_46
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    const-string p1, "File %s does not exist."

    invoke-direct {v0, p1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public setFiltering(Z)V
    .registers 2

    .line 106
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->filtering:Z

    return-void
.end method

.method public setTrim(Z)V
    .registers 2

    .line 173
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trim:Z

    return-void
.end method

.method public setTrimLeading(Z)V
    .registers 2

    .line 165
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trimLeading:Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Concat$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.Concat$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Concat$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/Concat$ReaderFactory;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getReader(Ljava/lang/Object;)Ljava/io/Reader;
    .registers 2

    check-cast p1, Ljava/io/Reader;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Concat;->lambda$new$0(Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.Concat$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.Concat$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Concat$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/Concat;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Concat;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/taskdefs/Concat;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/taskdefs/Concat;

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Concat;->lambda$isUpToDate$1$org-apache-tools-ant-taskdefs-Concat(Lorg/apache/tools/ant/types/Resource;)Z

    move-result p1

    return p1
.end method
