###### Class kellinwood.zipio.ZipListingHelper (kellinwood.zipio.ZipListingHelper)
.class public Lkellinwood/zipio/ZipListingHelper;
.super Ljava/lang/Object;
.source "ZipListingHelper.java"


# static fields
.field static dateFormat:Ljava/text/DateFormat;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 30
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd-yy HH:mm"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lkellinwood/zipio/ZipListingHelper;->dateFormat:Ljava/text/DateFormat;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static listEntry(Lkellinwood/logging/LoggerInterface;Lkellinwood/zipio/ZioEntry;)V
    .registers 7

    .line 42
    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getSize()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_18

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getSize()I

    move-result v0

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getCompressedSize()I

    move-result v2

    sub-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x64

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getSize()I

    move-result v2

    div-int/2addr v0, v2

    goto :goto_19

    :cond_18
    move v0, v1

    :goto_19
    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/Object;

    .line 43
    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getSize()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getCompression()S

    move-result v1

    if-nez v1, :cond_2f

    const-string v1, "Stored"

    goto :goto_31

    :cond_2f
    const-string v1, "Defl:N"

    :goto_31
    const/4 v3, 0x1

    aput-object v1, v2, v3

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getCompressedSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v2, v3

    const/4 v1, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v1

    sget-object v0, Lkellinwood/zipio/ZipListingHelper;->dateFormat:Ljava/text/DateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getTime()J

    move-result-wide v3

    invoke-direct {v1, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    aput-object v0, v2, v1

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getCrc32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v2, v1

    const/4 v0, 0x6

    invoke-virtual {p1}, Lkellinwood/zipio/ZioEntry;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v0

    const-string p1, "%8d  %6s %8d %4d%% %s  %08x  %s"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    return-void
.end method

.method public static listHeader(Lkellinwood/logging/LoggerInterface;)V
    .registers 2

    const-string v0, " Length   Method    Size  Ratio   Date   Time   CRC-32    Name"

    .line 34
    invoke-interface {p0, v0}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    const-string v0, "--------  ------  ------- -----   ----   ----   ------    ----"

    .line 35
    invoke-interface {p0, v0}, Lkellinwood/logging/LoggerInterface;->debug(Ljava/lang/String;)V

    return-void
.end method
