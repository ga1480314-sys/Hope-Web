###### Class org.eclipse.jgit.util.io.UnionInputStream (org.eclipse.jgit.util.io.UnionInputStream)
.class public Lorg/eclipse/jgit/util/io/UnionInputStream;
.super Ljava/io/InputStream;
.source "UnionInputStream.java"


# static fields
.field private static final EOF:Ljava/io/InputStream;


# instance fields
.field private final streams:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 30
    new-instance v0, Lorg/eclipse/jgit/util/io/UnionInputStream$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/io/UnionInputStream$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/io/UnionInputStream;->EOF:Ljava/io/InputStream;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 37
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/io/UnionInputStream;->streams:Ljava/util/LinkedList;

    return-void
.end method

.method public varargs constructor <init>([Ljava/io/InputStream;)V
    .registers 5

    .line 55
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 37
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/io/UnionInputStream;->streams:Ljava/util/LinkedList;

    .line 56
    array-length v0, p1

    const/4 v1, 0x0

    :goto_c
    if-lt v1, v0, :cond_f

    return-void

    :cond_f
    aget-object v2, p1, v1

    .line 57
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/util/io/UnionInputStream;->add(Ljava/io/InputStream;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c
.end method

.method private head()Ljava/io/InputStream;
    .registers 2

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/UnionInputStream;->streams:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lorg/eclipse/jgit/util/io/UnionInputStream;->EOF:Ljava/io/InputStream;

    goto :goto_13

    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/UnionInputStream;->streams:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;

    :goto_13
    return-object v0
.end method

.method private pop()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/UnionInputStream;->streams:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/UnionInputStream;->streams:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_13
    return-void
.end method


# virtual methods
.method public add(Ljava/io/InputStream;)V
    .registers 3

    .line 78
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/UnionInputStream;->streams:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public available()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/UnionInputStream;->head()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method public close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/UnionInputStream;->streams:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_11

    if-nez v1, :cond_10

    return-void

    .line 181
    :cond_10
    throw v1

    .line 173
    :cond_11
    :try_start_11
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_1a} :catch_1b

    goto :goto_1c

    :catch_1b
    move-exception v1

    .line 177
    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_7
.end method

.method public isEmpty()Z
    .registers 2

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/UnionInputStream;->streams:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public read()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    :goto_0
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/UnionInputStream;->head()Ljava/io/InputStream;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v1

    if-ltz v1, :cond_b

    return v1

    .line 102
    :cond_b
    sget-object v1, Lorg/eclipse/jgit/util/io/UnionInputStream;->EOF:Ljava/io/InputStream;

    if-ne v0, v1, :cond_11

    const/4 v0, -0x1

    return v0

    .line 105
    :cond_11
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/UnionInputStream;->pop()V

    goto :goto_0
.end method

.method public read([BII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    .line 115
    :cond_4
    :goto_4
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/UnionInputStream;->head()Ljava/io/InputStream;

    move-result-object v0

    .line 116
    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-lez v1, :cond_f

    return v1

    .line 119
    :cond_f
    sget-object v1, Lorg/eclipse/jgit/util/io/UnionInputStream;->EOF:Ljava/io/InputStream;

    if-ne v0, v1, :cond_15

    const/4 p1, -0x1

    return p1

    .line 122
    :cond_15
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/UnionInputStream;->pop()V

    goto :goto_4
.end method

.method public skip(J)J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    move-wide v2, v0

    :cond_3
    :goto_3
    cmp-long v4, v0, p1

    if-ltz v4, :cond_8

    goto :goto_29

    .line 138
    :cond_8
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/UnionInputStream;->head()Ljava/io/InputStream;

    move-result-object v4

    .line 139
    invoke-virtual {v4, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v5

    cmp-long v7, v0, v5

    if-gez v7, :cond_17

    add-long/2addr v2, v5

    sub-long/2addr p1, v5

    goto :goto_3

    .line 144
    :cond_17
    sget-object v5, Lorg/eclipse/jgit/util/io/UnionInputStream;->EOF:Ljava/io/InputStream;

    if-ne v4, v5, :cond_1c

    return-wide v2

    .line 152
    :cond_1c
    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v4

    if-gez v4, :cond_2a

    .line 154
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/UnionInputStream;->pop()V

    cmp-long v4, v0, v2

    if-gez v4, :cond_3

    :goto_29
    return-wide v2

    :cond_2a
    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sub-long/2addr p1, v4

    goto :goto_3
.end method

###### Class org.eclipse.jgit.util.io.UnionInputStream.AnonymousClass1 (org.eclipse.jgit.util.io.UnionInputStream$1)
.class Lorg/eclipse/jgit/util/io/UnionInputStream$1;
.super Ljava/io/InputStream;
.source "UnionInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/io/UnionInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, -0x1

    return v0
.end method
