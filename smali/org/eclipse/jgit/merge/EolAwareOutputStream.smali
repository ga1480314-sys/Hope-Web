###### Class org.eclipse.jgit.merge.EolAwareOutputStream (org.eclipse.jgit.merge.EolAwareOutputStream)
.class Lorg/eclipse/jgit/merge/EolAwareOutputStream;
.super Ljava/io/OutputStream;
.source "EolAwareOutputStream.java"


# instance fields
.field private bol:Z

.field private final out:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .registers 3

    .line 62
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->bol:Z

    .line 63
    iput-object p1, p0, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->out:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method beginln()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->bol:Z

    if-nez v0, :cond_9

    const/16 v0, 0xa

    .line 74
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->write(I)V

    :cond_9
    return-void
.end method

.method isBeginln()Z
    .registers 2

    .line 79
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->bol:Z

    return v0
.end method

.method public write(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    const/16 v0, 0xa

    if-ne p1, v0, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    .line 86
    :goto_c
    iput-boolean p1, p0, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->bol:Z

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-lez p3, :cond_14

    .line 93
    iget-object v0, p0, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    const/4 v0, 0x1

    sub-int/2addr p3, v0

    add-int/2addr p2, p3

    .line 94
    aget-byte p1, p1, p2

    const/16 p2, 0xa

    if-ne p1, p2, :cond_11

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    iput-boolean v0, p0, Lorg/eclipse/jgit/merge/EolAwareOutputStream;->bol:Z

    :cond_14
    return-void
.end method
