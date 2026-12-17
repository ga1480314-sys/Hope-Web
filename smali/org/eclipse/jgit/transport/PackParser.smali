###### Class org.eclipse.jgit.transport.PackParser (org.eclipse.jgit.transport.PackParser)
.class public abstract Lorg/eclipse/jgit/transport/PackParser;
.super Ljava/lang/Object;
.source "PackParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/PackParser$DeltaChain;,
        Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;,
        Lorg/eclipse/jgit/transport/PackParser$InflaterStream;,
        Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;,
        Lorg/eclipse/jgit/transport/PackParser$Source;,
        Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$PackParser$Source:[I = null

.field private static final BUFFER_SIZE:I = 0x2000


# instance fields
.field private allowThin:Z

.field bAvail:I

.field private bBase:J

.field private bOffset:I

.field private baseById:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/transport/PackParser$DeltaChain;",
            ">;"
        }
    .end annotation
.end field

.field private baseByPos:Lorg/eclipse/jgit/util/LongMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/LongMap<",
            "Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;",
            ">;"
        }
    .end annotation
.end field

.field private baseObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdSubclassMap<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field buf:[B

.field private checkEofAfterPackFooter:Z

.field private checkObjectCollisions:Z

.field private collisionCheckObjs:Lorg/eclipse/jgit/util/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/BlockList<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;"
        }
    .end annotation
.end field

.field private deltaCount:I

.field private entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

.field private entryCount:I

.field private expectDataAfterPackFooter:Z

.field private expectedObjectCount:J

.field private hdrBuf:[B

.field private in:Ljava/io/InputStream;

.field private inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

.field private lockMessage:Ljava/lang/String;

.field private maxObjectSizeLimit:J

.field private needBaseObjectIds:Z

.field private newObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdSubclassMap<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private objCheck:Lorg/eclipse/jgit/lib/ObjectChecker;

.field private final objectDatabase:Lorg/eclipse/jgit/lib/ObjectDatabase;

.field private final objectHasher:Lorg/eclipse/jgit/util/sha1/SHA1;

.field private packDigest:Ljava/security/MessageDigest;

.field private readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

.field private final stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

.field private tempBuffer:[B

.field private final tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$PackParser$Source()[I
    .registers 3

    .line 68
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser;->$SWITCH_TABLE$org$eclipse$jgit$transport$PackParser$Source:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/PackParser$Source;->values()[Lorg/eclipse/jgit/transport/PackParser$Source;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PackParser$Source;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PackParser$Source;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    sput-object v0, Lorg/eclipse/jgit/transport/PackParser;->$SWITCH_TABLE$org$eclipse$jgit$transport$PackParser$Source:[I

    return-object v0
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/ObjectDatabase;Ljava/io/InputStream;)V
    .registers 4

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    invoke-static {}, Lorg/eclipse/jgit/util/sha1/SHA1;->newInstance()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->objectHasher:Lorg/eclipse/jgit/util/sha1/SHA1;

    .line 160
    new-instance v0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    .line 171
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectDatabase;->newCachedDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->objectDatabase:Lorg/eclipse/jgit/lib/ObjectDatabase;

    .line 172
    iput-object p2, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    .line 174
    new-instance p2, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    invoke-direct {p2, p0}, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;-><init>(Lorg/eclipse/jgit/transport/PackParser;)V

    iput-object p2, p0, Lorg/eclipse/jgit/transport/PackParser;->inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    .line 175
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectDatabase;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    const/16 p1, 0x2000

    new-array p2, p1, [B

    .line 176
    iput-object p2, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    new-array p1, p1, [B

    .line 177
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->tempBuffer:[B

    const/16 p1, 0x40

    new-array p1, p1, [B

    .line 178
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    .line 179
    new-instance p1, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    .line 180
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->packDigest:Ljava/security/MessageDigest;

    const/4 p1, 0x1

    .line 181
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/PackParser;->checkObjectCollisions:Z

    return-void
.end method

.method private addObjectAndTrack(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V
    .registers 5

    .line 1726
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    iget v1, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    aput-object p1, v0, v1

    .line 1727
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->needNewObjectIds()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1728
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->newObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->add(Lorg/eclipse/jgit/lib/ObjectId;)V

    :cond_15
    return-void
.end method

.method private final checkIfTooLarge(IJ)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 701
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackParser;->maxObjectSizeLimit:J

    const-wide/16 v2, 0x0

    cmp-long v2, v2, v0

    if-gez v2, :cond_47

    cmp-long v0, v0, p2

    if-gez v0, :cond_47

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3f

    const/4 v1, 0x2

    if-eq p1, v1, :cond_3f

    const/4 v1, 0x3

    if-eq p1, v1, :cond_3f

    const/4 v1, 0x4

    if-eq p1, v1, :cond_3f

    const/4 v1, 0x6

    if-eq p1, v1, :cond_37

    const/4 v1, 0x7

    if-eq p1, v1, :cond_37

    .line 714
    new-instance p2, Ljava/io/IOException;

    .line 715
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 716
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    .line 714
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 711
    :cond_37
    new-instance p1, Lorg/eclipse/jgit/errors/TooLargeObjectInPackException;

    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackParser;->maxObjectSizeLimit:J

    invoke-direct {p1, p2, p3, v0, v1}, Lorg/eclipse/jgit/errors/TooLargeObjectInPackException;-><init>(JJ)V

    throw p1

    .line 707
    :cond_3f
    new-instance p1, Lorg/eclipse/jgit/errors/TooLargeObjectInPackException;

    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackParser;->maxObjectSizeLimit:J

    invoke-direct {p1, p2, p3, v0, v1}, Lorg/eclipse/jgit/errors/TooLargeObjectInPackException;-><init>(JJ)V

    throw p1

    :cond_47
    const-wide/32 v0, 0x7ffffff7

    cmp-long p1, p2, v0

    if-gtz p1, :cond_4f

    return-void

    .line 720
    :cond_4f
    new-instance p1, Lorg/eclipse/jgit/errors/TooLargeObjectInPackException;

    invoke-direct {p1, p2, p3, v0, v1}, Lorg/eclipse/jgit/errors/TooLargeObjectInPackException;-><init>(JJ)V

    throw p1
.end method

.method private checkObjectCollision()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1123
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->collisionCheckObjs:Lorg/eclipse/jgit/util/BlockList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 1124
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-nez v2, :cond_1c

    goto :goto_6

    .line 1127
    :cond_1c
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/PackParser;->checkObjectCollision(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V

    goto :goto_6
.end method

.method private checkObjectCollision(Lorg/eclipse/jgit/lib/AnyObjectId;I[BJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1168
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p2

    .line 1169
    array-length v0, p3

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p2

    .line 1170
    invoke-static {p3, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-eqz p2, :cond_1c

    .line 1174
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->incrementObjectsDuplicated()Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    .line 1175
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-virtual {p1, p4, p5}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->incrementNumBytesDuplicated(J)Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    goto :goto_36

    .line 1171
    :cond_1c
    new-instance p2, Ljava/io/IOException;

    .line 1172
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->collisionOn:Ljava/lang/String;

    const/4 p4, 0x1

    new-array p4, p4, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    const/4 p5, 0x0

    aput-object p1, p4, p5

    invoke-static {p3, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1171
    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_36
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_0 .. :try_end_36} :catch_36

    :catch_36
    :goto_36
    return-void
.end method

.method private checkObjectCollision(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1133
    new-instance v0, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/PackParser;->openDatabase(Lorg/eclipse/jgit/transport/PackedObjectInfo;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object v0

    .line 1134
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PackParser;->buffer()[B

    move-result-object v1

    .line 1135
    array-length v2, v1

    new-array v2, v2, [B

    .line 1136
    iget-wide v3, v0, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->size:J

    const/4 v5, 0x0

    .line 1137
    :try_start_13
    iget-object v6, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    iget v0, v0, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->type:I

    invoke-virtual {v6, p1, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v0
    :try_end_1f
    .catchall {:try_start_13 .. :try_end_1f} :catchall_b5

    .line 1138
    :try_start_1f
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectStream;->getSize()J

    move-result-wide v6
    :try_end_23
    .catchall {:try_start_1f .. :try_end_23} :catchall_ad

    cmp-long v6, v6, v3

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v6, :cond_95

    .line 1142
    :try_start_29
    sget-object v6, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {p0, v6, v3, v4}, Lorg/eclipse/jgit/transport/PackParser;->inflate(Lorg/eclipse/jgit/transport/PackParser$Source;J)Ljava/io/InputStream;

    move-result-object v6

    :goto_2f
    const-wide/16 v9, 0x0

    cmp-long v9, v9, v3

    if-ltz v9, :cond_4f

    if-eqz v6, :cond_3a

    .line 1155
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_3a
    .catchall {:try_start_29 .. :try_end_3a} :catchall_8b

    .line 1156
    :cond_3a
    :try_start_3a
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->incrementObjectsDuplicated()Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    .line 1157
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->incrementNumBytesDuplicated(J)Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
    :try_end_48
    .catchall {:try_start_3a .. :try_end_48} :catchall_ad

    if-eqz v0, :cond_bf

    .line 1158
    :try_start_4a
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_b5

    goto/16 :goto_bf

    .line 1144
    :cond_4f
    :try_start_4f
    array-length v9, v1

    int-to-long v9, v9

    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v9, v9

    .line 1145
    invoke-static {v0, v2, v8, v9}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 1146
    invoke-static {v6, v1, v8, v9}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    move v10, v8

    :goto_5d
    if-lt v10, v9, :cond_62

    int-to-long v9, v9

    sub-long/2addr v3, v9

    goto :goto_2f

    .line 1148
    :cond_62
    aget-byte v11, v2, v10

    aget-byte v12, v1, v10

    if-ne v11, v12, :cond_6b

    add-int/lit8 v10, v10, 0x1

    goto :goto_5d

    .line 1149
    :cond_6b
    new-instance v1, Ljava/io/IOException;

    .line 1150
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->collisionOn:Ljava/lang/String;

    new-array v3, v7, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v8

    .line 1149
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_83
    .catchall {:try_start_4f .. :try_end_83} :catchall_83

    :catchall_83
    move-exception p1

    move-object v5, p1

    if-eqz v6, :cond_8a

    .line 1155
    :try_start_87
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    :cond_8a
    throw v5
    :try_end_8b
    .catchall {:try_start_87 .. :try_end_8b} :catchall_8b

    :catchall_8b
    move-exception p1

    if-eqz v5, :cond_94

    if-eq v5, p1, :cond_93

    :try_start_90
    invoke-virtual {v5, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    move-object p1, v5

    :cond_94
    throw p1

    .line 1139
    :cond_95
    new-instance v1, Ljava/io/IOException;

    .line 1140
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->collisionOn:Ljava/lang/String;

    new-array v3, v7, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v8

    .line 1139
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_ad
    .catchall {:try_start_90 .. :try_end_ad} :catchall_ad

    :catchall_ad
    move-exception p1

    move-object v5, p1

    if-eqz v0, :cond_b4

    .line 1158
    :try_start_b1
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V

    :cond_b4
    throw v5
    :try_end_b5
    .catchall {:try_start_b1 .. :try_end_b5} :catchall_b5

    :catchall_b5
    move-exception p1

    if-eqz v5, :cond_be

    if-eq v5, p1, :cond_bd

    :try_start_ba
    invoke-virtual {v5, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_bd
    move-object p1, v5

    :cond_be
    throw p1
    :try_end_bf
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_ba .. :try_end_bf} :catch_bf

    :catch_bf
    :cond_bf
    :goto_bf
    return-void
.end method

.method private endInput()V
    .registers 4

    .line 949
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->streamPosition()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->setNumBytesRead(J)Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    const/4 v0, 0x0

    .line 950
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    return-void
.end method

.method private firstChildOf(Lorg/eclipse/jgit/transport/PackedObjectInfo;)Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;
    .registers 11

    .line 807
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/PackParser;->removeBaseById(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/transport/PackParser;->reverse(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;)Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-result-object v0

    .line 808
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->baseByPos:Lorg/eclipse/jgit/util/LongMap;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/util/LongMap;->remove(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/PackParser;->reverse(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;)Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-result-object p1

    if-nez v0, :cond_1b

    return-object p1

    :cond_1b
    if-nez p1, :cond_1e

    return-object v0

    :cond_1e
    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    :goto_21
    if-nez v0, :cond_26

    if-nez p1, :cond_26

    return-object v2

    :cond_26
    if-eqz p1, :cond_36

    if-eqz v0, :cond_33

    .line 819
    iget-wide v4, v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->position:J

    iget-wide v6, p1, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->position:J

    cmp-long v4, v4, v6

    if-gez v4, :cond_33

    goto :goto_36

    .line 824
    :cond_33
    iget-object v4, p1, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    goto :goto_3c

    .line 821
    :cond_36
    :goto_36
    iget-object v4, v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-object v8, v4

    move-object v4, p1

    move-object p1, v0

    move-object v0, v8

    :goto_3c
    if-eqz v3, :cond_41

    .line 827
    iput-object p1, v3, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    goto :goto_42

    :cond_41
    move-object v2, p1

    .line 831
    :goto_42
    iput-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-object v3, p1

    move-object p1, v4

    goto :goto_21
.end method

.method private growEntries(I)V
    .registers 5

    .line 887
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackParser;->expectedObjectCount:J

    long-to-int v0, v0

    add-int/2addr v0, p1

    new-array p1, v0, [Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 888
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    const/4 v1, 0x0

    iget v2, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    invoke-static {v0, v1, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 889
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    return-void
.end method

.method private indexOneObject()V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p0

    .line 955
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/transport/PackParser;->streamPosition()J

    move-result-wide v8

    .line 958
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {v7, v0}, Lorg/eclipse/jgit/transport/PackParser;->readFrom(Lorg/eclipse/jgit/transport/PackParser$Source;)I

    move-result v0

    .line 959
    iget-object v1, v7, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    int-to-byte v2, v0

    const/4 v10, 0x0

    aput-byte v2, v1, v10

    shr-int/lit8 v1, v0, 0x4

    const/4 v2, 0x7

    and-int/lit8 v6, v1, 0x7

    and-int/lit8 v1, v0, 0xf

    int-to-long v3, v1

    const/4 v11, 0x1

    const/4 v1, 0x4

    move-wide v12, v3

    move v14, v11

    move v3, v1

    :goto_1f
    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_12a

    .line 971
    invoke-direct {v7, v6, v12, v13}, Lorg/eclipse/jgit/transport/PackParser;->checkIfTooLarge(IJ)V

    if-eq v6, v11, :cond_10f

    const/4 v0, 0x2

    if-eq v6, v0, :cond_10f

    const/4 v0, 0x3

    if-eq v6, v0, :cond_10f

    if-eq v6, v1, :cond_10f

    const/4 v0, 0x6

    if-eq v6, v0, :cond_aa

    if-ne v6, v2, :cond_92

    .line 1009
    iget-object v0, v7, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->addRefDelta()Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    .line 1010
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    const/16 v1, 0x14

    invoke-virtual {v7, v0, v1}, Lorg/eclipse/jgit/transport/PackParser;->fill(Lorg/eclipse/jgit/transport/PackParser$Source;I)I

    move-result v0

    .line 1011
    iget-object v2, v7, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    invoke-static {v2, v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 1012
    iget-object v2, v7, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget-object v4, v7, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    invoke-static {v2, v0, v4, v14, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v14, v1

    .line 1014
    invoke-virtual {v7, v1}, Lorg/eclipse/jgit/transport/PackParser;->use(I)V

    .line 1015
    iget-object v0, v7, Lorg/eclipse/jgit/transport/PackParser;->baseById:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;

    if-nez v0, :cond_67

    .line 1017
    new-instance v0, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;

    invoke-direct {v0, v3}, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1018
    iget-object v1, v7, Lorg/eclipse/jgit/transport/PackParser;->baseById:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    :cond_67
    move-object v6, v0

    move-object/from16 v0, p0

    move-wide v1, v8

    move-wide v4, v12

    .line 1020
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/transport/PackParser;->onBeginRefDelta(JLorg/eclipse/jgit/lib/AnyObjectId;J)V

    .line 1021
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-object v1, v7, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    invoke-virtual {v7, v0, v1, v10, v14}, Lorg/eclipse/jgit/transport/PackParser;->onObjectHeader(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V

    .line 1022
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {v7, v0, v12, v13}, Lorg/eclipse/jgit/transport/PackParser;->inflateAndSkip(Lorg/eclipse/jgit/transport/PackParser$Source;J)V

    .line 1023
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/transport/PackParser;->onEndDelta()Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-result-object v0

    .line 1024
    iput-wide v8, v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->position:J

    .line 1025
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/transport/PackParser;->streamPosition()J

    move-result-wide v1

    sub-long/2addr v1, v8

    iput-wide v1, v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->sizeBeforeInflating:J

    .line 1026
    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;->add(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;)V

    .line 1027
    iget v0, v7, Lorg/eclipse/jgit/transport/PackParser;->deltaCount:I

    add-int/2addr v0, v11

    iput v0, v7, Lorg/eclipse/jgit/transport/PackParser;->deltaCount:I

    goto/16 :goto_129

    .line 1032
    :cond_92
    new-instance v0, Ljava/io/IOException;

    .line 1033
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v2, v11, [Ljava/lang/Object;

    .line 1034
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v10

    .line 1033
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1032
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 985
    :cond_aa
    iget-object v0, v7, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->addOffsetDelta()Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    .line 986
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {v7, v0}, Lorg/eclipse/jgit/transport/PackParser;->readFrom(Lorg/eclipse/jgit/transport/PackParser$Source;)I

    move-result v0

    .line 987
    iget-object v1, v7, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    add-int/lit8 v3, v14, 0x1

    int-to-byte v4, v0

    aput-byte v4, v1, v14

    and-int/lit8 v1, v0, 0x7f

    int-to-long v4, v1

    :goto_bf
    move v14, v3

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_f9

    sub-long v5, v8, v4

    move-object/from16 v0, p0

    move-wide v1, v8

    move-wide v3, v5

    move-wide v15, v5

    move-wide v5, v12

    .line 997
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/transport/PackParser;->onBeginOfsDelta(JJJ)V

    .line 998
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-object v1, v7, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    invoke-virtual {v7, v0, v1, v10, v14}, Lorg/eclipse/jgit/transport/PackParser;->onObjectHeader(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V

    .line 999
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {v7, v0, v12, v13}, Lorg/eclipse/jgit/transport/PackParser;->inflateAndSkip(Lorg/eclipse/jgit/transport/PackParser$Source;J)V

    .line 1000
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/transport/PackParser;->onEndDelta()Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-result-object v0

    .line 1001
    iput-wide v8, v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->position:J

    .line 1002
    iget-object v1, v7, Lorg/eclipse/jgit/transport/PackParser;->baseByPos:Lorg/eclipse/jgit/util/LongMap;

    move-wide v2, v15

    invoke-virtual {v1, v2, v3, v0}, Lorg/eclipse/jgit/util/LongMap;->put(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    iput-object v1, v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    .line 1003
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/transport/PackParser;->streamPosition()J

    move-result-wide v1

    sub-long/2addr v1, v8

    iput-wide v1, v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->sizeBeforeInflating:J

    .line 1004
    iget v0, v7, Lorg/eclipse/jgit/transport/PackParser;->deltaCount:I

    add-int/2addr v0, v11

    iput v0, v7, Lorg/eclipse/jgit/transport/PackParser;->deltaCount:I

    goto :goto_129

    :cond_f9
    const-wide/16 v0, 0x1

    add-long/2addr v4, v0

    .line 991
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {v7, v0}, Lorg/eclipse/jgit/transport/PackParser;->readFrom(Lorg/eclipse/jgit/transport/PackParser$Source;)I

    move-result v0

    .line 992
    iget-object v1, v7, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    add-int/lit8 v3, v14, 0x1

    int-to-byte v6, v0

    aput-byte v6, v1, v14

    shl-long/2addr v4, v2

    and-int/lit8 v1, v0, 0x7f

    int-to-long v14, v1

    add-long/2addr v4, v14

    goto :goto_bf

    .line 978
    :cond_10f
    iget-object v0, v7, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->addWholeObject(I)Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    move-object/from16 v0, p0

    move-wide v1, v8

    move v3, v6

    move-wide v4, v12

    .line 979
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/transport/PackParser;->onBeginWholeObject(JIJ)V

    .line 980
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-object v1, v7, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    invoke-virtual {v7, v0, v1, v10, v14}, Lorg/eclipse/jgit/transport/PackParser;->onObjectHeader(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V

    move-object/from16 v0, p0

    move-wide v1, v8

    .line 981
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/PackParser;->whole(JIJ)V

    :goto_129
    return-void

    .line 965
    :cond_12a
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {v7, v0}, Lorg/eclipse/jgit/transport/PackParser;->readFrom(Lorg/eclipse/jgit/transport/PackParser$Source;)I

    move-result v0

    .line 966
    iget-object v4, v7, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    add-int/lit8 v5, v14, 0x1

    int-to-byte v15, v0

    aput-byte v15, v4, v14

    and-int/lit8 v4, v0, 0x7f

    int-to-long v14, v4

    shl-long/2addr v14, v3

    add-long/2addr v12, v14

    add-int/2addr v3, v2

    move v14, v5

    goto/16 :goto_1f
.end method

.method private inflate(Lorg/eclipse/jgit/transport/PackParser$Source;J)Ljava/io/InputStream;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1633
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->open(Lorg/eclipse/jgit/transport/PackParser$Source;J)V

    .line 1634
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    return-object p1
.end method

.method private inflateAndReturn(Lorg/eclipse/jgit/transport/PackParser$Source;J)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    long-to-int v0, p2

    .line 1624
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 1625
    :try_start_4
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/PackParser;->inflate(Lorg/eclipse/jgit/transport/PackParser$Source;J)Ljava/io/InputStream;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_19

    const/4 p2, 0x0

    .line 1626
    :try_start_9
    invoke-static {p1, v1, p2, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_12

    if-eqz p1, :cond_11

    .line 1627
    :try_start_e
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_11
    return-object v1

    :catchall_12
    move-exception v2

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_18
    throw v2
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_19

    :catchall_19
    move-exception p1

    if-eqz v2, :cond_22

    if-eq v2, p1, :cond_21

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_21
    move-object p1, v2

    :cond_22
    throw p1
.end method

.method private inflateAndSkip(Lorg/eclipse/jgit/transport/PackParser$Source;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1617
    :try_start_1
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/PackParser;->inflate(Lorg/eclipse/jgit/transport/PackParser$Source;J)Ljava/io/InputStream;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_15

    .line 1618
    :try_start_5
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_e

    if-eqz p1, :cond_d

    .line 1619
    :try_start_a
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_d
    return-void

    :catchall_e
    move-exception v0

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_14
    throw v0
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_15

    :catchall_15
    move-exception p1

    if-eqz v0, :cond_1e

    if-eq v0, p1, :cond_1d

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    move-object p1, v0

    :cond_1e
    throw p1
.end method

.method private needNewObjectIds()Z
    .registers 2

    .line 259
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->newObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private openDatabase(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1197
    iput v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    .line 1198
    iput v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    .line 1199
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/PackParser;->seekDatabase(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object p1

    return-object p1
.end method

.method private openDatabase(Lorg/eclipse/jgit/transport/PackedObjectInfo;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1190
    iput v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    .line 1191
    iput v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    .line 1192
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/PackParser;->seekDatabase(Lorg/eclipse/jgit/transport/PackedObjectInfo;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object p1

    return-object p1
.end method

.method private processDeltas(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 575
    instance-of v0, p1, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;

    if-eqz v0, :cond_e

    .line 576
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;

    const-wide/16 v1, 0x3e8

    .line 577
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 576
    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;->setDelayStart(JLjava/util/concurrent/TimeUnit;)V

    .line 579
    :cond_e
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->resolvingDeltas:Ljava/lang/String;

    iget v1, p0, Lorg/eclipse/jgit/transport/PackParser;->deltaCount:I

    invoke-interface {p1, v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 580
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/PackParser;->resolveDeltas(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 581
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    int-to-long v0, v0

    iget-wide v2, p0, Lorg/eclipse/jgit/transport/PackParser;->expectedObjectCount:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_76

    .line 582
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PackParser;->isAllowThin()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_58

    .line 588
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/PackParser;->resolveDeltasWithExternalBases(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 590
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    int-to-long v3, v0

    iget-wide v5, p0, Lorg/eclipse/jgit/transport/PackParser;->expectedObjectCount:J

    cmp-long v0, v3, v5

    if-ltz v0, :cond_3a

    goto :goto_76

    .line 591
    :cond_3a
    new-instance p1, Ljava/io/IOException;

    .line 592
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->packHasUnresolvedDeltas:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 593
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/PackParser;->expectedObjectCount:J

    iget v5, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    int-to-long v5, v5

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v1

    .line 591
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 583
    :cond_58
    new-instance p1, Ljava/io/IOException;

    .line 584
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->packHasUnresolvedDeltas:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 585
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/PackParser;->expectedObjectCount:J

    iget v5, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    int-to-long v5, v5

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v1

    .line 583
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 596
    :cond_76
    :goto_76
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void
.end method

.method private readFrom(Lorg/eclipse/jgit/transport/PackParser$Source;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1204
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    const/4 v1, 0x1

    if-nez v0, :cond_8

    .line 1205
    invoke-virtual {p0, p1, v1}, Lorg/eclipse/jgit/transport/PackParser;->fill(Lorg/eclipse/jgit/transport/PackParser$Source;I)I

    .line 1206
    :cond_8
    iget p1, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    sub-int/2addr p1, v1

    iput p1, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    .line 1207
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method private readPackFooter()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 917
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->sync()V

    .line 918
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->packDigest:Ljava/security/MessageDigest;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    .line 920
    sget-object v1, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    const/16 v2, 0x14

    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->fill(Lorg/eclipse/jgit/transport/PackParser$Source;I)I

    move-result v1

    new-array v3, v2, [B

    .line 922
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    const/4 v5, 0x0

    invoke-static {v4, v1, v3, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 923
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/transport/PackParser;->use(I)V

    .line 925
    iget v1, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    const-string v2, "\\x"

    const/4 v4, 0x1

    if-eqz v1, :cond_55

    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/PackParser;->expectDataAfterPackFooter:Z

    if-eqz v1, :cond_28

    goto :goto_55

    .line 926
    :cond_28
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 927
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->expectedEOFReceived:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    .line 928
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget v6, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    aget-byte v2, v2, v6

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v5

    .line 926
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 929
    :cond_55
    :goto_55
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PackParser;->isCheckEofAfterPackFooter()Z

    move-result v1

    if-eqz v1, :cond_89

    .line 930
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    if-gez v1, :cond_64

    goto :goto_9e

    .line 932
    :cond_64
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 933
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->expectedEOFReceived:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    .line 934
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v5

    .line 932
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 935
    :cond_89
    iget v1, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    if-lez v1, :cond_9e

    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/PackParser;->expectDataAfterPackFooter:Z

    if-eqz v1, :cond_9e

    .line 936
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->reset()V

    .line 937
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    iget v2, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    int-to-long v4, v2

    invoke-static {v1, v4, v5}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V

    .line 940
    :cond_9e
    :goto_9e
    invoke-static {v0, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_a8

    .line 944
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/transport/PackParser;->onPackFooter([B)V

    return-void

    .line 941
    :cond_a8
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 942
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectPackfileChecksumIncorrect:Ljava/lang/String;

    .line 941
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readPackHeader()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 893
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PackParser;->expectDataAfterPackFooter:Z

    if-eqz v0, :cond_21

    .line 894
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 897
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/io/InputStream;->mark(I)V

    goto :goto_21

    .line 895
    :cond_15
    new-instance v0, Ljava/io/IOException;

    .line 896
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->inputStreamMustSupportMark:Ljava/lang/String;

    .line 895
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 900
    :cond_21
    :goto_21
    sget-object v0, Lorg/eclipse/jgit/lib/Constants;->PACK_SIGNATURE:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x4

    .line 901
    sget-object v1, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-virtual {p0, v1, v0}, Lorg/eclipse/jgit/transport/PackParser;->fill(Lorg/eclipse/jgit/transport/PackParser$Source;I)I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    .line 902
    :goto_30
    sget-object v4, Lorg/eclipse/jgit/lib/Constants;->PACK_SIGNATURE:[B

    array-length v4, v4

    if-lt v3, v4, :cond_75

    .line 906
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    add-int/lit8 v4, v1, 0x4

    invoke-static {v3, v4}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v3

    const-wide/16 v5, 0x2

    cmp-long v5, v3, v5

    if-eqz v5, :cond_63

    const-wide/16 v5, 0x3

    cmp-long v5, v3, v5

    if-nez v5, :cond_4a

    goto :goto_63

    .line 908
    :cond_4a
    new-instance v0, Ljava/io/IOException;

    .line 909
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unsupportedPackVersion:Ljava/lang/String;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v5, v2

    .line 908
    invoke-static {v1, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 910
    :cond_63
    :goto_63
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    add-int/lit8 v1, v1, 0x8

    invoke-static {v2, v1}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v1

    .line 911
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/PackParser;->use(I)V

    .line 912
    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->setExpectedObjectCount(J)V

    .line 913
    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->onPackHeader(J)V

    return-void

    .line 903
    :cond_75
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    add-int v5, v1, v3

    aget-byte v4, v4, v5

    sget-object v5, Lorg/eclipse/jgit/lib/Constants;->PACK_SIGNATURE:[B

    aget-byte v5, v5, v3

    if-ne v4, v5, :cond_84

    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    .line 904
    :cond_84
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->notAPACKFile:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private removeBaseById(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;
    .registers 3

    .line 791
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->baseById:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;

    if-eqz p1, :cond_f

    .line 792
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;->remove()Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-result-object p1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    return-object p1
.end method

.method private resolveDeltas(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 601
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    const/4 v1, 0x0

    :goto_3
    if-lt v1, v0, :cond_6

    return-void

    .line 603
    :cond_6
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    aget-object v2, v2, v1

    invoke-direct {p0, v2, p1}, Lorg/eclipse/jgit/transport/PackParser;->resolveDeltas(Lorg/eclipse/jgit/transport/PackedObjectInfo;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 604
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v2

    if-nez v2, :cond_16

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 605
    :cond_16
    new-instance p1, Ljava/io/IOException;

    .line 606
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->downloadCancelledDuringIndexing:Ljava/lang/String;

    .line 605
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private resolveDeltas(Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;ILorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 646
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->addDeltaObject(I)Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    :cond_5
    const/4 v0, 0x1

    .line 648
    invoke-interface {p4, v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 649
    iget-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->delta:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    invoke-direct {p0, v1, p3}, Lorg/eclipse/jgit/transport/PackParser;->openDatabase(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object p3

    .line 650
    iget v1, p3, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->type:I

    const/4 v2, 0x6

    const/4 v3, 0x0

    if-eq v1, v2, :cond_33

    const/4 v2, 0x7

    if-ne v1, v2, :cond_19

    goto :goto_33

    .line 656
    :cond_19
    new-instance p1, Ljava/io/IOException;

    .line 657
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array p4, v0, [Ljava/lang/Object;

    .line 658
    iget p3, p3, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->type:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p4, v3

    .line 656
    invoke-static {p2, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 661
    :cond_33
    :goto_33
    sget-object v1, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-wide v4, p3, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->size:J

    invoke-direct {p0, v1, v4, v5}, Lorg/eclipse/jgit/transport/PackParser;->inflateAndReturn(Lorg/eclipse/jgit/transport/PackParser$Source;J)[B

    move-result-object v1

    .line 662
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->getResultSize([B)J

    move-result-wide v4

    invoke-direct {p0, p2, v4, v5}, Lorg/eclipse/jgit/transport/PackParser;->checkIfTooLarge(IJ)V

    .line 664
    iget-object v2, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->parent:Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    invoke-static {v2, v1}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->apply([B[B)[B

    move-result-object v1

    iput-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    .line 667
    iget-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->delta:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    iget v1, v1, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->crc:I

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/transport/PackParser;->checkCRC(I)Z

    move-result v1

    if-eqz v1, :cond_d1

    .line 672
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->objectHasher:Lorg/eclipse/jgit/util/sha1/SHA1;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->reset()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    .line 673
    invoke-static {p2}, Lorg/eclipse/jgit/lib/Constants;->encodedTypeString(I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/16 v1, 0x20

    .line 674
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 675
    iget-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    array-length v1, v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    .line 676
    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 677
    iget-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    .line 678
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->digest(Lorg/eclipse/jgit/lib/MutableObjectId;)V

    .line 680
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    invoke-virtual {p0, v0, p2, v1}, Lorg/eclipse/jgit/transport/PackParser;->verifySafeObject(Lorg/eclipse/jgit/lib/AnyObjectId;I[B)V

    .line 681
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PackParser;->isCheckObjectCollisions()Z

    move-result v0

    if-eqz v0, :cond_a4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_a4

    .line 682
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v4, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    .line 683
    iget-object v0, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->delta:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    iget-wide v5, v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->sizeBeforeInflating:J

    move-object v1, p0

    move v3, p2

    .line 682
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/transport/PackParser;->checkObjectCollision(Lorg/eclipse/jgit/lib/AnyObjectId;I[BJ)V

    .line 687
    :cond_a4
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->delta:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    iget-object v2, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->parent:Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->id:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p0, v0, v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->newInfo(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/PackedObjectInfo;

    move-result-object v0

    .line 688
    iget-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->delta:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    iget-wide v1, v1, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->position:J

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setOffset(J)V

    .line 689
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setType(I)V

    .line 690
    iget-object v1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    invoke-virtual {p0, v0, p2, v1}, Lorg/eclipse/jgit/transport/PackParser;->onInflatedObjectData(Lorg/eclipse/jgit/transport/PackedObjectInfo;I[B)V

    .line 691
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PackParser;->addObjectAndTrack(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V

    .line 692
    iput-object v0, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 694
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PackParser;->firstChildOf(Lorg/eclipse/jgit/transport/PackedObjectInfo;)Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-result-object v0

    iput-object v0, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->nextChild:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    .line 695
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->next()Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    move-result-object p1

    if-nez p1, :cond_5

    return-void

    .line 668
    :cond_d1
    new-instance p2, Ljava/io/IOException;

    .line 669
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->corruptionDetectedReReadingAt:Ljava/lang/String;

    new-array p4, v0, [Ljava/lang/Object;

    .line 670
    iget-object p1, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->delta:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    iget-wide v0, p1, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->position:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p4, v3

    .line 668
    invoke-static {p3, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private resolveDeltas(Lorg/eclipse/jgit/transport/PackedObjectInfo;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 612
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/PackParser;->firstChildOf(Lorg/eclipse/jgit/transport/PackedObjectInfo;)Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 616
    :cond_7
    new-instance v1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    invoke-direct {v1}, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;-><init>()V

    .line 617
    iput-object v0, v1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->nextChild:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    .line 619
    new-instance v0, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/PackParser;->openDatabase(Lorg/eclipse/jgit/transport/PackedObjectInfo;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object v0

    .line 620
    iget v2, v0, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->type:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v2, v4, :cond_41

    const/4 v5, 0x2

    if-eq v2, v5, :cond_41

    const/4 v5, 0x3

    if-eq v2, v5, :cond_41

    const/4 v5, 0x4

    if-ne v2, v5, :cond_27

    goto :goto_41

    .line 629
    :cond_27
    new-instance p1, Ljava/io/IOException;

    .line 630
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/Object;

    .line 631
    iget v0, v0, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->type:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v3

    .line 629
    invoke-static {p2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 625
    :cond_41
    :goto_41
    sget-object v2, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-wide v5, v0, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->size:J

    invoke-direct {p0, v2, v5, v6}, Lorg/eclipse/jgit/transport/PackParser;->inflateAndReturn(Lorg/eclipse/jgit/transport/PackParser$Source;J)[B

    move-result-object v2

    iput-object v2, v1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    .line 626
    iput-object p1, v1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 634
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getCRC()I

    move-result v2

    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/transport/PackParser;->checkCRC(I)Z

    move-result v2

    if-eqz v2, :cond_61

    .line 640
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->next()Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    move-result-object p1

    iget v1, v0, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->type:I

    invoke-direct {p0, p1, v1, v0, p2}, Lorg/eclipse/jgit/transport/PackParser;->resolveDeltas(Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;ILorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-void

    .line 635
    :cond_61
    new-instance p2, Ljava/io/IOException;

    .line 636
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->corruptionDetectedReReadingAt:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/Object;

    .line 637
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v1, v3

    .line 635
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private resolveDeltasWithExternalBases(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 838
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->baseById:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PackParser;->growEntries(I)V

    .line 840
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PackParser;->needBaseObjectIds:Z

    if-eqz v0, :cond_14

    .line 841
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->baseObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    .line 843
    :cond_14
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 844
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->baseById:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_48

    .line 876
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_35

    .line 881
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PackParser;->onEndThinPack()V

    return-void

    .line 876
    :cond_35
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;

    .line 877
    iget-object v1, v0, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;->head:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    if-nez v1, :cond_40

    goto :goto_2b

    .line 878
    :cond_40
    new-instance p1, Lorg/eclipse/jgit/errors/MissingObjectException;

    const-string v1, "delta base"

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p1

    .line 844
    :cond_48
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;

    .line 845
    iget-object v3, v2, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;->head:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    if-nez v3, :cond_53

    goto :goto_21

    .line 848
    :cond_53
    iget-boolean v3, p0, Lorg/eclipse/jgit/transport/PackParser;->needBaseObjectIds:Z

    if-eqz v3, :cond_5c

    .line 849
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser;->baseObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->add(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 853
    :cond_5c
    :try_start_5c
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v3
    :try_end_62
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_5c .. :try_end_62} :catch_b6

    .line 859
    new-instance v4, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    invoke-direct {v4}, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;-><init>()V

    const v5, 0x7fffffff

    .line 860
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object v5

    iput-object v5, v4, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    .line 861
    iput-object v2, v4, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 862
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectLoader;->getType()I

    move-result v3

    const/4 v5, 0x0

    .line 863
    invoke-virtual {p0, v2, v5, v5}, Lorg/eclipse/jgit/transport/PackParser;->newInfo(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/PackedObjectInfo;

    move-result-object v2

    .line 864
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setType(I)V

    .line 865
    iget-object v5, v4, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    invoke-virtual {p0, v3, v5, v2}, Lorg/eclipse/jgit/transport/PackParser;->onAppendBase(I[BLorg/eclipse/jgit/transport/PackedObjectInfo;)Z

    move-result v5

    if-eqz v5, :cond_90

    .line 866
    iget-object v5, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    iget v6, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    aput-object v2, v5, v6

    .line 867
    :cond_90
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/PackParser;->firstChildOf(Lorg/eclipse/jgit/transport/PackedObjectInfo;)Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-result-object v2

    iput-object v2, v4, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->nextChild:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    .line 868
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->next()Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    move-result-object v2

    .line 869
    new-instance v4, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    invoke-direct {v4}, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;-><init>()V

    .line 868
    invoke-direct {p0, v2, v3, v4, p1}, Lorg/eclipse/jgit/transport/PackParser;->resolveDeltas(Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;ILorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 871
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v2

    if-nez v2, :cond_aa

    goto/16 :goto_21

    .line 872
    :cond_aa
    new-instance p1, Ljava/io/IOException;

    .line 873
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->downloadCancelledDuringIndexing:Ljava/lang/String;

    .line 872
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 855
    :catch_b6
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_21
.end method

.method private static reverse(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;)Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;
    .registers 3

    const/4 v0, 0x0

    :goto_1
    if-nez p0, :cond_4

    return-object v0

    .line 798
    :cond_4
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    .line 799
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    move-object v0, p0

    move-object p0, v1

    goto :goto_1
.end method

.method private streamPosition()J
    .registers 5

    .line 1185
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bBase:J

    iget v2, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private sync()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1253
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->packDigest:Ljava/security/MessageDigest;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget v2, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 1254
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget v1, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    invoke-virtual {p0, v0, v3, v1}, Lorg/eclipse/jgit/transport/PackParser;->onStoreStream([BII)V

    .line 1255
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PackParser;->expectDataAfterPackFooter:Z

    if-eqz v0, :cond_31

    .line 1256
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    if-lez v0, :cond_28

    .line 1257
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    .line 1258
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    iget v1, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V

    .line 1259
    iput v3, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    .line 1261
    :cond_28
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/io/InputStream;->mark(I)V

    goto :goto_3c

    .line 1262
    :cond_31
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    if-lez v0, :cond_3c

    .line 1263
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget v2, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    invoke-static {v1, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1264
    :cond_3c
    :goto_3c
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bBase:J

    iget v2, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    int-to-long v4, v2

    add-long/2addr v0, v4

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bBase:J

    .line 1265
    iput v3, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    return-void
.end method

.method private whole(JIJ)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1040
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->objectHasher:Lorg/eclipse/jgit/util/sha1/SHA1;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->reset()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    .line 1041
    invoke-static {p3}, Lorg/eclipse/jgit/lib/Constants;->encodedTypeString(I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/16 v1, 0x20

    .line 1042
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 1043
    invoke-static {p4, p5}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/4 v1, 0x0

    .line 1044
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne p3, v2, :cond_72

    .line 1048
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PackParser;->buffer()[B

    move-result-object v2

    .line 1050
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PackParser;->objCheck:Lorg/eclipse/jgit/lib/ObjectChecker;

    if-eqz v4, :cond_2e

    .line 1051
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectChecker;->newBlobObjectChecker()Lorg/eclipse/jgit/lib/BlobObjectChecker;

    move-result-object v4

    goto :goto_2f

    :cond_2e
    move-object v4, v3

    :goto_2f
    if-nez v4, :cond_33

    .line 1054
    sget-object v4, Lorg/eclipse/jgit/lib/BlobObjectChecker;->NULL_CHECKER:Lorg/eclipse/jgit/lib/BlobObjectChecker;

    .line 1057
    :cond_33
    :try_start_33
    sget-object v5, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {p0, v5, p4, p5}, Lorg/eclipse/jgit/transport/PackParser;->inflate(Lorg/eclipse/jgit/transport/PackParser$Source;J)Ljava/io/InputStream;

    move-result-object v5
    :try_end_39
    .catchall {:try_start_33 .. :try_end_39} :catchall_68

    const-wide/16 v6, 0x0

    :goto_3b
    cmp-long v8, v6, p4

    if-ltz v8, :cond_40

    goto :goto_46

    .line 1059
    :cond_40
    :try_start_40
    invoke-virtual {v5, v2}, Ljava/io/InputStream;->read([B)I

    move-result v8
    :try_end_44
    .catchall {:try_start_40 .. :try_end_44} :catchall_60

    if-gtz v8, :cond_57

    :goto_46
    if-eqz v5, :cond_4b

    .line 1066
    :try_start_48
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_68

    .line 1067
    :cond_4b
    iget-object p4, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0, p4}, Lorg/eclipse/jgit/util/sha1/SHA1;->digest(Lorg/eclipse/jgit/lib/MutableObjectId;)V

    .line 1068
    iget-object p4, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-interface {v4, p4}, Lorg/eclipse/jgit/lib/BlobObjectChecker;->endBlob(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    move-object p4, v3

    goto :goto_85

    .line 1062
    :cond_57
    :try_start_57
    invoke-virtual {v0, v2, v1, v8}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    .line 1063
    invoke-interface {v4, v2, v1, v8}, Lorg/eclipse/jgit/lib/BlobObjectChecker;->update([BII)V
    :try_end_5d
    .catchall {:try_start_57 .. :try_end_5d} :catchall_60

    int-to-long v8, v8

    add-long/2addr v6, v8

    goto :goto_3b

    :catchall_60
    move-exception p1

    move-object v3, p1

    if-eqz v5, :cond_67

    .line 1066
    :try_start_64
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    :cond_67
    throw v3
    :try_end_68
    .catchall {:try_start_64 .. :try_end_68} :catchall_68

    :catchall_68
    move-exception p1

    if-eqz v3, :cond_71

    if-eq v3, p1, :cond_70

    invoke-virtual {v3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_70
    move-object p1, v3

    :cond_71
    throw p1

    .line 1071
    :cond_72
    sget-object v1, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {p0, v1, p4, p5}, Lorg/eclipse/jgit/transport/PackParser;->inflateAndReturn(Lorg/eclipse/jgit/transport/PackParser$Source;J)[B

    move-result-object p4

    .line 1072
    invoke-virtual {v0, p4}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    .line 1073
    iget-object p5, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0, p5}, Lorg/eclipse/jgit/util/sha1/SHA1;->digest(Lorg/eclipse/jgit/lib/MutableObjectId;)V

    .line 1074
    iget-object p5, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {p0, p5, p3, p4}, Lorg/eclipse/jgit/transport/PackParser;->verifySafeObject(Lorg/eclipse/jgit/lib/AnyObjectId;I[B)V

    .line 1077
    :goto_85
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->streamPosition()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 1078
    iget-object p5, p0, Lorg/eclipse/jgit/transport/PackParser;->tempObjectId:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {p0, p5, v3, v3}, Lorg/eclipse/jgit/transport/PackParser;->newInfo(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/PackedObjectInfo;

    move-result-object p5

    .line 1079
    invoke-virtual {p5, p1, p2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setOffset(J)V

    .line 1080
    invoke-virtual {p5, p3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setType(I)V

    .line 1081
    invoke-virtual {p5, v0, v1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setSize(J)V

    .line 1082
    invoke-virtual {p0, p5}, Lorg/eclipse/jgit/transport/PackParser;->onEndWholeObject(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V

    if-eqz p4, :cond_a1

    .line 1084
    invoke-virtual {p0, p5, p3, p4}, Lorg/eclipse/jgit/transport/PackParser;->onInflatedObjectData(Lorg/eclipse/jgit/transport/PackedObjectInfo;I[B)V

    .line 1085
    :cond_a1
    invoke-direct {p0, p5}, Lorg/eclipse/jgit/transport/PackParser;->addObjectAndTrack(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V

    .line 1087
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PackParser;->isCheckObjectCollisions()Z

    move-result p1

    if-eqz p1, :cond_af

    .line 1088
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->collisionCheckObjs:Lorg/eclipse/jgit/util/BlockList;

    invoke-virtual {p1, p5}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    :cond_af
    return-void
.end method


# virtual methods
.method protected buffer()[B
    .registers 2

    .line 1274
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->tempBuffer:[B

    return-object v0
.end method

.method protected abstract checkCRC(I)Z
.end method

.method fill(Lorg/eclipse/jgit/transport/PackParser$Source;I)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1218
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    if-lt v0, p2, :cond_7

    .line 1248
    iget p1, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    return p1

    .line 1219
    :cond_7
    iget v1, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    add-int/2addr v1, v0

    .line 1220
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    array-length v2, v2

    sub-int/2addr v2, v1

    add-int/2addr v0, v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ge v0, p2, :cond_3b

    .line 1222
    invoke-static {}, Lorg/eclipse/jgit/transport/PackParser;->$SWITCH_TABLE$org$eclipse$jgit$transport$PackParser$Source()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackParser$Source;->ordinal()I

    move-result v1

    aget v0, v0, v1

    if-eq v0, v4, :cond_31

    if-eq v0, v3, :cond_22

    goto :goto_34

    .line 1227
    :cond_22
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    const/4 v1, 0x0

    if-lez v0, :cond_2e

    .line 1228
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget v5, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    invoke-static {v2, v5, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1229
    :cond_2e
    iput v1, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    goto :goto_34

    .line 1224
    :cond_31
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->sync()V

    .line 1232
    :goto_34
    iget v1, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    .line 1233
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    array-length v0, v0

    sub-int v2, v0, v1

    .line 1235
    :cond_3b
    invoke-static {}, Lorg/eclipse/jgit/transport/PackParser;->$SWITCH_TABLE$org$eclipse$jgit$transport$PackParser$Source()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackParser$Source;->ordinal()I

    move-result v5

    aget v0, v0, v5

    if-eq v0, v4, :cond_51

    if-eq v0, v3, :cond_4a

    goto :goto_59

    .line 1240
    :cond_4a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    invoke-virtual {p0, v0, v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->readDatabase([BII)I

    move-result v1

    goto :goto_59

    .line 1237
    :cond_51
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->in:Ljava/io/InputStream;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    invoke-virtual {v0, v3, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    :goto_59
    if-lez v1, :cond_61

    .line 1246
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    goto :goto_0

    .line 1244
    :cond_61
    new-instance p1, Ljava/io/EOFException;

    .line 1245
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->packfileIsTruncatedNoParam:Ljava/lang/String;

    .line 1244
    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getBaseObjectIds()Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/lib/ObjectIdSubclassMap<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 334
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->baseObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    if-eqz v0, :cond_5

    return-object v0

    .line 336
    :cond_5
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;-><init>()V

    return-object v0
.end method

.method public getLockMessage()Ljava/lang/String;
    .registers 2

    .line 379
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->lockMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getNewObjectIds()Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/lib/ObjectIdSubclassMap<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 323
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->newObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    if-eqz v0, :cond_5

    return-object v0

    .line 325
    :cond_5
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;-><init>()V

    return-object v0
.end method

.method public getObject(I)Lorg/eclipse/jgit/transport/PackedObjectInfo;
    .registers 3

    .line 431
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getObjectCount()I
    .registers 2

    .line 416
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    return v0
.end method

.method public getPackSize()J
    .registers 3

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getReceivedPackStatistics()Lorg/eclipse/jgit/transport/ReceivedPackStatistics;
    .registers 2

    .line 480
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->build()Lorg/eclipse/jgit/transport/ReceivedPackStatistics;

    move-result-object v0

    return-object v0
.end method

.method public getSortedObjectList(Ljava/util/Comparator;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;"
        }
    .end annotation

    .line 450
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    iget v1, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    .line 451
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 452
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->entryCount:I

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    array-length v1, v1

    if-ge v0, v1, :cond_19

    .line 453
    invoke-interface {p1, v2, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    :cond_19
    return-object p1
.end method

.method public isAllowThin()Z
    .registers 2

    .line 190
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PackParser;->allowThin:Z

    return v0
.end method

.method public isCheckEofAfterPackFooter()Z
    .registers 2

    .line 283
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PackParser;->checkEofAfterPackFooter:Z

    return v0
.end method

.method protected isCheckObjectCollisions()Z
    .registers 2

    .line 213
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PackParser;->checkObjectCollisions:Z

    return v0
.end method

.method public isExpectDataAfterPackFooter()Z
    .registers 2

    .line 302
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PackParser;->expectDataAfterPackFooter:Z

    return v0
.end method

.method protected newInfo(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/PackedObjectInfo;
    .registers 4

    .line 1293
    new-instance p3, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    invoke-direct {p3, p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    if-eqz p2, :cond_c

    .line 1295
    iget p1, p2, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->crc:I

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setCRC(I)V

    :cond_c
    return-object p3
.end method

.method protected abstract onAppendBase(I[BLorg/eclipse/jgit/transport/PackedObjectInfo;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onBeginOfsDelta(JJJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onBeginRefDelta(JLorg/eclipse/jgit/lib/AnyObjectId;J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onBeginWholeObject(JIJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected onEndDelta()Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1603
    new-instance v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;-><init>()V

    return-object v0
.end method

.method protected abstract onEndThinPack()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onEndWholeObject(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onInflatedObjectData(Lorg/eclipse/jgit/transport/PackedObjectInfo;I[B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onObjectData(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onObjectHeader(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onPackFooter([B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onPackHeader(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract onStoreStream([BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final parse(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 496
    invoke-virtual {p0, p1, p1}, Lorg/eclipse/jgit/transport/PackParser;->parse(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;

    move-result-object p1

    return-object p1
.end method

.method public parse(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_4

    .line 517
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    :cond_4
    if-nez p2, :cond_8

    .line 519
    sget-object p2, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    :cond_8
    if-ne p1, p2, :cond_e

    const/4 v0, 0x2

    .line 522
    invoke-interface {p1, v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->start(I)V

    :cond_e
    const/4 v0, 0x0

    .line 524
    :try_start_f
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->readPackHeader()V

    .line 526
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/PackParser;->expectedObjectCount:J

    long-to-int v1, v1

    new-array v1, v1, [Lorg/eclipse/jgit/transport/PackedObjectInfo;

    iput-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->entries:[Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 527
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->baseById:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 528
    new-instance v1, Lorg/eclipse/jgit/util/LongMap;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/LongMap;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->baseByPos:Lorg/eclipse/jgit/util/LongMap;

    .line 529
    new-instance v1, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->collisionCheckObjs:Lorg/eclipse/jgit/util/BlockList;

    .line 531
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->receivingObjects:Ljava/lang/String;

    .line 532
    iget-wide v2, p0, Lorg/eclipse/jgit/transport/PackParser;->expectedObjectCount:J

    long-to-int v2, v2

    .line 531
    invoke-interface {p1, v1, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V
    :try_end_3a
    .catchall {:try_start_f .. :try_end_3a} :catchall_9d

    const/4 v1, 0x0

    :goto_3b
    int-to-long v2, v1

    .line 534
    :try_start_3c
    iget-wide v4, p0, Lorg/eclipse/jgit/transport/PackParser;->expectedObjectCount:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_7c

    .line 540
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->readPackFooter()V

    .line 541
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->endInput()V
    :try_end_48
    .catchall {:try_start_3c .. :try_end_48} :catchall_98

    .line 543
    :try_start_48
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 546
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->collisionCheckObjs:Lorg/eclipse/jgit/util/BlockList;

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/BlockList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_56

    .line 547
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->checkObjectCollision()V

    .line 550
    :cond_56
    iget p1, p0, Lorg/eclipse/jgit/transport/PackParser;->deltaCount:I

    if-lez p1, :cond_5d

    .line 551
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/PackParser;->processDeltas(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 554
    :cond_5d
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->packDigest:Ljava/security/MessageDigest;

    .line 555
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->baseById:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 556
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->baseByPos:Lorg/eclipse/jgit/util/LongMap;
    :try_end_63
    .catchall {:try_start_48 .. :try_end_63} :catchall_9d

    .line 559
    :try_start_63
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    if-eqz p1, :cond_6a

    .line 560
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_6a
    .catchall {:try_start_63 .. :try_end_6a} :catchall_78

    .line 562
    :cond_6a
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 566
    :try_start_6c
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->release()V
    :try_end_71
    .catchall {:try_start_6c .. :try_end_71} :catchall_74

    .line 568
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    return-object v0

    :catchall_74
    move-exception p1

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    .line 569
    throw p1

    :catchall_78
    move-exception p1

    .line 562
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 563
    throw p1

    .line 535
    :cond_7c
    :try_start_7c
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PackParser;->indexOneObject()V

    const/4 v2, 0x1

    .line 536
    invoke-interface {p1, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 537
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v2

    if-nez v2, :cond_8c

    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    .line 538
    :cond_8c
    new-instance p2, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->downloadCancelled:Ljava/lang/String;

    invoke-direct {p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_98
    .catchall {:try_start_7c .. :try_end_98} :catchall_98

    :catchall_98
    move-exception p2

    .line 543
    :try_start_99
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 544
    throw p2
    :try_end_9d
    .catchall {:try_start_99 .. :try_end_9d} :catchall_9d

    :catchall_9d
    move-exception p1

    .line 559
    :try_start_9e
    iget-object p2, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    if-eqz p2, :cond_a5

    .line 560
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_a5
    .catchall {:try_start_9e .. :try_end_a5} :catchall_b3

    .line 562
    :cond_a5
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 566
    :try_start_a7
    iget-object p2, p0, Lorg/eclipse/jgit/transport/PackParser;->inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->release()V
    :try_end_ac
    .catchall {:try_start_a7 .. :try_end_ac} :catchall_af

    .line 568
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    .line 570
    throw p1

    :catchall_af
    move-exception p1

    .line 568
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->inflater:Lorg/eclipse/jgit/transport/PackParser$InflaterStream;

    .line 569
    throw p1

    :catchall_b3
    move-exception p1

    .line 562
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->readCurs:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 563
    throw p1
.end method

.method protected abstract readDatabase([BII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected readObjectHeader(Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 743
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PackParser;->readFrom(Lorg/eclipse/jgit/transport/PackParser$Source;)I

    move-result v0

    .line 744
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    int-to-byte v2, v0

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    shr-int/lit8 v1, v0, 0x4

    const/4 v2, 0x7

    and-int/2addr v1, v2

    .line 746
    iput v1, p1, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->type:I

    and-int/lit8 v1, v0, 0xf

    int-to-long v4, v1

    const/4 v1, 0x1

    const/4 v6, 0x4

    move v7, v1

    move v8, v6

    :goto_19
    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_95

    .line 755
    iput-wide v4, p1, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->size:J

    .line 757
    iget v0, p1, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->type:I

    if-eq v0, v1, :cond_8d

    const/4 v4, 0x2

    if-eq v0, v4, :cond_8d

    const/4 v4, 0x3

    if-eq v0, v4, :cond_8d

    if-eq v0, v6, :cond_8d

    const/4 v4, 0x6

    if-eq v0, v4, :cond_65

    if-ne v0, v2, :cond_4b

    .line 776
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    sget-object v1, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    const/16 v2, 0x14

    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->fill(Lorg/eclipse/jgit/transport/PackParser$Source;I)I

    move-result v1

    iget-object v4, p0, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    invoke-static {v0, v1, v4, v7, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v7, v2

    .line 778
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/transport/PackParser;->use(I)V

    .line 779
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    invoke-virtual {p0, v0, v1, v3, v7}, Lorg/eclipse/jgit/transport/PackParser;->onObjectHeader(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V

    goto :goto_94

    .line 783
    :cond_4b
    new-instance v0, Ljava/io/IOException;

    .line 784
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 785
    iget p1, p1, Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;->type:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v3

    .line 783
    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 766
    :cond_65
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PackParser;->readFrom(Lorg/eclipse/jgit/transport/PackParser$Source;)I

    move-result v0

    .line 767
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    add-int/lit8 v2, v7, 0x1

    int-to-byte v4, v0

    aput-byte v4, v1, v7

    :goto_72
    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_7e

    .line 772
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    invoke-virtual {p0, v0, v1, v3, v2}, Lorg/eclipse/jgit/transport/PackParser;->onObjectHeader(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V

    goto :goto_94

    .line 769
    :cond_7e
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PackParser;->readFrom(Lorg/eclipse/jgit/transport/PackParser$Source;)I

    move-result v0

    .line 770
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    add-int/lit8 v4, v2, 0x1

    int-to-byte v5, v0

    aput-byte v5, v1, v2

    move v2, v4

    goto :goto_72

    .line 762
    :cond_8d
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    invoke-virtual {p0, v0, v1, v3, v7}, Lorg/eclipse/jgit/transport/PackParser;->onObjectHeader(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V

    :goto_94
    return-object p1

    .line 750
    :cond_95
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PackParser;->readFrom(Lorg/eclipse/jgit/transport/PackParser$Source;)I

    move-result v0

    .line 751
    iget-object v9, p0, Lorg/eclipse/jgit/transport/PackParser;->hdrBuf:[B

    add-int/lit8 v10, v7, 0x1

    int-to-byte v11, v0

    aput-byte v11, v9, v7

    and-int/lit8 v7, v0, 0x7f

    int-to-long v11, v7

    shl-long/2addr v11, v8

    add-long/2addr v4, v11

    add-int/2addr v8, v2

    move v7, v10

    goto/16 :goto_19
.end method

.method protected abstract seekDatabase(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract seekDatabase(Lorg/eclipse/jgit/transport/PackedObjectInfo;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public setAllowThin(Z)V
    .registers 2

    .line 203
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/PackParser;->allowThin:Z

    return-void
.end method

.method public setCheckEofAfterPackFooter(Z)V
    .registers 2

    .line 293
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/PackParser;->checkEofAfterPackFooter:Z

    return-void
.end method

.method protected setCheckObjectCollisions(Z)V
    .registers 2

    .line 238
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/PackParser;->checkObjectCollisions:Z

    return-void
.end method

.method public setExpectDataAfterPackFooter(Z)V
    .registers 2

    .line 314
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/PackParser;->expectDataAfterPackFooter:Z

    return-void
.end method

.method protected setExpectedObjectCount(J)V
    .registers 3

    .line 1313
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/PackParser;->expectedObjectCount:J

    return-void
.end method

.method public setLockMessage(Ljava/lang/String;)V
    .registers 2

    .line 390
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->lockMessage:Ljava/lang/String;

    return-void
.end method

.method public setMaxObjectSizeLimit(J)V
    .registers 3

    .line 403
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/PackParser;->maxObjectSizeLimit:J

    return-void
.end method

.method public setNeedBaseObjectIds(Z)V
    .registers 2

    .line 274
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/PackParser;->needBaseObjectIds:Z

    return-void
.end method

.method public setNeedNewObjectIds(Z)V
    .registers 2

    if-eqz p1, :cond_a

    .line 253
    new-instance p1, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->newObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    goto :goto_d

    :cond_a
    const/4 p1, 0x0

    .line 255
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->newObjectIds:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    :goto_d
    return-void
.end method

.method public setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V
    .registers 2

    .line 350
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser;->objCheck:Lorg/eclipse/jgit/lib/ObjectChecker;

    return-void
.end method

.method public setObjectChecking(Z)V
    .registers 2

    if-eqz p1, :cond_8

    .line 370
    new-instance p1, Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ObjectChecker;-><init>()V

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/PackParser;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    return-void
.end method

.method use(I)V
    .registers 3

    .line 1212
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bOffset:I

    .line 1213
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    return-void
.end method

.method protected verifySafeObject(Lorg/eclipse/jgit/lib/AnyObjectId;I[B)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 1106
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser;->objCheck:Lorg/eclipse/jgit/lib/ObjectChecker;

    if-eqz v0, :cond_38

    .line 1108
    :try_start_4
    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->check(Lorg/eclipse/jgit/lib/AnyObjectId;I[B)V
    :try_end_7
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_38

    :catch_8
    move-exception p3

    .line 1110
    invoke-virtual {p3}, Lorg/eclipse/jgit/errors/CorruptObjectException;->getErrorType()Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 1111
    throw p3

    .line 1113
    :cond_10
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 1114
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidObject:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 1115
    invoke-static {p2}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v2, v3

    const/4 p2, 0x1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, p2

    const/4 p1, 0x2

    .line 1116
    invoke-virtual {p3}, Lorg/eclipse/jgit/errors/CorruptObjectException;->getMessage()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v2, p1

    .line 1114
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1113
    invoke-direct {v0, p1, p3}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_38
    :goto_38
    return-void
.end method

###### Class org.eclipse.jgit.transport.PackParser.DeltaChain (org.eclipse.jgit.transport.PackParser$DeltaChain)
.class Lorg/eclipse/jgit/transport/PackParser$DeltaChain;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "PackParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PackParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DeltaChain"
.end annotation


# instance fields
.field head:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 1641
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;)V
    .registers 3

    .line 1652
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;->head:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    iput-object v0, p1, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    .line 1653
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;->head:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    return-void
.end method

.method remove()Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;
    .registers 3

    .line 1645
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;->head:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    if-eqz v0, :cond_7

    const/4 v1, 0x0

    .line 1647
    iput-object v1, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaChain;->head:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    :cond_7
    return-object v0
.end method

###### Class org.eclipse.jgit.transport.PackParser.DeltaVisit (org.eclipse.jgit.transport.PackParser$DeltaVisit)
.class Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;
.super Ljava/lang/Object;
.source "PackParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PackParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DeltaVisit"
.end annotation


# instance fields
.field data:[B

.field final delta:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

.field id:Lorg/eclipse/jgit/lib/ObjectId;

.field nextChild:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

.field parent:Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 1697
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1698
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->delta:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;)V
    .registers 3

    .line 1701
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1702
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->parent:Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    .line 1703
    iget-object v0, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->nextChild:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->delta:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    .line 1704
    iget-object v0, v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    iput-object v0, p1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->nextChild:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    return-void
.end method


# virtual methods
.method next()Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;
    .registers 4

    .line 1709
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->parent:Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    iget-object v2, v0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->nextChild:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    if-nez v2, :cond_f

    .line 1710
    iput-object v1, v0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->data:[B

    .line 1711
    iget-object v0, v0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->parent:Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->parent:Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    .line 1714
    :cond_f
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->nextChild:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    if-eqz v0, :cond_19

    .line 1715
    new-instance v0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;-><init>(Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;)V

    return-object v0

    .line 1719
    :cond_19
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;->parent:Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    if-eqz v0, :cond_22

    .line 1720
    new-instance v1, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;-><init>(Lorg/eclipse/jgit/transport/PackParser$DeltaVisit;)V

    :cond_22
    return-object v1
.end method

###### Class org.eclipse.jgit.transport.PackParser.InflaterStream (org.eclipse.jgit.transport.PackParser$InflaterStream)
.class Lorg/eclipse/jgit/transport/PackParser$InflaterStream;
.super Ljava/io/InputStream;
.source "PackParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PackParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InflaterStream"
.end annotation


# instance fields
.field private actualSize:J

.field private expectedSize:J

.field private final inf:Ljava/util/zip/Inflater;

.field private p:I

.field private final skipBuffer:[B

.field private src:Lorg/eclipse/jgit/transport/PackParser$Source;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/PackParser;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/PackParser;)V
    .registers 2

    .line 1744
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 1745
    invoke-static {}, Lorg/eclipse/jgit/lib/InflaterCache;->get()Ljava/util/zip/Inflater;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    const/16 p1, 0x200

    new-array p1, p1, [B

    .line 1746
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->skipBuffer:[B

    return-void
.end method


# virtual methods
.method public close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1817
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->skipBuffer:[B

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->read([B)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_34

    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->actualSize:J

    iget-wide v2, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->expectedSize:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_34

    .line 1823
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget v0, v0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result v1

    sub-int/2addr v0, v1

    if-lez v0, :cond_2e

    .line 1825
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->src:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-object v3, v1, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget v4, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->p:I

    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/eclipse/jgit/transport/PackParser;->onObjectData(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V

    .line 1826
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/PackParser;->use(I)V

    .line 1829
    :cond_2e
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    return-void

    .line 1818
    :cond_34
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 1819
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->packfileCorruptionDetected:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 1820
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->wrongDecompressedLength:Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 1818
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method open(Lorg/eclipse/jgit/transport/PackParser$Source;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1755
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->src:Lorg/eclipse/jgit/transport/PackParser$Source;

    .line 1756
    iput-wide p2, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->expectedSize:J

    const-wide/16 p2, 0x0

    .line 1757
    iput-wide p2, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->actualSize:J

    .line 1759
    iget-object p2, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    const/4 p3, 0x1

    invoke-virtual {p2, p1, p3}, Lorg/eclipse/jgit/transport/PackParser;->fill(Lorg/eclipse/jgit/transport/PackParser$Source;I)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->p:I

    .line 1760
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget-object p2, p2, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget p3, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->p:I

    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget v0, v0, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    invoke-virtual {p1, p2, p3, v0}, Ljava/util/zip/Inflater;->setInput([BII)V

    return-void
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1778
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->skipBuffer:[B

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->read([BII)I

    move-result v0

    if-ne v0, v2, :cond_11

    .line 1779
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->skipBuffer:[B

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_12

    :cond_11
    const/4 v0, -0x1

    :goto_12
    return v0
.end method

.method public read([BII)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x1

    if-lt v1, p3, :cond_6

    goto :goto_19

    .line 1787
    :cond_6
    :try_start_6
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    add-int v4, p2, v1

    sub-int v5, p3, v1

    invoke-virtual {v3, p1, v4, v5}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v3

    add-int/2addr v1, v3

    .line 1789
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->finished()Z

    move-result v4

    if-eqz v4, :cond_26

    .line 1803
    :goto_19
    iget-wide p1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->actualSize:J

    int-to-long v3, v1

    add-long/2addr p1, v3

    iput-wide p1, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->actualSize:J

    if-lez v1, :cond_22

    goto :goto_23

    :cond_22
    const/4 v1, -0x1

    :goto_23
    return v1

    :catch_24
    move-exception p1

    goto :goto_7b

    .line 1791
    :cond_26
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v4

    if-eqz v4, :cond_5e

    .line 1792
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->src:Lorg/eclipse/jgit/transport/PackParser$Source;

    iget-object v5, v3, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget v6, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->p:I

    iget-object v7, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget v7, v7, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    invoke-virtual {v3, v4, v5, v6, v7}, Lorg/eclipse/jgit/transport/PackParser;->onObjectData(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V

    .line 1793
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget v4, v3, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/PackParser;->use(I)V

    .line 1795
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->src:Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-virtual {v3, v4, v2}, Lorg/eclipse/jgit/transport/PackParser;->fill(Lorg/eclipse/jgit/transport/PackParser$Source;I)I

    move-result v3

    iput v3, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->p:I

    .line 1796
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget-object v4, v4, Lorg/eclipse/jgit/transport/PackParser;->buf:[B

    iget v5, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->p:I

    iget-object v6, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->this$0:Lorg/eclipse/jgit/transport/PackParser;

    iget v6, v6, Lorg/eclipse/jgit/transport/PackParser;->bAvail:I

    invoke-virtual {v3, v4, v5, v6}, Ljava/util/zip/Inflater;->setInput([BII)V

    goto :goto_2

    :cond_5e
    if-eqz v3, :cond_61

    goto :goto_2

    .line 1798
    :cond_61
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 1799
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->packfileCorruptionDetected:Ljava/lang/String;

    new-array p3, v2, [Ljava/lang/Object;

    .line 1800
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unknownZlibError:Ljava/lang/String;

    aput-object v1, p3, v0

    .line 1798
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_7b
    .catch Ljava/util/zip/DataFormatException; {:try_start_6 .. :try_end_7b} :catch_24

    .line 1806
    :goto_7b
    new-instance p2, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 1807
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->packfileCorruptionDetected:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/util/zip/DataFormatException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    .line 1806
    invoke-static {p3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method release()V
    .registers 2

    .line 1750
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    .line 1751
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->inf:Ljava/util/zip/Inflater;

    invoke-static {v0}, Lorg/eclipse/jgit/lib/InflaterCache;->release(Ljava/util/zip/Inflater;)V

    return-void
.end method

.method public skip(J)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    :goto_2
    cmp-long v2, v0, p1

    if-ltz v2, :cond_7

    goto :goto_1b

    .line 1767
    :cond_7
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->skipBuffer:[B

    array-length v2, v2

    int-to-long v2, v2

    sub-long v4, p1, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 1768
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->skipBuffer:[B

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4, v2}, Lorg/eclipse/jgit/transport/PackParser$InflaterStream;->read([BII)I

    move-result v2

    if-gtz v2, :cond_1c

    :goto_1b
    return-wide v0

    :cond_1c
    int-to-long v2, v2

    add-long/2addr v0, v2

    goto :goto_2
.end method

###### Class org.eclipse.jgit.transport.PackParser.ObjectTypeAndSize (org.eclipse.jgit.transport.PackParser$ObjectTypeAndSize)
.class public Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
.super Ljava/lang/Object;
.source "PackParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PackParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ObjectTypeAndSize"
.end annotation


# instance fields
.field public size:J

.field public type:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1607
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.PackParser.Source (org.eclipse.jgit.transport.PackParser$Source)
.class public final enum Lorg/eclipse/jgit/transport/PackParser$Source;
.super Ljava/lang/Enum;
.source "PackParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PackParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Source"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/PackParser$Source;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/PackParser$Source;

.field public static final enum INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 74
    new-instance v0, Lorg/eclipse/jgit/transport/PackParser$Source;

    const-string v1, "INPUT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/PackParser$Source;-><init>(Ljava/lang/String;I)V

    .line 75
    sput-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->INPUT:Lorg/eclipse/jgit/transport/PackParser$Source;

    .line 77
    new-instance v1, Lorg/eclipse/jgit/transport/PackParser$Source;

    const-string v3, "DATABASE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/PackParser$Source;-><init>(Ljava/lang/String;I)V

    .line 78
    sput-object v1, Lorg/eclipse/jgit/transport/PackParser$Source;->DATABASE:Lorg/eclipse/jgit/transport/PackParser$Source;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/transport/PackParser$Source;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 73
    sput-object v3, Lorg/eclipse/jgit/transport/PackParser$Source;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/PackParser$Source;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 73
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/PackParser$Source;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/PackParser$Source;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/PackParser$Source;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/PackParser$Source;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/PackParser$Source;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/PackParser$Source;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/PackParser$Source;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.transport.PackParser.UnresolvedDelta (org.eclipse.jgit.transport.PackParser$UnresolvedDelta)
.class public Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;
.super Ljava/lang/Object;
.source "PackParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PackParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnresolvedDelta"
.end annotation


# instance fields
.field crc:I

.field next:Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

.field position:J

.field sizeBeforeInflating:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1658
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCRC()I
    .registers 2

    .line 1674
    iget v0, p0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->crc:I

    return v0
.end method

.method public getOffset()J
    .registers 3

    .line 1669
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->position:J

    return-wide v0
.end method

.method public setCRC(I)V
    .registers 2

    .line 1682
    iput p1, p0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->crc:I

    return-void
.end method
