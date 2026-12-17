###### Class org.apache.tools.ant.taskdefs.optional.depend.DirectoryIterator (org.apache.tools.ant.taskdefs.optional.depend.DirectoryIterator)
.class public Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;
.super Ljava/lang/Object;
.source "DirectoryIterator.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/optional/depend/ClassFileIterator;


# instance fields
.field private currentIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private enumStack:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Ljava/util/Iterator<",
            "Ljava/io/File;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/File;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance p2, Ljava/util/ArrayDeque;

    invoke-direct {p2}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->enumStack:Ljava/util/Deque;

    .line 71
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->getDirectoryEntries(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->currentIterator:Ljava/util/Iterator;

    return-void
.end method

.method private getDirectoryEntries(Ljava/io/File;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 83
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_b

    .line 85
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 87
    :cond_b
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getNextClassFile()Lorg/apache/tools/ant/taskdefs/optional/depend/ClassFile;
    .registers 6

    const/4 v0, 0x0

    move-object v1, v0

    :cond_2
    :goto_2
    if-nez v1, :cond_71

    .line 110
    :try_start_4
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->currentIterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5d

    .line 111
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->currentIterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 113
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 117
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->enumStack:Ljava/util/Deque;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->currentIterator:Ljava/util/Iterator;

    invoke-interface {v3, v4}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 119
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->getDirectoryEntries(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    .line 121
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->currentIterator:Ljava/util/Iterator;

    goto :goto_2

    .line 125
    :cond_2c
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/nio/file/OpenOption;

    invoke-static {v3, v4}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_37} :catch_72

    .line 126
    :try_start_37
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, ".class"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 130
    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/depend/ClassFile;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/optional/depend/ClassFile;-><init>()V

    .line 132
    invoke-virtual {v1, v3}, Lorg/apache/tools/ant/taskdefs/optional/depend/ClassFile;->read(Ljava/io/InputStream;)V
    :try_end_4b
    .catchall {:try_start_37 .. :try_end_4b} :catchall_51

    :cond_4b
    if-eqz v3, :cond_2

    .line 136
    :try_start_4d
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_50} :catch_72

    goto :goto_2

    :catchall_51
    move-exception v1

    if-eqz v3, :cond_5c

    .line 124
    :try_start_54
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_5c

    :catchall_58
    move-exception v2

    :try_start_59
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5c
    :goto_5c
    throw v1

    .line 139
    :cond_5d
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->enumStack:Ljava/util/Deque;

    invoke-interface {v2}, Ljava/util/Deque;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_66

    goto :goto_71

    .line 142
    :cond_66
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->enumStack:Ljava/util/Deque;

    invoke-interface {v2}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Iterator;

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/depend/DirectoryIterator;->currentIterator:Ljava/util/Iterator;
    :try_end_70
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_70} :catch_72

    goto :goto_2

    :cond_71
    :goto_71
    move-object v0, v1

    :catch_72
    return-object v0
.end method
