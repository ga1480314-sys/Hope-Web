###### Class org.eclipse.jgit.internal.storage.pack.PackOutputStream (org.eclipse.jgit.internal.storage.pack.PackOutputStream)
.class public final Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;
.super Ljava/io/OutputStream;
.source "PackOutputStream.java"


# static fields
.field private static final BYTES_TO_WRITE_BEFORE_CANCEL_CHECK:I = 0x20000


# instance fields
.field private checkCancelAt:J

.field private final copyBuffer:[B

.field private count:J

.field private final headerBuffer:[B

.field private final md:Ljava/security/MessageDigest;

.field private ofsDelta:Z

.field private final out:Ljava/io/OutputStream;

.field private final packWriter:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

.field private final writeMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;)V
    .registers 5

    .line 67
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 40
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->md:Ljava/security/MessageDigest;

    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 44
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    const/high16 v0, 0x10000

    new-array v0, v0, [B

    .line 46
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->copyBuffer:[B

    .line 69
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 70
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->out:Ljava/io/OutputStream;

    .line 71
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->packWriter:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    const-wide/32 p1, 0x20000

    .line 72
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->checkCancelAt:J

    return-void
.end method

.method private static final objectHeader(JI[B)I
    .registers 9

    const/4 v0, 0x4

    shl-int/2addr p2, v0

    int-to-long v1, p2

    const-wide/16 v3, 0xf

    and-long/2addr v3, p0

    or-long/2addr v1, v3

    long-to-int p2, v1

    int-to-byte p2, p2

    ushr-long/2addr p0, v0

    const/4 v0, 0x0

    :goto_b
    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-nez v1, :cond_16

    add-int/lit8 p0, v0, 0x1

    .line 182
    aput-byte p2, p3, v0

    return p0

    :cond_16
    add-int/lit8 v1, v0, 0x1

    or-int/lit16 p2, p2, 0x80

    int-to-byte p2, p2

    .line 179
    aput-byte p2, p3, v0

    const-wide/16 v2, 0x7f

    and-long/2addr v2, p0

    long-to-int p2, v2

    int-to-byte p2, p2

    const/4 v0, 0x7

    ushr-long/2addr p0, v0

    move v0, v1

    goto :goto_b
.end method

.method private static final ofsDelta(J[BI)I
    .registers 11

    .line 187
    invoke-static {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->ofsDeltaVarIntLength(J)I

    move-result v0

    add-int/2addr p3, v0

    add-int/lit8 v0, p3, -0x1

    const-wide/16 v1, 0x7f

    and-long v3, p0, v1

    long-to-int v3, v3

    int-to-byte v3, v3

    .line 189
    aput-byte v3, p2, v0

    :goto_f
    const/4 v3, 0x7

    ushr-long/2addr p0, v3

    const-wide/16 v3, 0x0

    cmp-long v3, p0, v3

    if-nez v3, :cond_18

    return p3

    :cond_18
    add-int/lit8 v0, v0, -0x1

    const-wide/16 v3, 0x1

    sub-long/2addr p0, v3

    and-long v3, p0, v1

    const-wide/16 v5, 0x80

    or-long/2addr v3, v5

    long-to-int v3, v3

    int-to-byte v3, v3

    .line 191
    aput-byte v3, p2, v0

    goto :goto_f
.end method

.method private static final ofsDeltaVarIntLength(J)I
    .registers 5

    const/4 v0, 0x1

    :goto_1
    const/4 v1, 0x7

    ushr-long/2addr p0, v1

    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-nez v1, :cond_a

    return v0

    :cond_a
    const-wide/16 v1, 0x1

    sub-long/2addr p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method


# virtual methods
.method endObject()V
    .registers 3

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    return-void
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public final getCopyBuffer()[B
    .registers 2

    .line 208
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->copyBuffer:[B

    return-object v0
.end method

.method final getDigest()[B
    .registers 2

    .line 226
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->md:Ljava/security/MessageDigest;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    return-object v0
.end method

.method public final length()J
    .registers 3

    .line 221
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->count:J

    return-wide v0
.end method

.method public final write(I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->count:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->count:J

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->md:Ljava/security/MessageDigest;

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->update(B)V

    return-void
.end method

.method public final write([BII)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-gtz p3, :cond_3

    return-void

    :cond_3
    const/high16 v0, 0x20000

    .line 88
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 89
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->count:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->count:J

    .line 91
    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->checkCancelAt:J

    cmp-long v1, v3, v1

    if-gtz v1, :cond_32

    .line 92
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v1

    if-nez v1, :cond_26

    .line 96
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->count:J

    const-wide/32 v3, 0x20000

    add-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->checkCancelAt:J

    goto :goto_32

    .line 93
    :cond_26
    new-instance p1, Ljava/io/IOException;

    .line 94
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->packingCancelledDuringObjectsWriting:Ljava/lang/String;

    .line 93
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 99
    :cond_32
    :goto_32
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, p1, p2, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 100
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->md:Ljava/security/MessageDigest;

    invoke-virtual {v1, p1, p2, v0}, Ljava/security/MessageDigest;->update([BII)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    goto :goto_0
.end method

.method final writeFileHeader(IJ)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    sget-object v0, Lorg/eclipse/jgit/lib/Constants;->PACK_SIGNATURE:[B

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    invoke-static {v0, v3, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 117
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    const/16 v0, 0x8

    long-to-int p2, p2

    invoke-static {p1, v0, p2}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 118
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    const/16 p2, 0xc

    invoke-virtual {p0, p1, v2, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    .line 119
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->packWriter:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->isDeltaBaseAsOffset()Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->ofsDelta:Z

    return-void
.end method

.method public final writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBase()Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    .line 161
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isWritten()Z

    move-result v2

    iget-boolean v3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->ofsDelta:Z

    and-int/2addr v2, v3

    if-eqz v2, :cond_2a

    const/4 p1, 0x6

    .line 162
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    invoke-static {p2, p3, p1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->objectHeader(JI[B)I

    move-result p1

    .line 163
    iget-wide p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->count:J

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide v2

    sub-long/2addr p2, v2

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    invoke-static {p2, p3, v0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->ofsDelta(J[BI)I

    move-result p1

    .line 164
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    invoke-virtual {p0, p2, v1, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    goto :goto_57

    .line 165
    :cond_2a
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isDeltaRepresentation()Z

    move-result v0

    if-eqz v0, :cond_48

    const/4 v0, 0x7

    .line 166
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    invoke-static {p2, p3, v0, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->objectHeader(JI[B)I

    move-result p2

    .line 167
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaBaseId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    invoke-virtual {p1, p3, p2}, Lorg/eclipse/jgit/lib/ObjectId;->copyRawTo([BI)V

    .line 168
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    add-int/lit8 p2, p2, 0x14

    invoke-virtual {p0, p1, v1, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    goto :goto_57

    .line 170
    :cond_48
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getType()I

    move-result p1

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    invoke-static {p2, p3, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->objectHeader(JI[B)I

    move-result p1

    .line 171
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->headerBuffer:[B

    invoke-virtual {p0, p2, v1, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    :goto_57
    return-void
.end method

.method public final writeObject(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->packWriter:Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeObject(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    return-void
.end method
