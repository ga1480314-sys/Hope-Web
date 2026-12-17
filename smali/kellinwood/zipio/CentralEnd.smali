###### Class kellinwood.zipio.CentralEnd (kellinwood.zipio.CentralEnd)
.class public Lkellinwood/zipio/CentralEnd;
.super Ljava/lang/Object;
.source "CentralEnd.java"


# static fields
.field private static log:Lkellinwood/logging/LoggerInterface;


# instance fields
.field public centralDirectorySize:I

.field public centralStartDisk:S

.field public centralStartOffset:I

.field public fileComment:Ljava/lang/String;

.field public numCentralEntries:S

.field public numberThisDisk:S

.field public signature:I

.field public totalCentralEntries:S


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x6054b50

    .line 25
    iput v0, p0, Lkellinwood/zipio/CentralEnd;->signature:I

    const/4 v0, 0x0

    .line 26
    iput-short v0, p0, Lkellinwood/zipio/CentralEnd;->numberThisDisk:S

    .line 27
    iput-short v0, p0, Lkellinwood/zipio/CentralEnd;->centralStartDisk:S

    return-void
.end method

.method private doRead(Lkellinwood/zipio/ZipInput;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    invoke-static {}, Lkellinwood/zipio/CentralEnd;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    invoke-interface {v0}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    move-result v0

    .line 64
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/CentralEnd;->numberThisDisk:S

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_25

    .line 65
    sget-object v4, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v2

    const-string v1, "This disk number: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 67
    :cond_25
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/CentralEnd;->centralStartDisk:S

    if-eqz v0, :cond_40

    .line 68
    sget-object v4, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v2

    const-string v1, "Central dir start disk number: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 70
    :cond_40
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/CentralEnd;->numCentralEntries:S

    if-eqz v0, :cond_5b

    .line 71
    sget-object v4, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v2

    const-string v1, "Central entries on this disk: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 73
    :cond_5b
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    iput-short v1, p0, Lkellinwood/zipio/CentralEnd;->totalCentralEntries:S

    if-eqz v0, :cond_76

    .line 74
    sget-object v4, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    aput-object v1, v5, v2

    const-string v1, "Total number of central entries: 0x%04x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 76
    :cond_76
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v1

    iput v1, p0, Lkellinwood/zipio/CentralEnd;->centralDirectorySize:I

    if-eqz v0, :cond_91

    .line 77
    sget-object v4, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v2

    const-string v1, "Central directory size: 0x%08x"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 79
    :cond_91
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v1

    iput v1, p0, Lkellinwood/zipio/CentralEnd;->centralStartOffset:I

    if-eqz v0, :cond_ac

    .line 80
    sget-object v4, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v2

    const-string v1, "Central directory offset: 0x%08x"

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    .line 82
    :cond_ac
    invoke-virtual {p1}, Lkellinwood/zipio/ZipInput;->readShort()S

    move-result v1

    .line 83
    invoke-virtual {p1, v1}, Lkellinwood/zipio/ZipInput;->readString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lkellinwood/zipio/CentralEnd;->fileComment:Ljava/lang/String;

    if-eqz v0, :cond_ce

    .line 84
    sget-object p1, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ".ZIP file comment: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lkellinwood/zipio/CentralEnd;->fileComment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    :cond_ce
    return-void
.end method

.method public static getLogger()Lkellinwood/logging/LoggerInterface;
    .registers 1

    .line 54
    sget-object v0, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    if-nez v0, :cond_10

    const-class v0, Lkellinwood/zipio/CentralEnd;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkellinwood/logging/LoggerManager;->getLogger(Ljava/lang/String;)Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    sput-object v0, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    .line 55
    :cond_10
    sget-object v0, Lkellinwood/zipio/CentralEnd;->log:Lkellinwood/logging/LoggerInterface;

    return-object v0
.end method

.method public static read(Lkellinwood/zipio/ZipInput;)Lkellinwood/zipio/CentralEnd;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-virtual {p0}, Lkellinwood/zipio/ZipInput;->readInt()I

    move-result v0

    const v1, 0x6054b50

    if-eq v0, v1, :cond_15

    .line 43
    invoke-virtual {p0}, Lkellinwood/zipio/ZipInput;->getFilePointer()J

    move-result-wide v0

    const-wide/16 v2, 0x4

    sub-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lkellinwood/zipio/ZipInput;->seek(J)V

    const/4 p0, 0x0

    return-object p0

    .line 47
    :cond_15
    new-instance v0, Lkellinwood/zipio/CentralEnd;

    invoke-direct {v0}, Lkellinwood/zipio/CentralEnd;-><init>()V

    .line 49
    invoke-direct {v0, p0}, Lkellinwood/zipio/CentralEnd;->doRead(Lkellinwood/zipio/ZipInput;)V

    return-object v0
.end method


# virtual methods
.method public write(Lkellinwood/zipio/ZipOutput;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-static {}, Lkellinwood/zipio/CentralEnd;->getLogger()Lkellinwood/logging/LoggerInterface;

    move-result-object v0

    invoke-interface {v0}, Lkellinwood/logging/LoggerInterface;->isDebugEnabled()Z

    .line 95
    iget v0, p0, Lkellinwood/zipio/CentralEnd;->signature:I

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 96
    iget-short v0, p0, Lkellinwood/zipio/CentralEnd;->numberThisDisk:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 97
    iget-short v0, p0, Lkellinwood/zipio/CentralEnd;->centralStartDisk:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 98
    iget-short v0, p0, Lkellinwood/zipio/CentralEnd;->numCentralEntries:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 99
    iget-short v0, p0, Lkellinwood/zipio/CentralEnd;->totalCentralEntries:S

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 100
    iget v0, p0, Lkellinwood/zipio/CentralEnd;->centralDirectorySize:I

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 101
    iget v0, p0, Lkellinwood/zipio/CentralEnd;->centralStartOffset:I

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeInt(I)V

    .line 102
    iget-object v0, p0, Lkellinwood/zipio/CentralEnd;->fileComment:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeShort(S)V

    .line 103
    iget-object v0, p0, Lkellinwood/zipio/CentralEnd;->fileComment:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lkellinwood/zipio/ZipOutput;->writeString(Ljava/lang/String;)V

    return-void
.end method
