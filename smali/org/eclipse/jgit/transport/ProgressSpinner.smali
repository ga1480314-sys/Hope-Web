###### Class org.eclipse.jgit.transport.ProgressSpinner (org.eclipse.jgit.transport.ProgressSpinner)
.class public Lorg/eclipse/jgit/transport/ProgressSpinner;
.super Ljava/lang/Object;
.source "ProgressSpinner.java"


# static fields
.field private static final MIN_REFRESH_MILLIS:J = 0x1f4L

.field private static final STATES:[C


# instance fields
.field private msg:Ljava/lang/String;

.field private nextUpdateMillis:J

.field private final out:Ljava/io/OutputStream;

.field private shown:Z

.field private state:I

.field private write:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    new-array v0, v0, [C

    .line 31
    fill-array-data v0, :array_a

    sput-object v0, Lorg/eclipse/jgit/transport/ProgressSpinner;->STATES:[C

    return-void

    nop

    :array_a
    .array-data 2
        0x2ds
        0x5cs
        0x7cs
        0x2fs
    .end array-data
.end method

.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->out:Ljava/io/OutputStream;

    const/4 p1, 0x1

    .line 48
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->write:Z

    return-void
.end method

.method private send(J)V
    .registers 6

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->msg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v1, 0xd

    .line 87
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->msg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "... ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    sget-object v1, Lorg/eclipse/jgit/transport/ProgressSpinner;->STATES:[C

    iget v2, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->state:I

    aget-char v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ")  "

    .line 89
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    .line 90
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->shown:Z

    .line 91
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/ProgressSpinner;->write(Ljava/lang/String;)V

    const-wide/16 v0, 0x1f4

    add-long/2addr p1, v0

    .line 92
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->nextUpdateMillis:J

    return-void
.end method

.method private write(Ljava/lang/String;)V
    .registers 4

    .line 109
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->write:Z

    if-eqz v0, :cond_18

    .line 111
    :try_start_4
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->out:Ljava/io/OutputStream;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 112
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->out:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_14} :catch_15

    goto :goto_18

    :catch_15
    const/4 p1, 0x0

    .line 114
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->write:Z

    :cond_18
    :goto_18
    return-void
.end method


# virtual methods
.method public beginTask(Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)V
    .registers 9

    .line 62
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->msg:Ljava/lang/String;

    const/4 p1, 0x0

    .line 63
    iput p1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->state:I

    .line 64
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->shown:Z

    .line 66
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, p2, v2

    if-lez p1, :cond_19

    .line 68
    invoke-virtual {p4, p2, p3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    add-long/2addr v0, p1

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->nextUpdateMillis:J

    goto :goto_1c

    .line 70
    :cond_19
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/transport/ProgressSpinner;->send(J)V

    :goto_1c
    return-void
.end method

.method public endTask(Ljava/lang/String;)V
    .registers 4

    .line 103
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->shown:Z

    if-eqz v0, :cond_2c

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "... "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/ProgressSpinner;->write(Ljava/lang/String;)V

    :cond_2c
    return-void
.end method

.method public update()V
    .registers 5

    .line 78
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 79
    iget-wide v2, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->nextUpdateMillis:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_17

    .line 80
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/transport/ProgressSpinner;->send(J)V

    .line 81
    iget v0, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->state:I

    add-int/lit8 v0, v0, 0x1

    sget-object v1, Lorg/eclipse/jgit/transport/ProgressSpinner;->STATES:[C

    array-length v1, v1

    rem-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/transport/ProgressSpinner;->state:I

    :cond_17
    return-void
.end method
