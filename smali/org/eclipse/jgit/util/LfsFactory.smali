###### Class org.eclipse.jgit.util.LfsFactory (org.eclipse.jgit.util.LfsFactory)
.class public Lorg/eclipse/jgit/util/LfsFactory;
.super Ljava/lang/Object;
.source "LfsFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;,
        Lorg/eclipse/jgit/util/LfsFactory$LfsInstallCommand;
    }
.end annotation


# static fields
.field private static instance:Lorg/eclipse/jgit/util/LfsFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    new-instance v0, Lorg/eclipse/jgit/util/LfsFactory;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/LfsFactory;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/LfsFactory;->instance:Lorg/eclipse/jgit/util/LfsFactory;

    return-void
.end method

.method protected constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAttributesForPath(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attributes;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 176
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_56

    .line 177
    :try_start_6
    new-instance v2, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-direct {v2, p0}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 178
    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p0

    .line 179
    invoke-virtual {v1, p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    const/4 v2, 0x0

    .line 180
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 182
    :cond_19
    :goto_19
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v3

    if-nez v3, :cond_21

    move-object p0, v0

    goto :goto_2b

    .line 183
    :cond_21
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->isDone(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z

    move-result v3

    if-eqz v3, :cond_46

    .line 184
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getAttributes()Lorg/eclipse/jgit/attributes/Attributes;

    move-result-object p0
    :try_end_2b
    .catchall {:try_start_6 .. :try_end_2b} :catchall_50

    :goto_2b
    if-eqz p0, :cond_31

    .line 196
    :try_start_2d
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_56

    return-object p0

    .line 191
    :cond_31
    :try_start_31
    new-instance p0, Ljava/io/IOException;

    .line 192
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->noPathAttributesFound:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 191
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 186
    :cond_46
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 187
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->enterSubtree()V
    :try_end_4f
    .catchall {:try_start_31 .. :try_end_4f} :catchall_50

    goto :goto_19

    :catchall_50
    move-exception p0

    move-object v0, p0

    .line 196
    :try_start_52
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v0
    :try_end_56
    .catchall {:try_start_52 .. :try_end_56} :catchall_56

    :catchall_56
    move-exception p0

    if-eqz v0, :cond_5f

    if-eq v0, p0, :cond_5e

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5e
    move-object p0, v0

    :cond_5f
    throw p0
.end method

.method public static getAttributesForPath(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/attributes/Attributes;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_7

    .line 215
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/LfsFactory;->getAttributesForPath(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attributes;

    move-result-object p0

    return-object p0

    :cond_7
    const/4 v0, 0x0

    .line 218
    :try_start_8
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->forPath(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevTree;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_3e

    if-nez p0, :cond_14

    move-object p2, v0

    goto :goto_18

    .line 219
    :cond_14
    :try_start_14
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getAttributes()Lorg/eclipse/jgit/attributes/Attributes;

    move-result-object p2
    :try_end_18
    .catchall {:try_start_14 .. :try_end_18} :catchall_36

    :goto_18
    if-eqz p2, :cond_20

    if-eqz p0, :cond_1f

    .line 226
    :try_start_1c
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_3e

    :cond_1f
    return-object p2

    .line 221
    :cond_20
    :try_start_20
    new-instance p2, Ljava/io/IOException;

    .line 222
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->noPathAttributesFound:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 221
    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_36
    .catchall {:try_start_20 .. :try_end_36} :catchall_36

    :catchall_36
    move-exception p1

    move-object v0, p1

    if-eqz p0, :cond_3d

    .line 226
    :try_start_3a
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    :cond_3d
    throw v0
    :try_end_3e
    .catchall {:try_start_3a .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception p0

    if-eqz v0, :cond_47

    if-eq v0, p0, :cond_46

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    move-object p0, v0

    :cond_47
    throw p0
.end method

.method public static getInstance()Lorg/eclipse/jgit/util/LfsFactory;
    .registers 1

    .line 49
    sget-object v0, Lorg/eclipse/jgit/util/LfsFactory;->instance:Lorg/eclipse/jgit/util/LfsFactory;

    return-object v0
.end method

.method public static setInstance(Lorg/eclipse/jgit/util/LfsFactory;)V
    .registers 1

    .line 58
    sput-object p0, Lorg/eclipse/jgit/util/LfsFactory;->instance:Lorg/eclipse/jgit/util/LfsFactory;

    return-void
.end method


# virtual methods
.method public applyCleanFilter(Lorg/eclipse/jgit/lib/Repository;Ljava/io/InputStream;JLorg/eclipse/jgit/attributes/Attribute;)Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    new-instance p1, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;

    invoke-direct {p1, p2, p3, p4}, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;-><init>(Ljava/io/InputStream;J)V

    return-object p1
.end method

.method public applySmudgeFilter(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/attributes/Attribute;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-object p2
.end method

.method public getInstallCommand()Lorg/eclipse/jgit/util/LfsFactory$LfsInstallCommand;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPrePushHook(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PrePushHook;
    .registers 3
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getPrePushHook(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PrePushHook;
    .registers 4
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 141
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/util/LfsFactory;->getPrePushHook(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PrePushHook;

    move-result-object p1

    return-object p1
.end method

.method public isAvailable()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isEnabled(Lorg/eclipse/jgit/lib/Repository;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.util.LfsFactory.LfsInputStream (org.eclipse.jgit.util.LfsFactory$LfsInputStream)
.class public final Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;
.super Ljava/io/InputStream;
.source "LfsFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/LfsFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LfsInputStream"
.end annotation


# instance fields
.field private length:J

.field private stream:Ljava/io/InputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;J)V
    .registers 4

    .line 253
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 254
    iput-object p1, p0, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->stream:Ljava/io/InputStream;

    .line 255
    iput-wide p2, p0, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->length:J

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/util/TemporaryBuffer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 267
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 268
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStreamWithAutoDestroy()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->stream:Ljava/io/InputStream;

    .line 269
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->length:J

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

    .line 274
    iget-object v0, p0, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->stream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public getLength()J
    .registers 3

    .line 291
    iget-wide v0, p0, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->length:J

    return-wide v0
.end method

.method public read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->stream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    iget-object v0, p0, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->stream:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.util.LfsFactory.LfsInstallCommand (org.eclipse.jgit.util.LfsFactory$LfsInstallCommand)
.class public interface abstract Lorg/eclipse/jgit/util/LfsFactory$LfsInstallCommand;
.super Ljava/lang/Object;
.source "LfsFactory.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/LfsFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LfsInstallCommand"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract setRepository(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/util/LfsFactory$LfsInstallCommand;
.end method
