###### Class org.eclipse.jgit.revwalk.RevBlob (org.eclipse.jgit.revwalk.RevBlob)
.class public Lorg/eclipse/jgit/revwalk/RevBlob;
.super Lorg/eclipse/jgit/revwalk/RevObject;
.source "RevBlob.java"


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 33
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevObject;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method


# virtual methods
.method public final getType()I
    .registers 2

    const/4 v0, 0x3

    return v0
.end method

.method parseBody(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevBlob;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_9

    .line 55
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevBlob;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    :cond_9
    return-void
.end method

.method parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 46
    iget p1, p0, Lorg/eclipse/jgit/revwalk/RevBlob;->flags:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevBlob;->flags:I

    return-void

    .line 48
    :cond_f
    new-instance p1, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevBlob;->getType()I

    move-result v0

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw p1
.end method
