###### Class org.eclipse.jgit.internal.storage.file.LazyObjectIdSetFile (org.eclipse.jgit.internal.storage.file.LazyObjectIdSetFile)
.class public Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;
.super Ljava/lang/Object;
.source "LazyObjectIdSetFile.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/ObjectIdSet;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile$Entry;
    }
.end annotation


# instance fields
.field private set:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final src:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;->src:Ljava/io/File;

    return-void
.end method

.method private load()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile$Entry;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    const/4 v1, 0x0

    .line 55
    :try_start_6
    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;->src:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_61

    .line 56
    :try_start_d
    new-instance v3, Ljava/io/InputStreamReader;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_53

    .line 57
    :try_start_14
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_19
    .catchall {:try_start_14 .. :try_end_19} :catchall_45

    .line 58
    :try_start_19
    new-instance v5, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v5}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    .line 59
    :cond_1e
    :goto_1e
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_40

    if-nez v6, :cond_2e

    .line 65
    :try_start_24
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_45

    :try_start_27
    invoke-virtual {v3}, Ljava/io/Reader;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_53

    :try_start_2a
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_61

    goto :goto_6c

    .line 60
    :cond_2e
    :try_start_2e
    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromString(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v6

    if-nez v6, :cond_1e

    .line 62
    new-instance v6, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile$Entry;

    invoke-direct {v6, v5}, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V
    :try_end_3f
    .catchall {:try_start_2e .. :try_end_3f} :catchall_40

    goto :goto_1e

    :catchall_40
    move-exception v1

    .line 65
    :try_start_41
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    throw v1
    :try_end_45
    .catchall {:try_start_41 .. :try_end_45} :catchall_45

    :catchall_45
    move-exception v4

    if-eqz v1, :cond_4e

    if-eq v1, v4, :cond_4f

    :try_start_4a
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_4f

    :cond_4e
    move-object v1, v4

    :cond_4f
    :goto_4f
    invoke-virtual {v3}, Ljava/io/Reader;->close()V

    throw v1
    :try_end_53
    .catchall {:try_start_4a .. :try_end_53} :catchall_53

    :catchall_53
    move-exception v3

    if-eqz v1, :cond_5c

    if-eq v1, v3, :cond_5d

    :try_start_58
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_5d

    :cond_5c
    move-object v1, v3

    :cond_5d
    :goto_5d
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    throw v1
    :try_end_61
    .catchall {:try_start_58 .. :try_end_61} :catchall_61

    :catchall_61
    move-exception v2

    if-eqz v1, :cond_6a

    if-eq v1, v2, :cond_6b

    :try_start_66
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_6b

    :cond_6a
    move-object v1, v2

    :cond_6b
    :goto_6b
    throw v1
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_66 .. :try_end_6c} :catch_6c

    :catch_6c
    :goto_6c
    return-object v0
.end method


# virtual methods
.method public contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3

    .line 47
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;->set:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    if-nez v0, :cond_a

    .line 48
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;->load()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;->set:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 50
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;->set:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.LazyObjectIdSetFile.Entry (org.eclipse.jgit.internal.storage.file.LazyObjectIdSetFile$Entry)
.class Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile$Entry;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "LazyObjectIdSetFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Entry"
.end annotation


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 73
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method
