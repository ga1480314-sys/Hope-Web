###### Class org.eclipse.jgit.transport.ReceivedPackStatistics (org.eclipse.jgit.transport.ReceivedPackStatistics)
.class public Lorg/eclipse/jgit/transport/ReceivedPackStatistics;
.super Ljava/lang/Object;
.source "ReceivedPackStatistics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
    }
.end annotation


# instance fields
.field private numBytesDuplicated:J

.field private numBytesRead:J

.field private numDeltaBlob:J

.field private numDeltaCommit:J

.field private numDeltaTag:J

.field private numDeltaTree:J

.field private numObjectsDuplicated:J

.field private numOfsDelta:J

.field private numRefDelta:J

.field private numWholeBlob:J

.field private numWholeCommit:J

.field private numWholeTag:J

.field private numWholeTree:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 21
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numBytesRead:J

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 22
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numBytesDuplicated:J

    return-void
.end method

.method static synthetic access$10(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 34
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numDeltaBlob:J

    return-void
.end method

.method static synthetic access$11(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 35
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numDeltaTag:J

    return-void
.end method

.method static synthetic access$12(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 30
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numObjectsDuplicated:J

    return-void
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 24
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numWholeCommit:J

    return-void
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 25
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numWholeTree:J

    return-void
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 26
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numWholeBlob:J

    return-void
.end method

.method static synthetic access$5(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 27
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numWholeTag:J

    return-void
.end method

.method static synthetic access$6(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 28
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numOfsDelta:J

    return-void
.end method

.method static synthetic access$7(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 29
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numRefDelta:J

    return-void
.end method

.method static synthetic access$8(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 32
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numDeltaCommit:J

    return-void
.end method

.method static synthetic access$9(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V
    .registers 3

    .line 33
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numDeltaTree:J

    return-void
.end method


# virtual methods
.method public getNumBytesDuplicated()J
    .registers 3

    .line 54
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numBytesDuplicated:J

    return-wide v0
.end method

.method public getNumBytesRead()J
    .registers 3

    .line 43
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numBytesRead:J

    return-wide v0
.end method

.method public getNumDeltaBlob()J
    .registers 3

    .line 146
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numDeltaBlob:J

    return-wide v0
.end method

.method public getNumDeltaCommit()J
    .registers 3

    .line 128
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numDeltaCommit:J

    return-wide v0
.end method

.method public getNumDeltaTag()J
    .registers 3

    .line 155
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numDeltaTag:J

    return-wide v0
.end method

.method public getNumDeltaTree()J
    .registers 3

    .line 137
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numDeltaTree:J

    return-wide v0
.end method

.method public getNumObjectsDuplicated()J
    .registers 3

    .line 119
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numObjectsDuplicated:J

    return-wide v0
.end method

.method public getNumOfsDelta()J
    .registers 3

    .line 99
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numOfsDelta:J

    return-wide v0
.end method

.method public getNumRefDelta()J
    .registers 3

    .line 108
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numRefDelta:J

    return-wide v0
.end method

.method public getNumWholeBlob()J
    .registers 3

    .line 81
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numWholeBlob:J

    return-wide v0
.end method

.method public getNumWholeCommit()J
    .registers 3

    .line 63
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numWholeCommit:J

    return-wide v0
.end method

.method public getNumWholeTag()J
    .registers 3

    .line 90
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numWholeTag:J

    return-wide v0
.end method

.method public getNumWholeTree()J
    .registers 3

    .line 72
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->numWholeTree:J

    return-wide v0
.end method

###### Class org.eclipse.jgit.transport.ReceivedPackStatistics.Builder (org.eclipse.jgit.transport.ReceivedPackStatistics$Builder)
.class public Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
.super Ljava/lang/Object;
.source "ReceivedPackStatistics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceivedPackStatistics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private numBytesDuplicated:J

.field private numBytesRead:J

.field private numDeltaBlob:J

.field private numDeltaCommit:J

.field private numDeltaTag:J

.field private numDeltaTree:J

.field private numObjectsDuplicated:J

.field private numOfsDelta:J

.field private numRefDelta:J

.field private numWholeBlob:J

.field private numWholeCommit:J

.field private numWholeTag:J

.field private numWholeTree:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addDeltaObject(I)Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
    .registers 7

    const/4 v0, 0x1

    const-wide/16 v1, 0x1

    if-eq p1, v0, :cond_3b

    const/4 v0, 0x2

    if-eq p1, v0, :cond_35

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2f

    const/4 v0, 0x4

    if-ne p1, v0, :cond_14

    .line 264
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaTag:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaTag:J

    goto :goto_40

    .line 267
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 268
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "delta should be a delta to a whole object. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " cannot be a whole object"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 268
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 267
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 261
    :cond_2f
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaBlob:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaBlob:J

    goto :goto_40

    .line 258
    :cond_35
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaTree:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaTree:J

    goto :goto_40

    .line 255
    :cond_3b
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaCommit:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaCommit:J

    :goto_40
    return-object p0
.end method

.method public addOffsetDelta()Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
    .registers 5

    .line 225
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numOfsDelta:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numOfsDelta:J

    return-object p0
.end method

.method public addRefDelta()Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
    .registers 5

    .line 231
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numRefDelta:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numRefDelta:J

    return-object p0
.end method

.method public addWholeObject(I)Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
    .registers 7

    const/4 v0, 0x1

    const-wide/16 v1, 0x1

    if-eq p1, v0, :cond_39

    const/4 v0, 0x2

    if-eq p1, v0, :cond_33

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2d

    const/4 v0, 0x4

    if-ne p1, v0, :cond_14

    .line 214
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeTag:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeTag:J

    goto :goto_3e

    .line 217
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 218
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " cannot be a whole object"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 217
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 211
    :cond_2d
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeBlob:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeBlob:J

    goto :goto_3e

    .line 208
    :cond_33
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeTree:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeTree:J

    goto :goto_3e

    .line 205
    :cond_39
    iget-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeCommit:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeCommit:J

    :goto_3e
    return-object p0
.end method

.method build()Lorg/eclipse/jgit/transport/ReceivedPackStatistics;
    .registers 4

    .line 275
    new-instance v0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;-><init>()V

    .line 276
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numBytesRead:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$0(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 277
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numBytesDuplicated:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$1(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 278
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeCommit:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$2(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 279
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeTree:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$3(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 280
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeBlob:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$4(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 281
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numWholeTag:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$5(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 282
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numOfsDelta:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$6(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 283
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numRefDelta:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$7(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 284
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaCommit:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$8(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 285
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaTree:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$9(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 286
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaBlob:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$10(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 287
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numDeltaTag:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$11(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    .line 288
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numObjectsDuplicated:J

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceivedPackStatistics;->access$12(Lorg/eclipse/jgit/transport/ReceivedPackStatistics;J)V

    return-object v0
.end method

.method incrementNumBytesDuplicated(J)Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
    .registers 5

    .line 192
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numBytesDuplicated:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numBytesDuplicated:J

    return-object p0
.end method

.method incrementObjectsDuplicated()Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
    .registers 5

    .line 242
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numObjectsDuplicated:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numObjectsDuplicated:J

    return-object p0
.end method

.method public setNumBytesRead(J)Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;
    .registers 3

    .line 181
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivedPackStatistics$Builder;->numBytesRead:J

    return-object p0
.end method
