###### Class org.eclipse.jgit.notes.NoteMap (org.eclipse.jgit.notes.NoteMap)
.class public Lorg/eclipse/jgit/notes/NoteMap;
.super Ljava/lang/Object;
.source "NoteMap.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/notes/Note;",
        ">;"
    }
.end annotation


# instance fields
.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 2

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput-object p1, p0, Lorg/eclipse/jgit/notes/NoteMap;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    return-void
.end method

.method private load(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ""

    .line 359
    invoke-static {v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    .line 360
    iget-object v1, p0, Lorg/eclipse/jgit/notes/NoteMap;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-static {v0, p1, v1}, Lorg/eclipse/jgit/notes/NoteParser;->parse(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    return-void
.end method

.method public static newEmptyMap()Lorg/eclipse/jgit/notes/NoteMap;
    .registers 3

    .line 46
    new-instance v0, Lorg/eclipse/jgit/notes/NoteMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/NoteMap;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 47
    new-instance v1, Lorg/eclipse/jgit/notes/LeafBucket;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    iput-object v1, v0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    return-object v0
.end method

.method static newMap(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/NoteMap;
    .registers 3

    .line 154
    new-instance v0, Lorg/eclipse/jgit/notes/NoteMap;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/notes/NoteMap;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 155
    iput-object p0, v0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    return-object v0
.end method

.method public static read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/notes/NoteMap;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/eclipse/jgit/notes/NoteMap;->read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/revwalk/RevTree;)Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object p0

    return-object p0
.end method

.method public static read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/revwalk/RevTree;)Lorg/eclipse/jgit/notes/NoteMap;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    invoke-static {p0, p1}, Lorg/eclipse/jgit/notes/NoteMap;->readTree(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object p0

    return-object p0
.end method

.method public static readTree(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/notes/NoteMap;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    new-instance v0, Lorg/eclipse/jgit/notes/NoteMap;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/notes/NoteMap;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 138
    invoke-direct {v0, p1}, Lorg/eclipse/jgit/notes/NoteMap;->load(Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object v0
.end method

.method public static shortenRefName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "refs/notes/"

    .line 60
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/16 v0, 0xb

    .line 61
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_e
    return-object p0
.end method


# virtual methods
.method public contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 216
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/notes/NoteMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    iget-object v1, p0, Lorg/eclipse/jgit/notes/NoteMap;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->getNote(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/Note;

    move-result-object p1

    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_10

    .line 190
    :cond_c
    invoke-virtual {p1}, Lorg/eclipse/jgit/notes/Note;->getData()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    :goto_10
    return-object p1
.end method

.method public getCachedBytes(Lorg/eclipse/jgit/lib/AnyObjectId;I)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/notes/NoteMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 249
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteMap;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p1

    return-object p1

    :cond_11
    const/4 p1, 0x0

    return-object p1
.end method

.method public getNote(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/notes/Note;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 203
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    iget-object v1, p0, Lorg/eclipse/jgit/notes/NoteMap;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->getNote(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/Note;

    move-result-object p1

    return-object p1
.end method

.method getRoot()Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 2

    .line 354
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/notes/Note;",
            ">;"
        }
    .end annotation

    .line 173
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    new-instance v1, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iget-object v2, p0, Lorg/eclipse/jgit/notes/NoteMap;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->iterator(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/util/Iterator;

    move-result-object v0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    move-exception v0

    .line 175
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public remove(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 334
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/notes/NoteMap;->set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

.method public set(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectInserter;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_c

    .line 313
    invoke-static {p2}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p2

    const/4 v0, 0x3

    .line 314
    invoke-virtual {p3, v0, p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    goto :goto_d

    :cond_c
    const/4 p2, 0x0

    .line 318
    :goto_d
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/notes/NoteMap;->set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

.method public set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    iget-object v1, p0, Lorg/eclipse/jgit/notes/NoteMap;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p1, p2, v1}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    if-nez p1, :cond_16

    .line 281
    new-instance p1, Lorg/eclipse/jgit/notes/LeafBucket;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    .line 282
    iget-object p2, p0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    iget-object p2, p2, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    iput-object p2, p1, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    .line 284
    :cond_16
    iput-object p1, p0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    return-void
.end method

.method public writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 349
    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteMap;->root:Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method
