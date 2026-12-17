###### Class kellinwood.zipio.ZioEntryInputStream (kellinwood.zipio.ZioEntryInputStream)
.class public Lkellinwood/zipio/ZioEntryInputStream;
.super Ljava/io/InputStream;
.source "ZioEntryInputStream.java"


# instance fields
.field debug:Z

.field log:Lkellinwood/logging/LoggerInterface;

.field monitor:Ljava/io/OutputStream;

.field offset:I

.field raf:Ljava/io/RandomAccessFile;

.field returnDummyByte:Z

.field size:I


# direct methods
.method public constructor <init>(Lkellinwood/zipio/ZioEntry;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->returnDummyByte:Z

    const/4 v1, 0x0

    .line 36
    iput-object v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->monitor:Ljava/io/OutputStream;

    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkellinwood/logging/LoggerManager;->getLogger(Ljava/lang/String;)Lkellinwood/logging/LoggerInterface;

    move-result-object v1

    iput-object v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->log:Lkellinwood/logging/LoggerInterface;

    .line 41
    invoke-interface {v1}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    move-result v1

    iput-boolean v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->debug:Z

    .line 42
    iput v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->offset:I

    .line 43
    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getCompressedSize()I

    move-result v1

    iput v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->size:I

    .line 44
    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getZipInput()Lkellinwood/zipio/ZipInput;

    move-result-object v1

    iget-object v1, v1, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    iput-object v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->raf:Ljava/io/RandomAccessFile;

    .line 45
    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getDataPosition()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-ltz v1, :cond_5d

    .line 47
    iget-boolean v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->debug:Z

    if-eqz v1, :cond_53

    iget-object v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->log:Lkellinwood/logging/LoggerInterface;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getDataPosition()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v0, "Seeking to %d"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 48
    :cond_53
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getDataPosition()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    goto :goto_60

    .line 53
    :cond_5d
    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->readLocalHeader()V

    :goto_60
    return-void
.end method

.method private readBytes([BII)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    iget v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->size:I

    iget v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->offset:I

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_14

    .line 110
    iget-boolean p3, p0, Lkellinwood/zipio/ZioEntryInputStream;->returnDummyByte:Z

    if-eqz p3, :cond_12

    .line 111
    iput-boolean v2, p0, Lkellinwood/zipio/ZioEntryInputStream;->returnDummyByte:Z

    .line 112
    aput-byte v2, p1, p2

    return v1

    :cond_12
    const/4 p1, -0x1

    return p1

    .line 117
    :cond_14
    invoke-virtual {p0}, Lkellinwood/zipio/ZioEntryInputStream;->available()I

    move-result v0

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 118
    iget-object v3, p0, Lkellinwood/zipio/ZioEntryInputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, p1, p2, v0}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v0

    if-lez v0, :cond_30

    .line 120
    iget-object v3, p0, Lkellinwood/zipio/ZioEntryInputStream;->monitor:Ljava/io/OutputStream;

    if-eqz v3, :cond_2b

    invoke-virtual {v3, p1, p2, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 121
    :cond_2b
    iget p1, p0, Lkellinwood/zipio/ZioEntryInputStream;->offset:I

    add-int/2addr p1, v0

    iput p1, p0, Lkellinwood/zipio/ZioEntryInputStream;->offset:I

    .line 123
    :cond_30
    iget-boolean p1, p0, Lkellinwood/zipio/ZioEntryInputStream;->debug:Z

    if-eqz p1, :cond_55

    iget-object p1, p0, Lkellinwood/zipio/ZioEntryInputStream;->log:Lkellinwood/logging/LoggerInterface;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v3, v1

    const/4 p2, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v3, p2

    const-string p2, "Read %d bytes for read(b,%d,%d)"

    invoke-static {p2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    :cond_55
    return v0
.end method


# virtual methods
.method public available()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    iget v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->size:I

    iget v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->offset:I

    sub-int/2addr v0, v1

    .line 79
    iget-boolean v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->debug:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->log:Lkellinwood/logging/LoggerInterface;

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const-string v4, "Available = %d"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    :cond_1e
    if-nez v0, :cond_25

    .line 80
    iget-boolean v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->returnDummyByte:Z

    if-eqz v1, :cond_25

    return v2

    :cond_25
    return v0
.end method

.method public close()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public markSupported()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    iget v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->size:I

    iget v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->offset:I

    sub-int/2addr v0, v1

    if-nez v0, :cond_11

    .line 87
    iget-boolean v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->returnDummyByte:Z

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    .line 88
    iput-boolean v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->returnDummyByte:Z

    return v0

    :cond_f
    const/4 v0, -0x1

    return v0

    .line 93
    :cond_11
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    if-ltz v0, :cond_32

    .line 95
    iget-object v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->monitor:Ljava/io/OutputStream;

    if-eqz v1, :cond_20

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 96
    :cond_20
    iget-boolean v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->debug:Z

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->log:Lkellinwood/logging/LoggerInterface;

    const-string v2, "Read 1 byte"

    invoke-interface {v1, v2}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 97
    :cond_2b
    iget v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->offset:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->offset:I

    goto :goto_3d

    .line 99
    :cond_32
    iget-boolean v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->debug:Z

    if-eqz v1, :cond_3d

    iget-object v1, p0, Lkellinwood/zipio/ZioEntryInputStream;->log:Lkellinwood/logging/LoggerInterface;

    const-string v2, "Read 0 bytes"

    invoke-interface {v1, v2}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    :cond_3d
    :goto_3d
    return v0
.end method

.method public read([B)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 129
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lkellinwood/zipio/ZioEntryInputStream;->readBytes([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    invoke-direct {p0, p1, p2, p3}, Lkellinwood/zipio/ZioEntryInputStream;->readBytes([BII)I

    move-result p1

    return p1
.end method

.method public setMonitorStream(Ljava/io/OutputStream;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lkellinwood/zipio/ZioEntryInputStream;->monitor:Ljava/io/OutputStream;

    return-void
.end method

.method public setReturnDummyByte(Z)V
    .registers 2

    .line 59
    iput-boolean p1, p0, Lkellinwood/zipio/ZioEntryInputStream;->returnDummyByte:Z

    return-void
.end method

.method public skip(J)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    invoke-virtual {p0}, Lkellinwood/zipio/ZioEntryInputStream;->available()I

    move-result v0

    int-to-long v0, v0

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    .line 135
    iget-object v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v1

    add-long/2addr v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 136
    iget-boolean v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->debug:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lkellinwood/zipio/ZioEntryInputStream;->log:Lkellinwood/logging/LoggerInterface;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "Skipped %d bytes"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    :cond_2c
    return-wide p1
.end method
