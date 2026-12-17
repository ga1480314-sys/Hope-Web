###### Class org.eclipse.jgit.util.io.MessageWriter (org.eclipse.jgit.util.io.MessageWriter)
.class public Lorg/eclipse/jgit/util/io/MessageWriter;
.super Ljava/io/Writer;
.source "MessageWriter.java"


# instance fields
.field private final buf:Ljava/io/ByteArrayOutputStream;

.field private final enc:Ljava/io/OutputStreamWriter;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 49
    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    .line 50
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/io/MessageWriter;->buf:Ljava/io/ByteArrayOutputStream;

    .line 51
    new-instance v0, Ljava/io/OutputStreamWriter;

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/MessageWriter;->getRawStream()Ljava/io/OutputStream;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    iput-object v0, p0, Lorg/eclipse/jgit/util/io/MessageWriter;->enc:Ljava/io/OutputStreamWriter;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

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

.method public getRawStream()Ljava/io/OutputStream;
    .registers 2

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/MessageWriter;->buf:Ljava/io/ByteArrayOutputStream;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 90
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/MessageWriter;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public write([CII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/MessageWriter;->buf:Ljava/io/ByteArrayOutputStream;

    monitor-enter v0

    .line 58
    :try_start_3
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/MessageWriter;->enc:Ljava/io/OutputStreamWriter;

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/OutputStreamWriter;->write([CII)V

    .line 59
    iget-object p1, p0, Lorg/eclipse/jgit/util/io/MessageWriter;->enc:Ljava/io/OutputStreamWriter;

    invoke-virtual {p1}, Ljava/io/OutputStreamWriter;->flush()V

    .line 57
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method
