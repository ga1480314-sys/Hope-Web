###### Class kellinwood.zipio.ZipInput (kellinwood.zipio.ZipInput)
.class public Lkellinwood/zipio/ZipInput;
.super Ljava/lang/Object;
.source "ZipInput.java"


# static fields
.field static log:Lkellinwood/logging/LoggerInterface;


# instance fields
.field centralEnd:Lkellinwood/zipio/CentralEnd;

.field fileLength:J

.field in:Ljava/io/RandomAccessFile;

.field public inputFilename:Ljava/lang/String;

.field manifest:Ljava/util/jar/Manifest;

.field scanIterations:I

.field zioEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lkellinwood/zipio/ZioEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lkellinwood/zipio/ZipInput;->scanIterations:I

    .line 50
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lkellinwood/zipio/ZipInput;->zioEntries:Ljava/util/Map;

    .line 56
    iput-object p1, p0, Lkellinwood/zipio/ZipInput;->inputFilename:Ljava/lang/String;

    .line 57
    new-instance p1, Ljava/io/RandomAccessFile;

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lkellinwood/zipio/ZipInput;->inputFilename:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v1, "r"

    invoke-direct {p1, v0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    .line 58
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lkellinwood/zipio/ZipInput;->fileLength:J

    return-void
.end method

.method private doRead()V
    .registers 8

    const/16 v0, 0x100

    .line 150
    :try_start_2
    invoke-virtual {p0, v0}, Lkellinwood/zipio/ZipInput;->scanForEOCDR(I)J

    move-result-wide v0

    .line 151
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 152
    invoke-static {p0}, Lkellinwood/zipio/CentralEnd;->read(Lkellinwood/zipio/ZipInput;)Lkellinwood/zipio/CentralEnd;

    move-result-object v0

    iput-object v0, p0, Lkellinwood/zipio/ZipInput;->centralEnd:Lkellinwood/zipio/CentralEnd;

    .line 154
    invoke-static {}, Lkellinwood/zipio/ZipInput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    invoke-interface {v0}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_75

    .line 156
    invoke-static {}, Lkellinwood/zipio/ZipInput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v2

    const-string v3, "EOCD found in %d iterations"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    iget v6, p0, Lkellinwood/zipio/ZipInput;->scanIterations:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 157
    invoke-static {}, Lkellinwood/zipio/ZipInput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v2

    const-string v3, "Directory entries=%d, size=%d, offset=%d/0x%08x"

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Lkellinwood/zipio/ZipInput;->centralEnd:Lkellinwood/zipio/CentralEnd;

    iget-short v6, v6, Lkellinwood/zipio/CentralEnd;->totalCentralEntries:S

    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    aput-object v6, v5, v1

    iget-object v6, p0, Lkellinwood/zipio/ZipInput;->centralEnd:Lkellinwood/zipio/CentralEnd;

    iget v6, v6, Lkellinwood/zipio/CentralEnd;->centralDirectorySize:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v4

    iget-object v4, p0, Lkellinwood/zipio/ZipInput;->centralEnd:Lkellinwood/zipio/CentralEnd;

    iget v4, v4, Lkellinwood/zipio/CentralEnd;->centralStartOffset:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x2

    aput-object v4, v5, v6

    iget-object v4, p0, Lkellinwood/zipio/ZipInput;->centralEnd:Lkellinwood/zipio/CentralEnd;

    iget v4, v4, Lkellinwood/zipio/CentralEnd;->centralStartOffset:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x3

    aput-object v4, v5, v6

    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 160
    invoke-static {}, Lkellinwood/zipio/ZipInput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v2

    invoke-static {v2}, Lkellinwood/zipio/ZipListingHelper;->listHeader(Lkellinwood/logging/LoggerInterface;)V

    .line 163
    :cond_75
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    iget-object v3, p0, Lkellinwood/zipio/ZipInput;->centralEnd:Lkellinwood/zipio/CentralEnd;

    iget v3, v3, Lkellinwood/zipio/CentralEnd;->centralStartOffset:I

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 165
    :goto_7f
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->centralEnd:Lkellinwood/zipio/CentralEnd;

    iget-short v2, v2, Lkellinwood/zipio/CentralEnd;->totalCentralEntries:S

    if-ge v1, v2, :cond_a2

    .line 166
    invoke-static {p0}, Lkellinwood/zipio/ZioEntry;->read(Lkellinwood/zipio/ZipInput;)Lkellinwood/zipio/ZioEntry;

    move-result-object v2

    .line 167
    iget-object v3, p0, Lkellinwood/zipio/ZipInput;->zioEntries:Ljava/util/Map;

    invoke-virtual {v2}, Lkellinwood/zipio/ZioEntry;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_9b

    .line 168
    invoke-static {}, Lkellinwood/zipio/ZipInput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v3

    invoke-static {v3, v2}, Lkellinwood/zipio/ZipListingHelper;->listEntry(Lkellinwood/logging/LoggerInterface;Lkellinwood/zipio/ZioEntry;)V
    :try_end_9b
    .catchall {:try_start_2 .. :try_end_9b} :catchall_9e

    :cond_9b
    add-int/lit8 v1, v1, 0x1

    goto :goto_7f

    :catchall_9e
    move-exception v0

    .line 173
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_a2
    return-void
.end method

.method private static getLogger()Lkellinwood/logging/LoggerInterface;
    .registers 1

    .line 62
    sget-object v0, Lkellinwood/zipio/ZipInput;->log:Lkellinwood/logging/LoggerInterface;

    if-nez v0, :cond_10

    const-class v0, Lkellinwood/zipio/ZipInput;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkellinwood/logging/LoggerManager;->getLogger(Ljava/lang/String;)Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    sput-object v0, Lkellinwood/zipio/ZipInput;->log:Lkellinwood/logging/LoggerInterface;

    .line 63
    :cond_10
    sget-object v0, Lkellinwood/zipio/ZipInput;->log:Lkellinwood/logging/LoggerInterface;

    return-object v0
.end method

.method public static read(Ljava/lang/String;)Lkellinwood/zipio/ZipInput;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    new-instance v0, Lkellinwood/zipio/ZipInput;

    invoke-direct {v0, p0}, Lkellinwood/zipio/ZipInput;-><init>(Ljava/lang/String;)V

    .line 76
    invoke-direct {v0}, Lkellinwood/zipio/ZipInput;->doRead()V

    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 178
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_7

    :try_start_4
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_7

    :catchall_7
    :cond_7
    return-void
.end method

.method public getEntries()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lkellinwood/zipio/ZioEntry;",
            ">;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->zioEntries:Ljava/util/Map;

    return-object v0
.end method

.method public getEntry(Ljava/lang/String;)Lkellinwood/zipio/ZioEntry;
    .registers 3

    .line 82
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->zioEntries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkellinwood/zipio/ZioEntry;

    return-object p1
.end method

.method public getFileLength()J
    .registers 3

    .line 71
    iget-wide v0, p0, Lkellinwood/zipio/ZipInput;->fileLength:J

    return-wide v0
.end method

.method public getFilePointer()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    return-wide v0
.end method

.method public getFilename()Ljava/lang/String;
    .registers 2

    .line 67
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->inputFilename:Ljava/lang/String;

    return-object v0
.end method

.method public getManifest()Ljava/util/jar/Manifest;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->manifest:Ljava/util/jar/Manifest;

    if-nez v0, :cond_1b

    .line 112
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->zioEntries:Ljava/util/Map;

    const-string v1, "META-INF/MANIFEST.MF"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkellinwood/zipio/ZioEntry;

    if-eqz v0, :cond_1b

    .line 114
    new-instance v1, Ljava/util/jar/Manifest;

    invoke-virtual {v0}, Lkellinwood/zipio/ZioEntry;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/jar/Manifest;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lkellinwood/zipio/ZipInput;->manifest:Ljava/util/jar/Manifest;

    .line 117
    :cond_1b
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->manifest:Ljava/util/jar/Manifest;

    return-object v0
.end method

.method public list(Ljava/lang/String;)Ljava/util/Collection;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "/"

    .line 95
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 97
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_13
    new-array v0, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const-string p1, "^%s([^/]+/?).*"

    .line 99
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    .line 101
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 103
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->zioEntries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_31
    :goto_31
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 104
    invoke-virtual {p1, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 105
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-virtual {v3, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_31

    :cond_4f
    return-object v0

    .line 95
    :cond_50
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid path -- does not end with \'/\'"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p1

    return p1
.end method

.method public readByte()B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->readByte()B

    move-result v0

    return v0
.end method

.method public readBytes(I)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    new-array v0, p1, [B

    const/4 v1, 0x0

    :goto_3
    if-ge v1, p1, :cond_10

    .line 222
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readByte()B

    move-result v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_10
    return-object v0
.end method

.method public readInt()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x4

    if-ge v0, v2, :cond_12

    .line 196
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedByte()I

    move-result v2

    mul-int/lit8 v3, v0, 0x8

    shl-int/2addr v2, v3

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_12
    return v1
.end method

.method public readShort()S
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x2

    if-ge v0, v2, :cond_13

    .line 204
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedByte()I

    move-result v2

    mul-int/lit8 v3, v0, 0x8

    shl-int/2addr v2, v3

    or-int/2addr v1, v2

    int-to-short v1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_13
    return v1
.end method

.method public readString(I)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    new-array v0, p1, [B

    const/4 v1, 0x0

    :goto_3
    if-ge v1, p1, :cond_10

    .line 213
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readByte()B

    move-result v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 215
    :cond_10
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([B)V

    return-object p1
.end method

.method public scanForEOCDR(I)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-long v0, p1

    .line 125
    iget-wide v2, p0, Lkellinwood/zipio/ZipInput;->fileLength:J

    cmp-long v4, v0, v2

    if-gtz v4, :cond_56

    const/high16 v4, 0x10000

    if-gt p1, v4, :cond_56

    .line 127
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 129
    new-array v1, v0, [B

    .line 131
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    iget-wide v3, p0, Lkellinwood/zipio/ZipInput;->fileLength:J

    int-to-long v5, v0

    sub-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 133
    iget-object v2, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    add-int/lit8 v0, v0, -0x16

    :goto_22
    if-ltz v0, :cond_4f

    .line 136
    iget v2, p0, Lkellinwood/zipio/ZipInput;->scanIterations:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lkellinwood/zipio/ZipInput;->scanIterations:I

    .line 137
    aget-byte v2, v1, v0

    const/16 v3, 0x50

    if-ne v2, v3, :cond_4c

    add-int/lit8 v2, v0, 0x1

    aget-byte v2, v1, v2

    const/16 v3, 0x4b

    if-ne v2, v3, :cond_4c

    add-int/lit8 v2, v0, 0x2

    aget-byte v2, v1, v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_4c

    add-int/lit8 v2, v0, 0x3

    aget-byte v2, v1, v2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_4c

    .line 138
    iget-wide v1, p0, Lkellinwood/zipio/ZipInput;->fileLength:J

    sub-long/2addr v1, v5

    int-to-long v3, v0

    add-long/2addr v1, v3

    return-wide v1

    :cond_4c
    add-int/lit8 v0, v0, -0x1

    goto :goto_22

    :cond_4f
    mul-int/lit8 p1, p1, 0x2

    .line 142
    invoke-virtual {p0, p1}, Lkellinwood/zipio/ZipInput;->scanForEOCDR(I)J

    move-result-wide v0

    return-wide v0

    .line 125
    :cond_56
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "End of central directory not found in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lkellinwood/zipio/ZipInput;->inputFilename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public seek(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    iget-object v0, p0, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    return-void
.end method
