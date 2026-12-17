###### Class kellinwood.zipio.ZioEntryOutputStream (kellinwood.zipio.ZioEntryOutputStream)
.class public Lkellinwood/zipio/ZioEntryOutputStream;
.super Ljava/io/OutputStream;
.source "ZioEntryOutputStream.java"


# instance fields
.field crc:Ljava/util/zip/CRC32;

.field crcValue:I

.field downstream:Ljava/io/OutputStream;

.field size:I

.field wrapped:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(ILjava/io/OutputStream;)V
    .registers 6

    .line 33
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->size:I

    .line 27
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v1, p0, Lkellinwood/zipio/ZioEntryOutputStream;->crc:Ljava/util/zip/CRC32;

    .line 28
    iput v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->crcValue:I

    .line 34
    iput-object p2, p0, Lkellinwood/zipio/ZioEntryOutputStream;->wrapped:Ljava/io/OutputStream;

    if-eqz p1, :cond_23

    .line 36
    new-instance p1, Ljava/util/zip/DeflaterOutputStream;

    new-instance v0, Ljava/util/zip/Deflater;

    const/16 v1, 0x9

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/util/zip/Deflater;-><init>(IZ)V

    invoke-direct {p1, p2, v0}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V

    iput-object p1, p0, Lkellinwood/zipio/ZioEntryOutputStream;->downstream:Ljava/io/OutputStream;

    goto :goto_25

    .line 37
    :cond_23
    iput-object p2, p0, Lkellinwood/zipio/ZioEntryOutputStream;->downstream:Ljava/io/OutputStream;

    :goto_25
    return-void
.end method


# virtual methods
.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->downstream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 42
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->downstream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 43
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->crcValue:I

    return-void
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->downstream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public getCRC()I
    .registers 2

    .line 47
    iget v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->crcValue:I

    return v0
.end method

.method public getSize()I
    .registers 2

    .line 73
    iget v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->size:I

    return v0
.end method

.method public getWrappedStream()Ljava/io/OutputStream;
    .registers 2

    .line 78
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->wrapped:Ljava/io/OutputStream;

    return-object v0
.end method

.method public write(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->downstream:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 68
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1}, Ljava/util/zip/CRC32;->update(I)V

    .line 69
    iget p1, p0, Lkellinwood/zipio/ZioEntryOutputStream;->size:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lkellinwood/zipio/ZioEntryOutputStream;->size:I

    return-void
.end method

.method public write([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->downstream:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 56
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1}, Ljava/util/zip/CRC32;->update([B)V

    .line 57
    iget v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->size:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->size:I

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->downstream:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 62
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryOutputStream;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 63
    iget p1, p0, Lkellinwood/zipio/ZioEntryOutputStream;->size:I

    add-int/2addr p1, p3

    iput p1, p0, Lkellinwood/zipio/ZioEntryOutputStream;->size:I

    return-void
.end method
