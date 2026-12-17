###### Class org.apache.tools.ant.util.LeadPipeInputStream (org.apache.tools.ant.util.LeadPipeInputStream)
.class public Lorg/apache/tools/ant/util/LeadPipeInputStream;
.super Ljava/io/PipedInputStream;
.source "LeadPipeInputStream.java"


# static fields
.field private static final BYTE_MASK:I = 0xff


# instance fields
.field private managingPc:Lorg/apache/tools/ant/ProjectComponent;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/io/PipedInputStream;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 51
    invoke-direct {p0}, Ljava/io/PipedInputStream;-><init>()V

    .line 52
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/util/LeadPipeInputStream;->setBufferSize(I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/PipedOutputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    invoke-direct {p0, p1}, Ljava/io/PipedInputStream;-><init>(Ljava/io/PipedOutputStream;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/PipedOutputStream;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    invoke-direct {p0, p1}, Ljava/io/PipedInputStream;-><init>(Ljava/io/PipedOutputStream;)V

    .line 75
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/util/LeadPipeInputStream;->setBufferSize(I)V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;I)V
    .registers 4

    .line 151
    iget-object v0, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->managingPc:Lorg/apache/tools/ant/ProjectComponent;

    if-eqz v0, :cond_8

    .line 152
    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/ProjectComponent;->log(Ljava/lang/String;I)V

    goto :goto_16

    :cond_8
    const/4 v0, 0x1

    if-le p2, v0, :cond_11

    .line 155
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_16

    .line 157
    :cond_11
    sget-object p2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_16
    return-void
.end method

.method public declared-synchronized read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "error at LeadPipeInputStream.read():  "

    monitor-enter p0

    .line 88
    :try_start_3
    invoke-super {p0}, Ljava/io/PipedInputStream;->read()I

    move-result v0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_7} :catch_a
    .catchall {:try_start_3 .. :try_end_7} :catchall_8

    goto :goto_52

    :catchall_8
    move-exception v0

    goto :goto_54

    :catch_a
    move-exception v1

    .line 90
    :try_start_b
    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "write end dead"

    .line 91
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_33

    const-string v2, "pipe broken"

    .line 92
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_33

    .line 98
    :cond_21
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/util/LeadPipeInputStream;->log(Ljava/lang/String;I)V

    goto :goto_51

    .line 93
    :cond_33
    :goto_33
    iget v0, p0, Ljava/io/PipedInputStream;->in:I

    if-lez v0, :cond_51

    iget v0, p0, Ljava/io/PipedInputStream;->out:I

    iget-object v1, p0, Ljava/io/PipedInputStream;->buffer:[B

    array-length v1, v1

    if-ge v0, v1, :cond_51

    iget v0, p0, Ljava/io/PipedInputStream;->out:I

    iget v1, p0, Ljava/io/PipedInputStream;->in:I

    if-le v0, v1, :cond_51

    .line 95
    iget-object v0, p0, Ljava/io/PipedInputStream;->buffer:[B

    iget v1, p0, Ljava/io/PipedInputStream;->out:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ljava/io/PipedInputStream;->out:I

    aget-byte v0, v0, v1
    :try_end_4e
    .catchall {:try_start_b .. :try_end_4e} :catchall_8

    and-int/lit16 v0, v0, 0xff

    goto :goto_52

    :cond_51
    :goto_51
    const/4 v0, -0x1

    .line 102
    :goto_52
    monitor-exit p0

    return v0

    :goto_54
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setBufferSize(I)V
    .registers 7

    monitor-enter p0

    .line 110
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->buffer:[B

    array-length v0, v0

    if-le p1, v0, :cond_3f

    .line 111
    new-array p1, p1, [B

    .line 112
    iget v0, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->in:I

    if-ltz v0, :cond_3d

    .line 113
    iget v0, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->in:I

    iget v1, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->out:I

    if-le v0, v1, :cond_21

    .line 114
    iget-object v0, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->buffer:[B

    iget v1, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->out:I

    iget v2, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->out:I

    iget v3, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->in:I

    iget v4, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->out:I

    sub-int/2addr v3, v4

    invoke-static {v0, v1, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_3d

    .line 116
    :cond_21
    iget-object v0, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->buffer:[B

    array-length v0, v0

    iget v1, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->out:I

    sub-int/2addr v0, v1

    .line 117
    iget-object v1, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->buffer:[B

    iget v2, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->out:I

    const/4 v3, 0x0

    invoke-static {v1, v2, p1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 118
    iget-object v1, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->buffer:[B

    iget v2, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->in:I

    invoke-static {v1, v3, p1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    iget v1, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->in:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->in:I

    .line 120
    iput v3, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->out:I

    .line 123
    :cond_3d
    :goto_3d
    iput-object p1, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->buffer:[B
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_41

    .line 125
    :cond_3f
    monitor-exit p0

    return-void

    :catchall_41
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setManagingComponent(Lorg/apache/tools/ant/ProjectComponent;)V
    .registers 2

    .line 142
    iput-object p1, p0, Lorg/apache/tools/ant/util/LeadPipeInputStream;->managingPc:Lorg/apache/tools/ant/ProjectComponent;

    return-void
.end method

.method public setManagingTask(Lorg/apache/tools/ant/Task;)V
    .registers 2

    .line 133
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/util/LeadPipeInputStream;->setManagingComponent(Lorg/apache/tools/ant/ProjectComponent;)V

    return-void
.end method
