###### Class org.eclipse.jgit.lib.ObjectIdSerializer (org.eclipse.jgit.lib.ObjectIdSerializer)
.class public Lorg/eclipse/jgit/lib/ObjectIdSerializer;
.super Ljava/lang/Object;
.source "ObjectIdSerializer.java"


# static fields
.field private static final NON_NULL_MARKER:B = 0x1t

.field private static final NULL_MARKER:B


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static read(Ljava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 99
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    int-to-byte v0, v0

    if-eqz v0, :cond_24

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    .line 104
    invoke-static {p0}, Lorg/eclipse/jgit/lib/ObjectIdSerializer;->readWithoutMarker(Ljava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0

    .line 106
    :cond_f
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid flag before ObjectId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_24
    const/4 p0, 0x0

    return-object p0
.end method

.method public static readWithoutMarker(Ljava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x14

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 123
    invoke-static {p0, v1, v2, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 124
    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0
.end method

.method public static write(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3
    .param p1    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_a

    const/4 v0, 0x1

    .line 62
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    .line 63
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdSerializer;->writeWithoutMarker(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_e

    :cond_a
    const/4 p1, 0x0

    .line 65
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    :goto_e
    return-void
.end method

.method public static writeWithoutMarker(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/lib/AnyObjectId;->copyRawTo(Ljava/io/OutputStream;)V

    return-void
.end method
