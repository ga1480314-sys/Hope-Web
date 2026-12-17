###### Class kellinwood.zipio.ZioEntry (kellinwood.zipio.ZioEntry)
.class public Lkellinwood/zipio/ZioEntry;
.super Ljava/lang/Object;
.source "ZioEntry.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field private static alignBytes:[B

.field private static log:Lkellinwood/logging/LoggerInterface;


# instance fields
.field private compressedSize:I

.field private compression:S

.field private crc32:I

.field private data:[B

.field private dataPosition:J

.field private diskNumberStart:S

.field private entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

.field private externalAttributes:I

.field private extraData:[B

.field private fileComment:Ljava/lang/String;

.field private filename:Ljava/lang/String;

.field private generalPurposeBits:S

.field private internalAttributes:S

.field private localHeaderOffset:I

.field private modificationDate:S

.field private modificationTime:S

.field private numAlignBytes:S

.field private size:I

.field private versionMadeBy:S

.field private versionRequired:S

.field private zipInput:Lkellinwood/zipio/ZipInput;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 61
    sput-object v0, Lkellinwood/zipio/ZioEntry;->alignBytes:[B

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-short v0, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    const-wide/16 v1, -0x1

    .line 56
    iput-wide v1, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    const/4 v1, 0x0

    .line 57
    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    .line 58
    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    .line 75
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    const-string p1, ""

    .line 76
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->fileComment:Ljava/lang/String;

    const/16 p1, 0x8

    .line 77
    iput-short p1, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    new-array p1, v0, [B

    .line 78
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    .line 79
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lkellinwood/zipio/ZioEntry;->setTime(J)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-short v0, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    const-wide/16 v1, -0x1

    .line 56
    iput-wide v1, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    const/4 v1, 0x0

    .line 57
    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    .line 58
    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    .line 86
    new-instance v1, Lkellinwood/zipio/ZipInput;

    invoke-direct {v1, p2}, Lkellinwood/zipio/ZipInput;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    .line 87
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    const-string p1, ""

    .line 88
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->fileComment:Ljava/lang/String;

    .line 89
    iput-short v0, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    .line 90
    invoke-virtual {v1}, Lkellinwood/zipio/ZipInput;->getFileLength()J

    move-result-wide v1

    long-to-int p1, v1

    iput p1, p0, Lkellinwood/zipio/ZioEntry;->size:I

    .line 91
    iput p1, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    .line 93
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object p1

    invoke-interface {p1}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 94
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object p1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, v0

    iget v2, p0, Lkellinwood/zipio/ZioEntry;->size:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "Computing CRC for %s, size=%d"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 97
    :cond_4c
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    const/16 v1, 0x1fa0

    new-array v2, v1, [B

    move v3, v0

    .line 102
    :cond_56
    :goto_56
    iget v4, p0, Lkellinwood/zipio/ZioEntry;->size:I

    if-eq v3, v4, :cond_6c

    .line 103
    iget-object v5, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    sub-int/2addr v4, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v5, v2, v0, v4}, Lkellinwood/zipio/ZipInput;->read([BII)I

    move-result v4

    if-lez v4, :cond_56

    .line 105
    invoke-virtual {p1, v2, v0, v4}, Ljava/util/zip/CRC32;->update([BII)V

    add-int/2addr v3, v4

    goto :goto_56

    .line 110
    :cond_6c
    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    long-to-int p1, v1

    iput p1, p0, Lkellinwood/zipio/ZioEntry;->crc32:I

    .line 112
    iget-object p1, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v1, v2}, Lkellinwood/zipio/ZipInput;->seek(J)V

    .line 113
    iput-wide v1, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    new-array p1, v0, [B

    .line 114
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    .line 115
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lkellinwood/zipio/ZioEntry;->setTime(J)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;SIII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-short v0, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    const-wide/16 v1, -0x1

    .line 56
    iput-wide v1, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    const/4 v1, 0x0

    .line 57
    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    .line 58
    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    .line 123
    new-instance v1, Lkellinwood/zipio/ZipInput;

    invoke-direct {v1, p2}, Lkellinwood/zipio/ZipInput;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    .line 124
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    const-string p1, ""

    .line 125
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->fileComment:Ljava/lang/String;

    .line 126
    iput-short p3, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    .line 127
    iput p4, p0, Lkellinwood/zipio/ZioEntry;->crc32:I

    .line 128
    iput p5, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    .line 129
    iput p6, p0, Lkellinwood/zipio/ZioEntry;->size:I

    const-wide/16 p3, 0x0

    .line 130
    iput-wide p3, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    new-array p1, v0, [B

    .line 131
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    .line 132
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lkellinwood/zipio/ZioEntry;->setTime(J)V

    return-void
.end method

.method public constructor <init>(Lkellinwood/zipio/ZipInput;)V
    .registers 4

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-short v0, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    const-wide/16 v0, -0x1

    .line 56
    iput-wide v0, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    .line 58
    iput-object v0, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    .line 66
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    return-void
.end method

.method private doRead(Lkellinwood/zipio/ZipInput;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 340
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    invoke-interface {v0}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    move-result v0

    .line 343
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/ZioEntry;->versionMadeBy:S

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_25

    .line 344
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v3

    const-string v1, "Version made by: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 347
    :cond_25
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/ZioEntry;->versionRequired:S

    if-eqz v0, :cond_40

    .line 348
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v3

    const-string v1, "Version required: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 351
    :cond_40
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/ZioEntry;->generalPurposeBits:S

    if-eqz v0, :cond_5b

    .line 352
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v3

    const-string v1, "General purpose bits: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 354
    :cond_5b
    iget-short v1, p0, Lkellinwood/zipio/ZioEntry;->generalPurposeBits:S

    const v4, 0xf7f1

    and-int/2addr v1, v4

    if-nez v1, :cond_210

    .line 359
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    if-eqz v0, :cond_7e

    .line 360
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v3

    const-string v1, "Compression: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 363
    :cond_7e
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/ZioEntry;->modificationTime:S

    if-eqz v0, :cond_99

    .line 364
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v3

    const-string v1, "Modification time: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 367
    :cond_99
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/ZioEntry;->modificationDate:S

    if-eqz v0, :cond_b4

    .line 368
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v3

    const-string v1, "Modification date: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 371
    :cond_b4
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v1

    iput v1, p0, Lkellinwood/zipio/ZioEntry;->crc32:I

    if-eqz v0, :cond_cf

    .line 372
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v3

    const-string v1, "CRC-32: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 375
    :cond_cf
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v1

    iput v1, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    if-eqz v0, :cond_ea

    .line 376
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v3

    const-string v1, "Compressed size: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 379
    :cond_ea
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v1

    iput v1, p0, Lkellinwood/zipio/ZioEntry;->size:I

    if-eqz v0, :cond_105

    .line 380
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v3

    const-string v1, "Size: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 383
    :cond_105
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    if-eqz v0, :cond_11e

    .line 384
    sget-object v4, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    aput-object v6, v5, v3

    const-string v6, "File name length: 0x%04x"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 387
    :cond_11e
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v4

    if-eqz v0, :cond_137

    .line 388
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v7

    aput-object v7, v6, v3

    const-string v7, "Extra length: 0x%04x"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 390
    :cond_137
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v5

    if-eqz v0, :cond_150

    .line 391
    sget-object v6, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v7, v2, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v8

    aput-object v8, v7, v3

    const-string v8, "File comment length: 0x%04x"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 393
    :cond_150
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v6

    iput-short v6, p0, Lkellinwood/zipio/ZioEntry;->diskNumberStart:S

    if-eqz v0, :cond_16b

    .line 394
    sget-object v7, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v8, v2, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    aput-object v6, v8, v3

    const-string v6, "Disk number start: 0x%04x"

    invoke-static {v6, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v7, v6}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 396
    :cond_16b
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v6

    iput-short v6, p0, Lkellinwood/zipio/ZioEntry;->internalAttributes:S

    if-eqz v0, :cond_186

    .line 397
    sget-object v7, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v8, v2, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    aput-object v6, v8, v3

    const-string v6, "Internal attributes: 0x%04x"

    invoke-static {v6, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v7, v6}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 399
    :cond_186
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v6

    iput v6, p0, Lkellinwood/zipio/ZioEntry;->externalAttributes:I

    if-eqz v0, :cond_1a1

    .line 400
    sget-object v7, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v8, v2, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v8, v3

    const-string v6, "External attributes: 0x%08x"

    invoke-static {v6, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v7, v6}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 402
    :cond_1a1
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v6

    iput v6, p0, Lkellinwood/zipio/ZioEntry;->localHeaderOffset:I

    if-eqz v0, :cond_1bc

    .line 403
    sget-object v7, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v3

    const-string v6, "Local header offset: 0x%08x"

    invoke-static {v6, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v7, v2}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 406
    :cond_1bc
    invoke-virtual {p1, v1}, Lkellinwood/zipio/ZipInput;->readString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    if-eqz v0, :cond_1da

    .line 407
    sget-object v1, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "Filename: "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 409
    :cond_1da
    invoke-virtual {p1, v4}, Lkellinwood/zipio/ZipInput;->readBytes(I)[B

    move-result-object v1

    iput-object v1, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    .line 411
    invoke-virtual {p1, v5}, Lkellinwood/zipio/ZipInput;->readString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->fileComment:Ljava/lang/String;

    if-eqz v0, :cond_1fe

    .line 412
    sget-object p1, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File comment: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lkellinwood/zipio/ZioEntry;->fileComment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 414
    :cond_1fe
    iget-short p1, p0, Lkellinwood/zipio/ZioEntry;->generalPurposeBits:S

    and-int/lit16 p1, p1, 0x800

    int-to-short p1, p1

    iput-short p1, p0, Lkellinwood/zipio/ZioEntry;->generalPurposeBits:S

    .line 417
    iget p1, p0, Lkellinwood/zipio/ZioEntry;->size:I

    if-nez p1, :cond_20f

    .line 418
    iput v3, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    .line 419
    iput-short v3, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    .line 420
    iput v3, p0, Lkellinwood/zipio/ZioEntry;->crc32:I

    :cond_20f
    return-void

    .line 355
    :cond_210
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can\'t handle general purpose bits == "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-array v1, v2, [Ljava/lang/Object;

    iget-short v2, p0, Lkellinwood/zipio/ZioEntry;->generalPurposeBits:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "0x%04x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static getLogger()Lkellinwood/logging/LoggerInterface;
    .registers 1

    .line 70
    sget-object v0, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    if-nez v0, :cond_10

    const-class v0, Lkellinwood/zipio/ZioEntry;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkellinwood/logging/LoggerManager;->getLogger(Ljava/lang/String;)Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    sput-object v0, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    .line 71
    :cond_10
    sget-object v0, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    return-object v0
.end method

.method public static read(Lkellinwood/zipio/ZipInput;)Lkellinwood/zipio/ZioEntry;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 324
    invoke-virtual {p0}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v0

    const v1, 0x2014b50

    if-eq v0, v1, :cond_15

    .line 327
    invoke-virtual {p0}, Lkellinwood/zipio/ZipInput;->getFilePointer()J

    move-result-wide v0

    const-wide/16 v2, 0x4

    sub-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lkellinwood/zipio/ZipInput;->seek(J)V

    const/4 p0, 0x0

    return-object p0

    .line 331
    :cond_15
    new-instance v0, Lkellinwood/zipio/ZioEntry;

    invoke-direct {v0, p0}, Lkellinwood/zipio/ZioEntry;-><init>(Lkellinwood/zipio/ZipInput;)V

    .line 333
    invoke-direct {v0, p0}, Lkellinwood/zipio/ZioEntry;->doRead(Lkellinwood/zipio/ZipInput;)V

    return-object v0
.end method


# virtual methods
.method public getClonedEntry(Ljava/lang/String;)Lkellinwood/zipio/ZioEntry;
    .registers 3

    .line 141
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkellinwood/zipio/ZioEntry;
    :try_end_6
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_6} :catch_a

    .line 147
    invoke-virtual {v0, p1}, Lkellinwood/zipio/ZioEntry;->setName(Ljava/lang/String;)V

    return-object v0

    .line 145
    :catch_a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "clone() failed!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getCompressedSize()I
    .registers 2

    .line 589
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    return v0
.end method

.method public getCompression()S
    .registers 2

    .line 581
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    return v0
.end method

.method public getCrc32()I
    .registers 2

    .line 585
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->crc32:I

    return v0
.end method

.method public getData()[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 428
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    if-eqz v0, :cond_5

    return-object v0

    .line 430
    :cond_5
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->size:I

    new-array v0, v0, [B

    .line 432
    invoke-virtual {p0}, Lkellinwood/zipio/ZioEntry;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 435
    :goto_f
    iget v4, p0, Lkellinwood/zipio/ZioEntry;->size:I

    if-eq v3, v4, :cond_3a

    sub-int/2addr v4, v3

    .line 436
    invoke-virtual {v1, v0, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    if-ltz v4, :cond_1c

    add-int/2addr v3, v4

    goto :goto_f

    .line 437
    :cond_1c
    new-instance v0, Ljava/lang/IllegalStateException;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget v4, p0, Lkellinwood/zipio/ZioEntry;->size:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v2, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "Read failed, expecting %d bytes, got %d instead"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3a
    return-object v0
.end method

.method public getDataPosition()J
    .registers 3

    .line 621
    iget-wide v0, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    return-wide v0
.end method

.method public getDiskNumberStart()S
    .registers 2

    .line 605
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->diskNumberStart:S

    return v0
.end method

.method public getEntryOut()Lkellinwood/zipio/ZioEntryOutputStream;
    .registers 2

    .line 625
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    return-object v0
.end method

.method public getExternalAttributes()I
    .registers 2

    .line 613
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->externalAttributes:I

    return v0
.end method

.method public getExtraData()[B
    .registers 2

    .line 597
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    return-object v0
.end method

.method public getFileComment()Ljava/lang/String;
    .registers 2

    .line 601
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->fileComment:Ljava/lang/String;

    return-object v0
.end method

.method public getGeneralPurposeBits()S
    .registers 2

    .line 577
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->generalPurposeBits:S

    return v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 445
    invoke-virtual {p0, v0}, Lkellinwood/zipio/ZioEntry;->getInputStream(Ljava/io/OutputStream;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getInputStream(Ljava/io/OutputStream;)Ljava/io/InputStream;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 451
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    const/4 v1, 0x1

    if-eqz v0, :cond_4f

    .line 452
    invoke-virtual {v0}, Lkellinwood/zipio/ZioEntryOutputStream;->close()V

    .line 453
    iget-object p1, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntryOutputStream;->getSize()I

    move-result p1

    iput p1, p0, Lkellinwood/zipio/ZioEntry;->size:I

    .line 454
    iget-object p1, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntryOutputStream;->getWrappedStream()Ljava/io/OutputStream;

    move-result-object p1

    check-cast p1, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    .line 455
    array-length p1, p1

    iput p1, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    .line 456
    iget-object p1, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntryOutputStream;->getCRC()I

    move-result p1

    iput p1, p0, Lkellinwood/zipio/ZioEntry;->crc32:I

    const/4 p1, 0x0

    .line 457
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    .line 458
    new-instance p1, Ljava/io/ByteArrayInputStream;

    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    invoke-direct {p1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 459
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    if-nez v0, :cond_38

    return-object p1

    .line 463
    :cond_38
    new-instance v0, Ljava/util/zip/InflaterInputStream;

    new-instance v2, Ljava/io/SequenceInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    new-array v4, v1, [B

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, p1, v3}, Ljava/io/SequenceInputStream;-><init>(Ljava/io/InputStream;Ljava/io/InputStream;)V

    new-instance p1, Ljava/util/zip/Inflater;

    invoke-direct {p1, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    invoke-direct {v0, v2, p1}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;)V

    return-object v0

    .line 468
    :cond_4f
    new-instance v0, Lkellinwood/zipio/ZioEntryInputStream;

    invoke-direct {v0, p0}, Lkellinwood/zipio/ZioEntryInputStream;-><init>(Lkellinwood/zipio/ZioEntry;)V

    if-eqz p1, :cond_59

    .line 469
    invoke-virtual {v0, p1}, Lkellinwood/zipio/ZioEntryInputStream;->setMonitorStream(Ljava/io/OutputStream;)V

    .line 470
    :cond_59
    iget-short p1, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    if-eqz p1, :cond_6b

    .line 474
    invoke-virtual {v0, v1}, Lkellinwood/zipio/ZioEntryInputStream;->setReturnDummyByte(Z)V

    .line 475
    new-instance p1, Ljava/util/zip/InflaterInputStream;

    new-instance v2, Ljava/util/zip/Inflater;

    invoke-direct {v2, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    invoke-direct {p1, v0, v2}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;)V

    return-object p1

    :cond_6b
    return-object v0
.end method

.method public getInternalAttributes()S
    .registers 2

    .line 609
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->internalAttributes:S

    return v0
.end method

.method public getLocalHeaderOffset()I
    .registers 2

    .line 617
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->localHeaderOffset:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 556
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .registers 4

    .line 483
    new-instance v0, Lkellinwood/zipio/ZioEntryOutputStream;

    iget-short v1, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-direct {v0, v1, v2}, Lkellinwood/zipio/ZioEntryOutputStream;-><init>(ILjava/io/OutputStream;)V

    iput-object v0, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    return-object v0
.end method

.method public getSize()I
    .registers 2

    .line 593
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->size:I

    return v0
.end method

.method public getTime()J
    .registers 10

    .line 521
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->modificationDate:S

    shr-int/lit8 v1, v0, 0x9

    and-int/lit8 v1, v1, 0x7f

    add-int/lit8 v3, v1, 0x50

    shr-int/lit8 v1, v0, 0x5

    and-int/lit8 v1, v1, 0xf

    add-int/lit8 v4, v1, -0x1

    and-int/lit8 v5, v0, 0x1f

    .line 524
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->modificationTime:S

    shr-int/lit8 v1, v0, 0xb

    and-int/lit8 v6, v1, 0x1f

    shr-int/lit8 v1, v0, 0x5

    and-int/lit8 v7, v1, 0x3f

    shl-int/lit8 v0, v0, 0x1

    and-int/lit8 v8, v0, 0x3e

    .line 527
    new-instance v0, Ljava/util/Date;

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Ljava/util/Date;-><init>(IIIIII)V

    .line 528
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getVersionMadeBy()S
    .registers 2

    .line 569
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->versionMadeBy:S

    return v0
.end method

.method public getVersionRequired()S
    .registers 2

    .line 573
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->versionRequired:S

    return v0
.end method

.method public getZipInput()Lkellinwood/zipio/ZipInput;
    .registers 2

    .line 629
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    return-object v0
.end method

.method public isDirectory()Z
    .registers 3

    .line 552
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public readLocalHeader()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    .line 155
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v1

    invoke-interface {v1}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    move-result v1

    .line 157
    iget v2, p0, Lkellinwood/zipio/ZioEntry;->localHeaderOffset:I

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Lkellinwood/zipio/ZipInput;->seek(J)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2d

    .line 159
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->getFilePointer()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v5, v2

    const-string v6, "FILE POSITION: 0x%08x"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 162
    :cond_2d
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v4

    const v5, 0x4034b50

    if-ne v4, v5, :cond_169

    .line 177
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v4

    if-eqz v1, :cond_4f

    .line 178
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "Version required: 0x%04x"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 181
    :cond_4f
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v4

    if-eqz v1, :cond_68

    .line 182
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "General purpose bits: 0x%04x"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 185
    :cond_68
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v4

    if-eqz v1, :cond_81

    .line 186
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "Compression: 0x%04x"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 189
    :cond_81
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v4

    if-eqz v1, :cond_9a

    .line 190
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "Modification time: 0x%04x"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 193
    :cond_9a
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v4

    if-eqz v1, :cond_b3

    .line 194
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "Modification date: 0x%04x"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 197
    :cond_b3
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v4

    if-eqz v1, :cond_cc

    .line 198
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "CRC-32: 0x%04x"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 201
    :cond_cc
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v4

    if-eqz v1, :cond_e5

    .line 202
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "Compressed size: 0x%04x"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 205
    :cond_e5
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v4

    if-eqz v1, :cond_fe

    .line 206
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "Size: 0x%04x"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 209
    :cond_fe
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v4

    if-eqz v1, :cond_117

    .line 210
    sget-object v5, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v7

    aput-object v7, v6, v2

    const-string v7, "File name length: 0x%04x"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 213
    :cond_117
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v5

    if-eqz v1, :cond_130

    .line 214
    sget-object v6, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v7, v3, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v8

    aput-object v8, v7, v2

    const-string v8, "Extra length: 0x%04x"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 217
    :cond_130
    invoke-virtual {v0, v4}, Lkellinwood/zipio/ZipInput;->readString(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_14a

    .line 218
    sget-object v6, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Filename: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v6, v4}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 221
    :cond_14a
    invoke-virtual {v0, v5}, Lkellinwood/zipio/ZipInput;->readBytes(I)[B

    .line 224
    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->getFilePointer()J

    move-result-wide v4

    iput-wide v4, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    if-eqz v1, :cond_168

    .line 225
    sget-object v0, Lkellinwood/zipio/ZioEntry;->log:Lkellinwood/logging/LoggerInterface;

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "Data position: 0x%08x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    :cond_168
    return-void

    .line 164
    :cond_169
    new-instance v1, Ljava/lang/IllegalStateException;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v0}, Lkellinwood/zipio/ZipInput;->getFilePointer()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v2

    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    aput-object v0, v4, v3

    const-string v0, "Local header not found at pos=0x%08x, file=%s"

    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public setCompression(I)V
    .registers 2

    int-to-short p1, p1

    .line 565
    iput-short p1, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 560
    iput-object p1, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    return-void
.end method

.method public setTime(J)V
    .registers 5

    .line 535
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    .line 537
    invoke-virtual {v0}, Ljava/util/Date;->getYear()I

    move-result p1

    add-int/lit16 p1, p1, 0x76c

    const/16 p2, 0x10

    const/16 v1, 0x7bc

    if-ge p1, v1, :cond_15

    const-wide/32 v0, 0x210000

    goto :goto_3d

    :cond_15
    sub-int/2addr p1, v1

    shl-int/lit8 p1, p1, 0x19

    .line 542
    invoke-virtual {v0}, Ljava/util/Date;->getMonth()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    shl-int/lit8 v1, v1, 0x15

    or-int/2addr p1, v1

    invoke-virtual {v0}, Ljava/util/Date;->getDate()I

    move-result v1

    shl-int/2addr v1, p2

    or-int/2addr p1, v1

    invoke-virtual {v0}, Ljava/util/Date;->getHours()I

    move-result v1

    shl-int/lit8 v1, v1, 0xb

    or-int/2addr p1, v1

    invoke-virtual {v0}, Ljava/util/Date;->getMinutes()I

    move-result v1

    shl-int/lit8 v1, v1, 0x5

    or-int/2addr p1, v1

    invoke-virtual {v0}, Ljava/util/Date;->getSeconds()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    or-int/2addr p1, v0

    int-to-long v0, p1

    :goto_3d
    shr-long p1, v0, p2

    long-to-int p1, p1

    int-to-short p1, p1

    .line 547
    iput-short p1, p0, Lkellinwood/zipio/ZioEntry;->modificationDate:S

    const-wide/32 p1, 0xffff

    and-long/2addr p1, v0

    long-to-int p1, p1

    int-to-short p1, p1

    .line 548
    iput-short p1, p0, Lkellinwood/zipio/ZioEntry;->modificationTime:S

    return-void
.end method

.method public write(Lkellinwood/zipio/ZipOutput;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 489
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    invoke-interface {v0}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    const v0, 0x2014b50

    .line 492
    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 493
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->versionMadeBy:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 494
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->versionRequired:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 495
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->generalPurposeBits:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 496
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 497
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->modificationTime:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 498
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->modificationDate:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 499
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->crc32:I

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 500
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 501
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->size:I

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 502
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 503
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    array-length v0, v0

    iget-short v1, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    add-int/2addr v0, v1

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 504
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->fileComment:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 505
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->diskNumberStart:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 506
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->internalAttributes:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 507
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->externalAttributes:I

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 508
    iget v0, p0, Lkellinwood/zipio/ZioEntry;->localHeaderOffset:I

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 510
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeString(Ljava/lang/String;)V

    .line 511
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeBytes([B)V

    .line 512
    iget-short v0, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    if-lez v0, :cond_80

    sget-object v1, Lkellinwood/zipio/ZioEntry;->alignBytes:[B

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Lkellinwood/zipio/ZipOutput;->writeBytes([BII)V

    .line 513
    :cond_80
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->fileComment:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeString(Ljava/lang/String;)V

    return-void
.end method

.method public writeLocalEntry(Lkellinwood/zipio/ZipOutput;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    const-wide/16 v1, 0x0

    if-nez v0, :cond_13

    iget-wide v3, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    cmp-long v0, v3, v1

    if-gez v0, :cond_13

    iget-object v0, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    if-eqz v0, :cond_13

    .line 232
    invoke-virtual {p0}, Lkellinwood/zipio/ZioEntry;->readLocalHeader()V

    .line 235
    :cond_13
    invoke-virtual {p1}, Lkellinwood/zipio/ZipOutput;->getFilePointer()I

    move-result v0

    iput v0, p0, Lkellinwood/zipio/ZioEntry;->localHeaderOffset:I

    .line 237
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    invoke-interface {v0}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    move-result v0

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_41

    .line 240
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Object;

    iget v8, p0, Lkellinwood/zipio/ZioEntry;->localHeaderOffset:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v5

    iget-object v8, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    aput-object v8, v7, v4

    const-string v8, "Writing local header at 0x%08x - %s"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 243
    :cond_41
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    if-eqz v6, :cond_69

    .line 244
    invoke-virtual {v6}, Lkellinwood/zipio/ZioEntryOutputStream;->close()V

    .line 245
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    invoke-virtual {v6}, Lkellinwood/zipio/ZioEntryOutputStream;->getSize()I

    move-result v6

    iput v6, p0, Lkellinwood/zipio/ZioEntry;->size:I

    .line 246
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    invoke-virtual {v6}, Lkellinwood/zipio/ZioEntryOutputStream;->getWrappedStream()Ljava/io/OutputStream;

    move-result-object v6

    check-cast v6, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    iput-object v6, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    .line 247
    array-length v6, v6

    iput v6, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    .line 248
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->entryOut:Lkellinwood/zipio/ZioEntryOutputStream;

    invoke-virtual {v6}, Lkellinwood/zipio/ZioEntryOutputStream;->getCRC()I

    move-result v6

    iput v6, p0, Lkellinwood/zipio/ZioEntry;->crc32:I

    :cond_69
    const v6, 0x4034b50

    .line 251
    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 252
    iget-short v6, p0, Lkellinwood/zipio/ZioEntry;->versionRequired:S

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 253
    iget-short v6, p0, Lkellinwood/zipio/ZioEntry;->generalPurposeBits:S

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 254
    iget-short v6, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 255
    iget-short v6, p0, Lkellinwood/zipio/ZioEntry;->modificationTime:S

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 256
    iget-short v6, p0, Lkellinwood/zipio/ZioEntry;->modificationDate:S

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 257
    iget v6, p0, Lkellinwood/zipio/ZioEntry;->crc32:I

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 258
    iget v6, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 259
    iget v6, p0, Lkellinwood/zipio/ZioEntry;->size:I

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 260
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    int-to-short v6, v6

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 262
    iput-short v5, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    .line 265
    iget-short v6, p0, Lkellinwood/zipio/ZioEntry;->compression:S

    if-nez v6, :cond_c4

    .line 267
    invoke-virtual {p1}, Lkellinwood/zipio/ZipOutput;->getFilePointer()I

    move-result v6

    add-int/2addr v6, v3

    iget-object v7, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v6, v7

    iget-object v7, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    array-length v7, v7

    add-int/2addr v6, v7

    int-to-long v6, v6

    const-wide/16 v8, 0x4

    .line 272
    rem-long/2addr v6, v8

    long-to-int v6, v6

    int-to-short v6, v6

    if-lez v6, :cond_c4

    rsub-int/lit8 v6, v6, 0x4

    int-to-short v6, v6

    .line 275
    iput-short v6, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    .line 281
    :cond_c4
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    array-length v6, v6

    iget-short v7, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    add-int/2addr v6, v7

    int-to-short v6, v6

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 284
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeString(Ljava/lang/String;)V

    .line 287
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->extraData:[B

    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeBytes([B)V

    .line 290
    iget-short v6, p0, Lkellinwood/zipio/ZioEntry;->numAlignBytes:S

    if-lez v6, :cond_e1

    .line 291
    sget-object v7, Lkellinwood/zipio/ZioEntry;->alignBytes:[B

    invoke-virtual {p1, v7, v5, v6}, Lkellinwood/zipio/ZipOutput;->writeBytes([BII)V

    :cond_e1
    if-eqz v0, :cond_fc

    .line 294
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {p1}, Lkellinwood/zipio/ZipOutput;->getFilePointer()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v5

    const-string v8, "Data position 0x%08x"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 295
    :cond_fc
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    const-string v7, "Wrote %d bytes"

    if-eqz v6, :cond_11f

    .line 296
    invoke-virtual {p1, v6}, Lkellinwood/zipio/ZipOutput;->writeBytes([B)V

    if-eqz v0, :cond_19b

    .line 297
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object p1

    new-array v0, v4, [Ljava/lang/Object;

    iget-object v1, p0, Lkellinwood/zipio/ZioEntry;->data:[B

    array-length v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v5

    invoke-static {v7, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    goto/16 :goto_19b

    :cond_11f
    if-eqz v0, :cond_138

    .line 301
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v6

    new-array v8, v4, [Ljava/lang/Object;

    iget-wide v9, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v8, v5

    const-string v9, "Seeking to position 0x%08x"

    invoke-static {v9, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 302
    :cond_138
    iget-object v6, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    iget-wide v8, p0, Lkellinwood/zipio/ZioEntry;->dataPosition:J

    invoke-virtual {v6, v8, v9}, Lkellinwood/zipio/ZipInput;->seek(J)V

    .line 304
    iget v6, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    const/16 v8, 0x1fa0

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 305
    new-array v8, v6, [B

    .line 308
    :goto_149
    iget v9, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    int-to-long v9, v9

    cmp-long v9, v1, v9

    if-eqz v9, :cond_19b

    .line 309
    iget-object v9, p0, Lkellinwood/zipio/ZioEntry;->zipInput:Lkellinwood/zipio/ZipInput;

    iget-object v9, v9, Lkellinwood/zipio/ZipInput;->in:Ljava/io/RandomAccessFile;

    iget v10, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    int-to-long v10, v10

    sub-long/2addr v10, v1

    int-to-long v12, v6

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    invoke-virtual {v9, v8, v5, v10}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v9

    if-lez v9, :cond_17f

    .line 311
    invoke-virtual {p1, v8, v5, v9}, Lkellinwood/zipio/ZipOutput;->writeBytes([BII)V

    if-eqz v0, :cond_17c

    .line 312
    invoke-static {}, Lkellinwood/zipio/ZioEntry;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v10

    new-array v11, v4, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v11, v5

    invoke-static {v7, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    :cond_17c
    int-to-long v9, v9

    add-long/2addr v1, v9

    goto :goto_149

    .line 315
    :cond_17f
    new-instance p1, Ljava/lang/IllegalStateException;

    new-array v0, v3, [Ljava/lang/Object;

    iget-object v3, p0, Lkellinwood/zipio/ZioEntry;->filename:Ljava/lang/String;

    aput-object v3, v0, v5

    iget v3, p0, Lkellinwood/zipio/ZioEntry;->compressedSize:I

    int-to-long v5, v3

    sub-long/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "EOF reached while copying %s with %d bytes left to go"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_19b
    :goto_19b
    return-void
.end method
