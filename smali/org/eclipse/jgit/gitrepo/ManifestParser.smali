###### Class org.eclipse.jgit.gitrepo.ManifestParser (org.eclipse.jgit.gitrepo.ManifestParser)
.class public Lorg/eclipse/jgit/gitrepo/ManifestParser;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "ManifestParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;,
        Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;
    }
.end annotation


# instance fields
.field private final baseUrl:Ljava/net/URI;

.field private currentProject:Lorg/eclipse/jgit/gitrepo/RepoProject;

.field private final defaultBranch:Ljava/lang/String;

.field private defaultRemote:Ljava/lang/String;

.field private defaultRevision:Ljava/lang/String;

.field private final filename:Ljava/lang/String;

.field private final filteredProjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject;",
            ">;"
        }
    .end annotation
.end field

.field private final includedReader:Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;

.field private final minusGroups:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final plusGroups:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final projects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject;",
            ">;"
        }
    .end annotation
.end field

.field private final remotes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;",
            ">;"
        }
    .end annotation
.end field

.field private final rootRepo:Lorg/eclipse/jgit/lib/Repository;

.field private xmlInRead:I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 7

    .line 100
    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    .line 103
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->includedReader:Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;

    .line 104
    iput-object p2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filename:Ljava/lang/String;

    .line 105
    iput-object p3, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultBranch:Ljava/lang/String;

    .line 106
    iput-object p6, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->rootRepo:Lorg/eclipse/jgit/lib/Repository;

    .line 107
    invoke-static {p4}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->normalizeEmptyPath(Ljava/net/URI;)Ljava/net/URI;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->baseUrl:Ljava/net/URI;

    .line 109
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->plusGroups:Ljava/util/Set;

    .line 110
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->minusGroups:Ljava/util/Set;

    if-eqz p5, :cond_5c

    .line 111
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p2

    if-eqz p2, :cond_5c

    const-string p2, "default"

    .line 112
    invoke-virtual {p5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_34

    goto :goto_5c

    :cond_34
    const-string p1, ","

    .line 116
    invoke-virtual {p5, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length p3, p2

    const/4 p1, 0x0

    :goto_3c
    if-lt p1, p3, :cond_3f

    goto :goto_61

    :cond_3f
    aget-object p4, p2, p1

    const-string p5, "-"

    .line 117
    invoke-virtual {p4, p5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_54

    .line 118
    iget-object p5, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->minusGroups:Ljava/util/Set;

    const/4 p6, 0x1

    invoke-virtual {p4, p6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p5, p4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 120
    :cond_54
    iget-object p5, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->plusGroups:Ljava/util/Set;

    invoke-interface {p5, p4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_59
    add-int/lit8 p1, p1, 0x1

    goto :goto_3c

    :cond_5c
    :goto_5c
    const-string p2, "notdefault"

    .line 114
    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 124
    :goto_61
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->remotes:Ljava/util/Map;

    .line 125
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->projects:Ljava/util/List;

    .line 126
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filteredProjects:Ljava/util/List;

    return-void
.end method

.method private isNestedReferencefile(Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;)Z
    .registers 7

    .line 407
    iget-object v0, p1, Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;->dest:Ljava/lang/String;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_d

    return v2

    .line 411
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filteredProjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1a

    return v2

    :cond_1a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 412
    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p1, Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;->dest:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_2d

    return v2

    .line 417
    :cond_2d
    iget-object v3, p1, Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;->dest:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/gitrepo/RepoProject;->isAncestorOf(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 p1, 0x1

    return p1
.end method

.method static synthetic lambda$0(Ljava/lang/String;Lorg/eclipse/jgit/gitrepo/RepoProject;)Z
    .registers 2

    .line 232
    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static normalizeEmptyPath(Ljava/net/URI;)Ljava/net/URI;
    .registers 10

    .line 312
    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4c

    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4c

    .line 313
    invoke-virtual {p0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 315
    :cond_20
    :try_start_20
    new-instance v0, Ljava/net/URI;

    invoke-virtual {p0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    .line 316
    invoke-virtual {p0}, Ljava/net/URI;->getUserInfo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Ljava/net/URI;->getPort()I

    move-result v5

    const-string v6, "/"

    .line 317
    invoke-virtual {p0}, Ljava/net/URI;->getQuery()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Ljava/net/URI;->getFragment()Ljava/lang/String;

    move-result-object v8

    move-object v1, v0

    .line 315
    invoke-direct/range {v1 .. v8}, Ljava/net/URI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_40
    .catch Ljava/net/URISyntaxException; {:try_start_20 .. :try_end_40} :catch_41

    return-object v0

    :catch_41
    move-exception p0

    .line 319
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/net/URISyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_4c
    return-object p0
.end method

.method private removeNestedCopyAndLinkfiles()V
    .registers 6

    .line 370
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filteredProjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 371
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getCopyFiles()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 372
    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->clearCopyFiles()V

    .line 373
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_23
    :goto_23
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_50

    .line 378
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getLinkFiles()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 379
    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->clearLinkFiles()V

    .line 380
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_39
    :goto_39
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_40

    goto :goto_6

    :cond_40
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;

    .line 381
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->isNestedReferencefile(Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;)Z

    move-result v4

    if-nez v4, :cond_39

    .line 382
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/gitrepo/RepoProject;->addLinkFile(Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;)V

    goto :goto_39

    .line 373
    :cond_50
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;

    .line 374
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->isNestedReferencefile(Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;)Z

    move-result v4

    if-nez v4, :cond_23

    .line 375
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/gitrepo/RepoProject;->addCopyFile(Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;)V

    goto :goto_23
.end method


# virtual methods
.method public endDocument()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 255
    iget v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->xmlInRead:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->xmlInRead:I

    if-eqz v0, :cond_9

    return-void

    .line 260
    :cond_9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 261
    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultRevision:Ljava/lang/String;

    if-nez v2, :cond_2c

    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultRemote:Ljava/lang/String;

    if-eqz v2, :cond_2c

    .line 262
    iget-object v3, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->remotes:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;

    if-eqz v2, :cond_24

    .line 264
    iget-object v2, v2, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;->revision:Ljava/lang/String;

    iput-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultRevision:Ljava/lang/String;

    .line 266
    :cond_24
    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultRevision:Ljava/lang/String;

    if-nez v2, :cond_2c

    .line 267
    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultBranch:Ljava/lang/String;

    iput-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultRevision:Ljava/lang/String;

    .line 270
    :cond_2c
    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->projects:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_46

    .line 303
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filteredProjects:Ljava/util/List;

    iget-object v1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->projects:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 304
    invoke-virtual {p0}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->removeNotInGroup()V

    .line 305
    invoke-virtual {p0}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->removeOverlaps()V

    return-void

    .line 270
    :cond_46
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 271
    invoke-virtual {v3}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRemote()Ljava/lang/String;

    move-result-object v4

    .line 272
    iget-object v5, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultRevision:Ljava/lang/String;

    const/4 v6, 0x0

    if-nez v4, :cond_7f

    .line 274
    iget-object v4, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultRemote:Ljava/lang/String;

    if-nez v4, :cond_8f

    .line 275
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filename:Ljava/lang/String;

    if-eqz v0, :cond_73

    .line 276
    new-instance v0, Lorg/xml/sax/SAXException;

    .line 277
    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->errorNoDefaultFilename:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 278
    iget-object v3, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filename:Ljava/lang/String;

    aput-object v3, v1, v6

    .line 276
    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 280
    :cond_73
    new-instance v0, Lorg/xml/sax/SAXException;

    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->errorNoDefault:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 284
    :cond_7f
    iget-object v7, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->remotes:Ljava/util/Map;

    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;

    if-eqz v7, :cond_8f

    .line 285
    iget-object v8, v7, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;->revision:Ljava/lang/String;

    if-eqz v8, :cond_8f

    .line 286
    iget-object v5, v7, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;->revision:Ljava/lang/String;

    .line 289
    :cond_8f
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/net/URI;

    if-nez v7, :cond_c5

    .line 291
    iget-object v7, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->remotes:Ljava/util/Map;

    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;

    iget-object v7, v7, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;->fetch:Ljava/lang/String;

    if-eqz v7, :cond_b1

    .line 296
    iget-object v6, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->baseUrl:Ljava/net/URI;

    invoke-virtual {v6, v7}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v6

    invoke-static {v6}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->normalizeEmptyPath(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v7

    .line 297
    invoke-interface {v0, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c5

    .line 293
    :cond_b1
    new-instance v0, Lorg/xml/sax/SAXException;

    .line 294
    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->errorNoFetch:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v4, v1, v6

    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 293
    invoke-direct {v0, v1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 299
    :cond_c5
    :goto_c5
    invoke-virtual {v3}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/gitrepo/RepoProject;->setUrl(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoProject;

    move-result-object v3

    .line 300
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/gitrepo/RepoProject;->setDefaultRevision(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoProject;

    goto/16 :goto_32
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string p1, "project"

    .line 246
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 247
    iget-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->projects:Ljava/util/List;

    iget-object p2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->currentProject:Lorg/eclipse/jgit/gitrepo/RepoProject;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 248
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->currentProject:Lorg/eclipse/jgit/gitrepo/RepoProject;

    :cond_12
    return-void
.end method

.method public getFilteredProjects()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject;",
            ">;"
        }
    .end annotation

    .line 341
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filteredProjects:Ljava/util/List;

    return-object v0
.end method

.method public getProjects()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject;",
            ">;"
        }
    .end annotation

    .line 331
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->projects:Ljava/util/List;

    return-object v0
.end method

.method inGroups(Lorg/eclipse/jgit/gitrepo/RepoProject;)Z
    .registers 6

    .line 389
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->minusGroups:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3b

    .line 395
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->plusGroups:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3a

    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->plusGroups:Ljava/util/Set;

    const-string v3, "all"

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_3a

    .line 399
    :cond_21
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->plusGroups:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_27
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2e

    return v2

    :cond_2e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 400
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/gitrepo/RepoProject;->inGroup(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_27

    :cond_3a
    :goto_3a
    return v1

    .line 389
    :cond_3b
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 390
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->inGroup(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    return v2
.end method

.method public read(Ljava/io/InputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    iget v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->xmlInRead:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->xmlInRead:I

    .line 140
    :try_start_6
    invoke-static {}, Lorg/xml/sax/helpers/XMLReaderFactory;->createXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0
    :try_end_a
    .catch Lorg/xml/sax/SAXException; {:try_start_6 .. :try_end_a} :catch_23

    .line 144
    invoke-interface {v0, p0}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    .line 146
    :try_start_d
    new-instance v1, Lorg/xml/sax/InputSource;

    invoke-direct {v1, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    invoke-interface {v0, v1}, Lorg/xml/sax/XMLReader;->parse(Lorg/xml/sax/InputSource;)V
    :try_end_15
    .catch Lorg/xml/sax/SAXException; {:try_start_d .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p1

    .line 148
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->errorParsingManifestFile:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_23
    move-exception p1

    .line 142
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->noXMLParserAvailable:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method removeNotInGroup()V
    .registers 3

    .line 346
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filteredProjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 347
    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    .line 348
    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->inGroups(Lorg/eclipse/jgit/gitrepo/RepoProject;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 349
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_6
.end method

.method removeOverlaps()V
    .registers 5

    .line 354
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filteredProjects:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 355
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filteredProjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 356
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_12

    return-void

    .line 358
    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 359
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_22

    .line 366
    invoke-direct {p0}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->removeNestedCopyAndLinkfiles()V

    return-void

    .line 360
    :cond_22
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 361
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/gitrepo/RepoProject;->isAncestorOf(Lorg/eclipse/jgit/gitrepo/RepoProject;)Z

    move-result v3

    if-eqz v3, :cond_32

    .line 362
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_18

    :cond_32
    move-object v1, v2

    goto :goto_18
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-nez p3, :cond_3

    return-void

    .line 163
    :cond_3
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result p1

    const-string p2, "dest"

    const-string v0, "src"

    const-string v1, "revision"

    const-string v2, "remote"

    const-string v3, "name"

    sparse-switch p1, :sswitch_data_1cc

    goto/16 :goto_1ca

    :sswitch_16
    const-string p1, "include"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_20

    goto/16 :goto_1ca

    .line 207
    :cond_20
    invoke-interface {p4, v3}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 208
    iget-object p2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->includedReader:Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;

    const/4 p3, 0x0

    const/4 p4, 0x1

    const/4 v0, 0x0

    if-eqz p2, :cond_6e

    .line 209
    :try_start_2b
    invoke-interface {p2, p1}, Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;->readIncludeFile(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_4f

    if-eqz p2, :cond_3d

    .line 214
    :try_start_31
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->read(Ljava/io/InputStream;)V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    if-eqz p2, :cond_1ca

    .line 215
    :try_start_36
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_4f

    goto/16 :goto_1ca

    :catchall_3b
    move-exception p3

    goto :goto_49

    .line 211
    :cond_3d
    :try_start_3d
    new-instance p3, Lorg/xml/sax/SAXException;

    .line 212
    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->errorIncludeNotImplemented:Ljava/lang/String;

    .line 211
    invoke-direct {p3, v1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_49
    .catchall {:try_start_3d .. :try_end_49} :catchall_3b

    :goto_49
    if-eqz p2, :cond_4e

    .line 215
    :try_start_4b
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_4e
    throw p3
    :try_end_4f
    .catchall {:try_start_4b .. :try_end_4f} :catchall_4f

    :catchall_4f
    move-exception p2

    if-eqz p3, :cond_58

    if-eq p3, p2, :cond_57

    :try_start_54
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_57
    move-object p2, p3

    :cond_58
    throw p2
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_59} :catch_59

    :catch_59
    move-exception p2

    .line 216
    new-instance p3, Lorg/xml/sax/SAXException;

    .line 217
    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->errorIncludeFile:Ljava/lang/String;

    new-array p4, p4, [Ljava/lang/Object;

    aput-object p1, p4, v0

    invoke-static {v1, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 216
    invoke-direct {p3, p1, p2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw p3

    .line 219
    :cond_6e
    iget-object p2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filename:Ljava/lang/String;

    if-eqz p2, :cond_1ca

    const/16 v1, 0x2f

    .line 220
    invoke-virtual {p2, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p2

    .line 221
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->filename:Ljava/lang/String;

    add-int/2addr p2, p4

    invoke-virtual {v2, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 222
    :try_start_90
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_95
    .catchall {:try_start_90 .. :try_end_95} :catchall_a2

    .line 223
    :try_start_95
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->read(Ljava/io/InputStream;)V
    :try_end_98
    .catchall {:try_start_95 .. :try_end_98} :catchall_9d

    .line 224
    :try_start_98
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    goto/16 :goto_1ca

    :catchall_9d
    move-exception p3

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    throw p3
    :try_end_a2
    .catchall {:try_start_98 .. :try_end_a2} :catchall_a2

    :catchall_a2
    move-exception p2

    if-eqz p3, :cond_ab

    if-eq p3, p2, :cond_aa

    :try_start_a7
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_aa
    move-object p2, p3

    :cond_ab
    throw p2
    :try_end_ac
    .catch Ljava/io/IOException; {:try_start_a7 .. :try_end_ac} :catch_ac

    :catch_ac
    move-exception p2

    .line 225
    new-instance p3, Lorg/xml/sax/SAXException;

    .line 226
    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->errorIncludeFile:Ljava/lang/String;

    new-array p4, p4, [Ljava/lang/Object;

    aput-object p1, p4, v0

    invoke-static {v1, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 225
    invoke-direct {p3, p1, p2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw p3

    :sswitch_c1
    const-string p1, "default"

    .line 163
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_cb

    goto/16 :goto_1ca

    .line 187
    :cond_cb
    invoke-interface {p4, v2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultRemote:Ljava/lang/String;

    .line 188
    invoke-interface {p4, v1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->defaultRevision:Ljava/lang/String;

    goto/16 :goto_1ca

    :sswitch_d9
    const-string p1, "linkfile"

    .line 163
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e3

    goto/16 :goto_1ca

    .line 199
    :cond_e3
    iget-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->currentProject:Lorg/eclipse/jgit/gitrepo/RepoProject;

    if-eqz p1, :cond_101

    .line 202
    new-instance p3, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;

    iget-object v1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->rootRepo:Lorg/eclipse/jgit/lib/Repository;

    .line 203
    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->currentProject:Lorg/eclipse/jgit/gitrepo/RepoProject;

    invoke-virtual {v2}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p4, v0}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 204
    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, v1, v2, v0, p2}, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/gitrepo/RepoProject;->addLinkFile(Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;)V

    goto/16 :goto_1ca

    .line 200
    :cond_101
    new-instance p1, Lorg/xml/sax/SAXException;

    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->invalidManifest:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_10d
    const-string p1, "project"

    .line 163
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_117

    goto/16 :goto_1ca

    .line 165
    :cond_117
    invoke-interface {p4, v3}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_148

    .line 168
    new-instance p1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    invoke-interface {p4, v3}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string p2, "path"

    .line 169
    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 170
    invoke-interface {p4, v1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 171
    invoke-interface {p4, v2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string p2, "groups"

    .line 172
    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v4, p1

    invoke-direct/range {v4 .. v9}, Lorg/eclipse/jgit/gitrepo/RepoProject;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->currentProject:Lorg/eclipse/jgit/gitrepo/RepoProject;

    const-string p2, "clone-depth"

    .line 174
    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/gitrepo/RepoProject;->setRecommendShallow(Ljava/lang/String;)V

    goto/16 :goto_1ca

    .line 166
    :cond_148
    new-instance p1, Lorg/xml/sax/SAXException;

    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->invalidManifest:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_154
    const-string p1, "copyfile"

    .line 163
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15d

    goto :goto_1ca

    .line 191
    :cond_15d
    iget-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->currentProject:Lorg/eclipse/jgit/gitrepo/RepoProject;

    if-eqz p1, :cond_17a

    .line 194
    new-instance p3, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;

    iget-object v1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->rootRepo:Lorg/eclipse/jgit/lib/Repository;

    .line 195
    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->currentProject:Lorg/eclipse/jgit/gitrepo/RepoProject;

    invoke-virtual {v2}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p4, v0}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 196
    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, v1, v2, v0, p2}, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/gitrepo/RepoProject;->addCopyFile(Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;)V

    goto :goto_1ca

    .line 192
    :cond_17a
    new-instance p1, Lorg/xml/sax/SAXException;

    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->invalidManifest:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_186
    const-string p1, "remove-project"

    .line 163
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18f

    goto :goto_1ca

    .line 231
    :cond_18f
    invoke-interface {p4, v3}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 232
    iget-object p2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->projects:Ljava/util/List;

    new-instance p3, Lorg/eclipse/jgit/gitrepo/ManifestParser$$ExternalSyntheticLambda0;

    invoke-direct {p3, p1}, Lorg/eclipse/jgit/gitrepo/ManifestParser$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-interface {p2, p3}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_1ca

    .line 163
    :sswitch_19e
    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1a5

    goto :goto_1ca

    :cond_1a5
    const-string p1, "alias"

    .line 177
    invoke-interface {p4, p1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "fetch"

    .line 178
    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 179
    invoke-interface {p4, v1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 180
    new-instance v0, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;

    invoke-direct {v0, p2, p3}, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    iget-object p2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->remotes:Ljava/util/Map;

    invoke-interface {p4, v3}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_1ca

    .line 183
    iget-object p2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser;->remotes:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1ca
    :goto_1ca
    return-void

    nop

    :sswitch_data_1cc
    .sparse-switch
        -0x37b507ba -> :sswitch_19e
        -0x32be9d30 -> :sswitch_186
        -0x1e201d8f -> :sswitch_154
        -0x126fb4e7 -> :sswitch_10d
        0x47361876 -> :sswitch_d9
        0x5c13d641 -> :sswitch_c1
        0x73c954a8 -> :sswitch_16
    .end sparse-switch
.end method

###### Class org.eclipse.jgit.gitrepo.ManifestParser.IncludedFileReader (org.eclipse.jgit.gitrepo.ManifestParser$IncludedFileReader)
.class public interface abstract Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;
.super Ljava/lang/Object;
.source "ManifestParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/ManifestParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IncludedFileReader"
.end annotation


# virtual methods
.method public abstract readIncludeFile(Ljava/lang/String;)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.gitrepo.ManifestParser.Remote (org.eclipse.jgit.gitrepo.ManifestParser$Remote)
.class Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;
.super Ljava/lang/Object;
.source "ManifestParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/ManifestParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Remote"
.end annotation


# instance fields
.field final fetch:Ljava/lang/String;

.field final revision:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 429
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;->fetch:Ljava/lang/String;

    .line 430
    iput-object p2, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser$Remote;->revision:Ljava/lang/String;

    return-void
.end method

###### Class org.eclipse.jgit.gitrepo.ManifestParser$$ExternalSyntheticLambda0 (org.eclipse.jgit.gitrepo.ManifestParser$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/gitrepo/ManifestParser$$ExternalSyntheticLambda0;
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

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/ManifestParser$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    check-cast p1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->lambda$0(Ljava/lang/String;Lorg/eclipse/jgit/gitrepo/RepoProject;)Z

    move-result p1

    return p1
.end method
