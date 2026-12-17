###### Class org.eclipse.jgit.transport.resolver.FileResolver (org.eclipse.jgit.transport.resolver.FileResolver)
.class public Lorg/eclipse/jgit/transport/resolver/FileResolver;
.super Ljava/lang/Object;
.source "FileResolver.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/resolver/RepositoryResolver;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/eclipse/jgit/transport/resolver/RepositoryResolver<",
        "TC;>;"
    }
.end annotation


# instance fields
.field private volatile exportAll:Z

.field private final exportBase:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final exports:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Repository;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exports:Ljava/util/Map;

    .line 45
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exportBase:Ljava/util/Collection;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Z)V
    .registers 3

    .line 58
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/resolver/FileResolver;-><init>()V

    .line 59
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exportDirectory(Ljava/io/File;)V

    .line 60
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/transport/resolver/FileResolver;->setExportAll(Z)V

    return-void
.end method

.method private static isUnreasonableName(Ljava/lang/String;)Z
    .registers 3

    .line 207
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    :cond_8
    const/16 v0, 0x5c

    .line 210
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_11

    return v1

    .line 212
    :cond_11
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isAbsolute()Z

    move-result v0

    if-eqz v0, :cond_1d

    return v1

    :cond_1d
    const-string v0, "../"

    .line 215
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    return v1

    :cond_26
    const-string v0, "/../"

    .line 217
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2f

    return v1

    :cond_2f
    const-string v0, "/./"

    .line 219
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_38

    return v1

    :cond_38
    const-string v0, "//"

    .line 221
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_41

    return v1

    :cond_41
    const/4 p0, 0x0

    return p0
.end method

.method private static nameWithDotGit(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, ".git"

    .line 201
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-object p0

    .line 203
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public exportDirectory(Ljava/io/File;)V
    .registers 3

    .line 169
    iget-object v0, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exportBase:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public exportRepository(Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exports:Ljava/util/Map;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/resolver/FileResolver;->nameWithDotGit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public isExportAll()Z
    .registers 2

    .line 126
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exportAll:Z

    return v0
.end method

.method protected isExportOk(Ljava/lang/Object;Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Repository;",
            ")Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/resolver/FileResolver;->isExportAll()Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    .line 194
    :cond_8
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1e

    .line 195
    new-instance p1, Ljava/io/File;

    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p2

    const-string p3, "git-daemon-export-ok"

    invoke-direct {p1, p2, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method public open(Ljava/lang/Object;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;",
            "Ljava/lang/String;",
            ")",
            "Lorg/eclipse/jgit/lib/Repository;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/RepositoryNotFoundException;,
            Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;
        }
    .end annotation

    .line 67
    invoke-static {p2}, Lorg/eclipse/jgit/transport/resolver/FileResolver;->isUnreasonableName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_92

    .line 70
    iget-object v0, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exports:Ljava/util/Map;

    invoke-static {p2}, Lorg/eclipse/jgit/transport/resolver/FileResolver;->nameWithDotGit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Repository;

    if-eqz v0, :cond_18

    .line 72
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->incrementOpen()V

    return-object v0

    .line 76
    :cond_18
    iget-object v0, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exportBase:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_4f

    .line 107
    iget-object p1, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exportBase:Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    if-ne p1, v2, :cond_49

    .line 108
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exportBase:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-direct {p1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 109
    new-instance v0, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    .line 110
    new-instance v1, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/io/File;)V

    .line 109
    invoke-direct {v0, p2, v1}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 113
    :cond_49
    new-instance p1, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 76
    :cond_4f
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 77
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sget-object v1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-static {v3, v1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->resolve(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_63

    goto :goto_1e

    .line 82
    :cond_63
    :try_start_63
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-static {v1, v0}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->exact(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    move-result-object v0

    .line 83
    invoke-static {v0, v2}, Lorg/eclipse/jgit/lib/RepositoryCache;->open(Lorg/eclipse/jgit/lib/RepositoryCache$Key;Z)Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_6d} :catch_8b

    .line 89
    :try_start_6d
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/resolver/FileResolver;->isExportOk(Ljava/lang/Object;Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;)Z

    move-result p1

    if-eqz p1, :cond_74

    return-object v0

    .line 95
    :cond_74
    new-instance p1, Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException;-><init>()V

    throw p1
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_6d .. :try_end_7a} :catch_81
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_7a} :catch_7f
    .catch Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException; {:try_start_6d .. :try_end_7a} :catch_7a

    :catch_7a
    move-exception p1

    .line 102
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 103
    throw p1

    :catch_7f
    move-exception p1

    goto :goto_82

    :catch_81
    move-exception p1

    .line 98
    :goto_82
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 99
    new-instance v0, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    invoke-direct {v0, p2, p1}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_8b
    move-exception p1

    .line 85
    new-instance v0, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    invoke-direct {v0, p2, p1}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 68
    :cond_92
    new-instance p1, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setExportAll(Z)V
    .registers 2

    .line 142
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/resolver/FileResolver;->exportAll:Z

    return-void
.end method
