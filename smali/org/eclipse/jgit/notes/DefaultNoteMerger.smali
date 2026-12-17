###### Class org.eclipse.jgit.notes.DefaultNoteMerger (org.eclipse.jgit.notes.DefaultNoteMerger)
.class public Lorg/eclipse/jgit/notes/DefaultNoteMerger;
.super Ljava/lang/Object;
.source "DefaultNoteMerger.java"

# interfaces
.implements Lorg/eclipse/jgit/notes/NoteMerger;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public merge(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/notes/Note;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_3

    return-object p3

    :cond_3
    if-nez p3, :cond_6

    return-object p2

    .line 47
    :cond_6
    invoke-virtual {p2}, Lorg/eclipse/jgit/notes/Note;->getData()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p3}, Lorg/eclipse/jgit/notes/Note;->getData()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_15

    return-object p2

    .line 50
    :cond_15
    invoke-virtual {p2}, Lorg/eclipse/jgit/notes/Note;->getData()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p4, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    .line 51
    invoke-virtual {p3}, Lorg/eclipse/jgit/notes/Note;->getData()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    invoke-virtual {p4, p3}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p3

    const/4 p4, 0x0

    .line 52
    :try_start_26
    new-instance v0, Lorg/eclipse/jgit/util/io/UnionInputStream;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/io/InputStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 53
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 52
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/io/UnionInputStream;-><init>([Ljava/io/InputStream;)V
    :try_end_3c
    .catchall {:try_start_26 .. :try_end_3c} :catchall_59

    .line 55
    :try_start_3c
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getSize()J

    move-result-wide v1

    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/ObjectLoader;->getSize()J

    move-result-wide v3

    add-long/2addr v1, v3

    const/4 p1, 0x3

    .line 54
    invoke-virtual {p5, p1, v1, v2, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 56
    new-instance p3, Lorg/eclipse/jgit/notes/Note;

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/notes/Note;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V
    :try_end_4f
    .catchall {:try_start_3c .. :try_end_4f} :catchall_53

    .line 57
    :try_start_4f
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/UnionInputStream;->close()V

    return-object p3

    :catchall_53
    move-exception p1

    move-object p4, p1

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/UnionInputStream;->close()V

    throw p4
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_59

    :catchall_59
    move-exception p1

    if-eqz p4, :cond_62

    if-eq p4, p1, :cond_61

    invoke-virtual {p4, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_61
    move-object p1, p4

    :cond_62
    throw p1
.end method
