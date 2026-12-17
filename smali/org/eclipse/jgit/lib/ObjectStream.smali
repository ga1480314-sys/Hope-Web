###### Class org.eclipse.jgit.lib.ObjectStream (org.eclipse.jgit.lib.ObjectStream)
.class public abstract Lorg/eclipse/jgit/lib/ObjectStream;
.super Ljava/io/InputStream;
.source "ObjectStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/ObjectStream$Filter;,
        Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getSize()J
.end method

.method public abstract getType()I
.end method

###### Class org.eclipse.jgit.lib.ObjectStream.Filter (org.eclipse.jgit.lib.ObjectStream$Filter)
.class public Lorg/eclipse/jgit/lib/ObjectStream$Filter;
.super Lorg/eclipse/jgit/lib/ObjectStream;
.source "ObjectStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Filter"
.end annotation


# instance fields
.field private final in:Ljava/io/InputStream;

.field private final size:J

.field private final type:I


# direct methods
.method public constructor <init>(IJLjava/io/InputStream;)V
    .registers 5

    .line 153
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectStream;-><init>()V

    .line 154
    iput p1, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->type:I

    .line 155
    iput-wide p2, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->size:J

    .line 156
    iput-object p4, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->in:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public available()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public getSize()J
    .registers 3

    .line 166
    iget-wide v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->size:J

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 161
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->type:I

    return v0
.end method

.method public mark(I)V
    .registers 3

    .line 196
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V

    return-void
.end method

.method public markSupported()Z
    .registers 2

    .line 191
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    return v0
.end method

.method public read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public reset()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    return-void
.end method

.method public skip(J)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method

###### Class org.eclipse.jgit.lib.ObjectStream.SmallStream (org.eclipse.jgit.lib.ObjectStream$SmallStream)
.class public Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;
.super Lorg/eclipse/jgit/lib/ObjectStream;
.source "ObjectStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SmallStream"
.end annotation


# instance fields
.field private final data:[B

.field private mark:I

.field private ptr:I

.field private final type:I


# direct methods
.method public constructor <init>(I[B)V
    .registers 3

    .line 68
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectStream;-><init>()V

    .line 69
    iput p1, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->type:I

    .line 70
    iput-object p2, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->data:[B

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectLoader;)V
    .registers 3

    .line 57
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getType()I

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;-><init>(I[B)V

    return-void
.end method


# virtual methods
.method public available()I
    .registers 3

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->data:[B

    array-length v0, v0

    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getSize()J
    .registers 3

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->data:[B

    array-length v0, v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 75
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->type:I

    return v0
.end method

.method public mark(I)V
    .registers 2

    .line 119
    iget p1, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    iput p1, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->mark:I

    return-void
.end method

.method public markSupported()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public read()I
    .registers 4

    .line 97
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->data:[B

    array-length v2, v1

    if-ne v0, v2, :cond_9

    const/4 v0, -0x1

    return v0

    :cond_9
    add-int/lit8 v2, v0, 0x1

    .line 99
    iput v2, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .registers 6

    .line 104
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->data:[B

    array-length v1, v1

    if-ne v0, v1, :cond_9

    const/4 p1, -0x1

    return p1

    .line 106
    :cond_9
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->available()I

    move-result v0

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 107
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->data:[B

    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 108
    iget p1, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    return p3
.end method

.method public reset()V
    .registers 2

    .line 124
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->mark:I

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    return-void
.end method

.method public skip(J)J
    .registers 7

    .line 90
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->available()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    .line 91
    iget p2, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    add-int/2addr p2, p1

    iput p2, p0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;->ptr:I

    int-to-long p1, p1

    return-wide p1
.end method
