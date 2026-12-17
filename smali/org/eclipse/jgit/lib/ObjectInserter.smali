###### Class org.eclipse.jgit.lib.ObjectInserter (org.eclipse.jgit.lib.ObjectInserter)
.class public abstract Lorg/eclipse/jgit/lib/ObjectInserter;
.super Ljava/lang/Object;
.source "ObjectInserter.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/ObjectInserter$Filter;,
        Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;
    }
.end annotation


# instance fields
.field private final hasher:Lorg/eclipse/jgit/util/sha1/SHA1;

.field private tempBuffer:[B


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    invoke-static {}, Lorg/eclipse/jgit/util/sha1/SHA1;->newInstance()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectInserter;->hasher:Lorg/eclipse/jgit/util/sha1/SHA1;

    return-void
.end method


# virtual methods
.method protected buffer()[B
    .registers 2

    .line 183
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectInserter;->tempBuffer:[B

    if-nez v0, :cond_a

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 185
    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectInserter;->tempBuffer:[B

    :cond_a
    return-object v0
.end method

.method public abstract close()V
.end method

.method protected digest()Lorg/eclipse/jgit/util/sha1/SHA1;
    .registers 2

    .line 196
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectInserter;->hasher:Lorg/eclipse/jgit/util/sha1/SHA1;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->reset()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    return-object v0
.end method

.method public abstract flush()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public idFor(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    invoke-static {}, Lorg/eclipse/jgit/util/sha1/SHA1;->newInstance()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    .line 252
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encodedTypeString(I)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/16 p1, 0x20

    .line 253
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 254
    invoke-static {p2, p3}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/4 p1, 0x0

    .line 255
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 256
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter;->buffer()[B

    move-result-object v1

    :goto_1f
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-gtz v2, :cond_2a

    .line 264
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 258
    :cond_2a
    array-length v2, v1

    int-to-long v2, v2

    invoke-static {p2, p3, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {p4, v1, p1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-ltz v2, :cond_3d

    .line 261
    invoke-virtual {v0, v1, p1, v2}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    int-to-long v2, v2

    sub-long/2addr p2, v2

    goto :goto_1f

    .line 260
    :cond_3d
    new-instance p1, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEndOfInput:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5

    const/4 v0, 0x0

    .line 209
    array-length v1, p2

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/lib/ObjectInserter;->idFor(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public idFor(I[BII)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 8

    .line 226
    invoke-static {}, Lorg/eclipse/jgit/util/sha1/SHA1;->newInstance()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    .line 227
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encodedTypeString(I)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/16 p1, 0x20

    .line 228
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    int-to-long v1, p4

    .line 229
    invoke-static {v1, v2}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/4 p1, 0x0

    .line 230
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 231
    invoke-virtual {v0, p2, p3, p4}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    .line 232
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public idFor(Lorg/eclipse/jgit/lib/TreeFormatter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 275
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/lib/TreeFormatter;->computeId(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public abstract insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 333
    array-length v1, p2

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public insert(I[BII)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-long v0, p4

    .line 353
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p2, p3, p4}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-virtual {p0, p1, v0, v1, v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public final insert(Lorg/eclipse/jgit/lib/CommitBuilder;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 304
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/CommitBuilder;->build()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public final insert(Lorg/eclipse/jgit/lib/TagBuilder;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 317
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/TagBuilder;->build()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public final insert(Lorg/eclipse/jgit/lib/TreeFormatter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 291
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/lib/TreeFormatter;->insertTo(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public abstract newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract newReader()Lorg/eclipse/jgit/lib/ObjectReader;
.end method

###### Class org.eclipse.jgit.lib.ObjectInserter.Filter (org.eclipse.jgit.lib.ObjectInserter$Filter)
.class public abstract Lorg/eclipse/jgit/lib/ObjectInserter$Filter;
.super Lorg/eclipse/jgit/lib/ObjectInserter;
.source "ObjectInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectInserter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Filter"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 68
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectInserter;-><init>()V

    return-void
.end method


# virtual methods
.method protected buffer()[B
    .registers 2

    .line 74
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->buffer()[B

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .registers 2

    .line 143
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    return-void
.end method

.method protected abstract delegate()Lorg/eclipse/jgit/lib/ObjectInserter;
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V

    return-void
.end method

.method public idFor(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/ObjectInserter;->idFor(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4

    .line 79
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public idFor(I[BII)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6

    .line 84
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/ObjectInserter;->idFor(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public idFor(Lorg/eclipse/jgit/lib/TreeFormatter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3

    .line 95
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->idFor(Lorg/eclipse/jgit/lib/TreeFormatter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public insert(I[BII)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;

    move-result-object p1

    return-object p1
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 3

    .line 122
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    .line 123
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectInserter$Filter$1;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/lib/ObjectInserter$Filter$1;-><init>(Lorg/eclipse/jgit/lib/ObjectInserter$Filter;Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-object v1
.end method

###### Class org.eclipse.jgit.lib.ObjectInserter.Filter.AnonymousClass1 (org.eclipse.jgit.lib.ObjectInserter$Filter$1)
.class Lorg/eclipse/jgit/lib/ObjectInserter$Filter$1;
.super Lorg/eclipse/jgit/lib/ObjectReader$Filter;
.source "ObjectInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/lib/ObjectInserter$Filter;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/lib/ObjectInserter$Filter;

.field private final synthetic val$dr:Lorg/eclipse/jgit/lib/ObjectReader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectInserter$Filter;Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 3

    .line 123
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectInserter$Filter$1;->this$1:Lorg/eclipse/jgit/lib/ObjectInserter$Filter;

    iput-object p2, p0, Lorg/eclipse/jgit/lib/ObjectInserter$Filter$1;->val$dr:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;-><init>()V

    return-void
.end method


# virtual methods
.method protected delegate()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectInserter$Filter$1;->val$dr:Lorg/eclipse/jgit/lib/ObjectReader;

    return-object v0
.end method

.method public getCreatedFromInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectInserter$Filter$1;->this$1:Lorg/eclipse/jgit/lib/ObjectInserter$Filter;

    return-object v0
.end method

###### Class org.eclipse.jgit.lib.ObjectInserter.Formatter (org.eclipse.jgit.lib.ObjectInserter$Formatter)
.class public Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;
.super Lorg/eclipse/jgit/lib/ObjectInserter;
.source "ObjectInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectInserter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Formatter"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectInserter;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public flush()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 53
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
