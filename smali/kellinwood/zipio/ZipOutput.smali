###### Class kellinwood.zipio.ZipOutput (kellinwood.zipio.ZipOutput)
.class public Lkellinwood/zipio/ZipOutput;
.super Ljava/lang/Object;
.source "ZipOutput.java"


# static fields
.field static log:Lkellinwood/logging/LoggerInterface;


# instance fields
.field entriesWritten:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkellinwood/zipio/ZioEntry;",
            ">;"
        }
    .end annotation
.end field

.field filePointer:I

.field namesWritten:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field out:Ljava/io/OutputStream;

.field outputFilename:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    const/4 v0, 0x0

    .line 39
    iput v0, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    .line 41
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->entriesWritten:Ljava/util/List;

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->namesWritten:Ljava/util/Set;

    .line 53
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->outputFilename:Ljava/lang/String;

    .line 55
    invoke-direct {p0, p1}, Lkellinwood/zipio/ZipOutput;->init(Ljava/io/File;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    const/4 v0, 0x0

    .line 39
    iput v0, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    .line 41
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->entriesWritten:Ljava/util/List;

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->namesWritten:Ljava/util/Set;

    .line 68
    iput-object p1, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    const/4 v0, 0x0

    .line 39
    iput v0, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    .line 41
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->entriesWritten:Ljava/util/List;

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->namesWritten:Ljava/util/Set;

    .line 46
    iput-object p1, p0, Lkellinwood/zipio/ZipOutput;->outputFilename:Ljava/lang/String;

    .line 47
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lkellinwood/zipio/ZipOutput;->outputFilename:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 48
    invoke-direct {p0, p1}, Lkellinwood/zipio/ZipOutput;->init(Ljava/io/File;)V

    return-void
.end method

.method private static getLogger()Lkellinwood/logging/LoggerInterface;
    .registers 1

    .line 72
    sget-object v0, Lkellinwood/zipio/ZipOutput;->log:Lkellinwood/logging/LoggerInterface;

    if-nez v0, :cond_10

    const-class v0, Lkellinwood/zipio/ZipOutput;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkellinwood/logging/LoggerManager;->getLogger(Ljava/lang/String;)Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    sput-object v0, Lkellinwood/zipio/ZipOutput;->log:Lkellinwood/logging/LoggerInterface;

    .line 73
    :cond_10
    sget-object v0, Lkellinwood/zipio/ZipOutput;->log:Lkellinwood/logging/LoggerInterface;

    return-object v0
.end method

.method private init(Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 61
    :cond_9
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    .line 62
    invoke-static {}, Lkellinwood/zipio/ZipOutput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object p1

    invoke-interface {p1}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    move-result p1

    if-eqz p1, :cond_21

    invoke-static {}, Lkellinwood/zipio/ZipOutput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object p1

    invoke-static {p1}, Lkellinwood/zipio/ZipListingHelper;->listHeader(Lkellinwood/logging/LoggerInterface;)V

    :cond_21
    return-void
.end method


# virtual methods
.method public close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    new-instance v0, Lkellinwood/zipio/CentralEnd;

    invoke-direct {v0}, Lkellinwood/zipio/CentralEnd;-><init>()V

    .line 95
    invoke-virtual {p0}, Lkellinwood/zipio/ZipOutput;->getFilePointer()I

    move-result v1

    iput v1, v0, Lkellinwood/zipio/CentralEnd;->centralStartOffset:I

    .line 96
    iget-object v1, p0, Lkellinwood/zipio/ZipOutput;->entriesWritten:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-short v1, v1

    iput-short v1, v0, Lkellinwood/zipio/CentralEnd;->totalCentralEntries:S

    iput-short v1, v0, Lkellinwood/zipio/CentralEnd;->numCentralEntries:S

    .line 98
    iget-object v1, p0, Lkellinwood/zipio/ZipOutput;->entriesWritten:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkellinwood/zipio/ZioEntry;

    .line 99
    invoke-virtual {v2, p0}, Lkellinwood/zipio/ZioEntry;->write(Lkellinwood/zipio/ZipOutput;)V

    goto :goto_1c

    .line 102
    :cond_2c
    invoke-virtual {p0}, Lkellinwood/zipio/ZipOutput;->getFilePointer()I

    move-result v1

    iget v2, v0, Lkellinwood/zipio/CentralEnd;->centralStartOffset:I

    sub-int/2addr v1, v2

    iput v1, v0, Lkellinwood/zipio/CentralEnd;->centralDirectorySize:I

    const-string v1, ""

    .line 103
    iput-object v1, v0, Lkellinwood/zipio/CentralEnd;->fileComment:Ljava/lang/String;

    .line 105
    invoke-virtual {v0, p0}, Lkellinwood/zipio/CentralEnd;->write(Lkellinwood/zipio/ZipOutput;)V

    .line 107
    iget-object v0, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    if-eqz v0, :cond_43

    :try_start_40
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_43

    :catchall_43
    :cond_43
    return-void
.end method

.method public getFilePointer()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    iget v0, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    return v0
.end method

.method public write(Lkellinwood/zipio/ZioEntry;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getName()Ljava/lang/String;

    move-result-object v0

    .line 78
    iget-object v1, p0, Lkellinwood/zipio/ZipOutput;->namesWritten:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 79
    invoke-static {}, Lkellinwood/zipio/ZipOutput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Skipping duplicate file in output: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lkellinwood/logging/LoggerInterface;->warning(Ljava/lang/String;)V

    return-void

    .line 82
    :cond_23
    invoke-virtual {p1, p0}, Lkellinwood/zipio/ZioEntry;->writeLocalEntry(Lkellinwood/zipio/ZipOutput;)V

    .line 83
    iget-object v1, p0, Lkellinwood/zipio/ZipOutput;->entriesWritten:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    iget-object v1, p0, Lkellinwood/zipio/ZipOutput;->namesWritten:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 85
    invoke-static {}, Lkellinwood/zipio/ZipOutput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    invoke-interface {v0}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-static {}, Lkellinwood/zipio/ZipOutput;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    invoke-static {v0, p1}, Lkellinwood/zipio/ZipListingHelper;->listEntry(Lkellinwood/logging/LoggerInterface;Lkellinwood/zipio/ZioEntry;)V

    :cond_41
    return-void
.end method

.method public writeBytes([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 145
    iget v0, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    return-void
.end method

.method public writeBytes([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 151
    iget p1, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    add-int/2addr p1, p3

    iput p1, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    return-void
.end method

.method public writeInt(I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v0, :cond_10

    and-int/lit16 v3, p1, 0xff

    int-to-byte v3, v3

    .line 118
    aput-byte v3, v1, v2

    shr-int/lit8 p1, p1, 0x8

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 121
    :cond_10
    iget-object p1, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    .line 122
    iget p1, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    add-int/2addr p1, v0

    iput p1, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    return-void
.end method

.method public writeShort(S)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v0, :cond_11

    and-int/lit16 v3, p1, 0xff

    int-to-byte v3, v3

    .line 128
    aput-byte v3, v1, v2

    shr-int/lit8 p1, p1, 0x8

    int-to-short p1, p1

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 131
    :cond_11
    iget-object p1, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    .line 132
    iget p1, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    add-int/2addr p1, v0

    iput p1, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    return-void
.end method

.method public writeString(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    .line 138
    iget-object v0, p0, Lkellinwood/zipio/ZipOutput;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 139
    iget v0, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lkellinwood/zipio/ZipOutput;->filePointer:I

    return-void
.end method
