###### Class org.eclipse.jgit.transport.SideBandProgressMonitor (org.eclipse.jgit.transport.SideBandProgressMonitor)
.class Lorg/eclipse/jgit/transport/SideBandProgressMonitor;
.super Lorg/eclipse/jgit/lib/BatchingProgressMonitor;
.source "SideBandProgressMonitor.java"


# instance fields
.field private final out:Ljava/io/OutputStream;

.field private write:Z


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .registers 2

    .line 25
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;-><init>()V

    .line 26
    iput-object p1, p0, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->out:Ljava/io/OutputStream;

    const/4 p1, 0x1

    .line 27
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->write:Z

    return-void
.end method

.method private format(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    .registers 4

    .line 49
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    .line 50
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    return-void
.end method

.method private format(Ljava/lang/StringBuilder;Ljava/lang/String;III)V
    .registers 7

    .line 74
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    .line 75
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x64

    const/16 v0, 0x20

    if-ge p5, p2, :cond_11

    .line 77
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_11
    const/16 p2, 0xa

    if-ge p5, p2, :cond_18

    .line 79
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 80
    :cond_18
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "% ("

    .line 81
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "/"

    .line 83
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ")"

    .line 85
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private send(Ljava/lang/StringBuilder;)V
    .registers 3

    .line 89
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->write:Z

    if-eqz v0, :cond_1a

    .line 91
    :try_start_4
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->out:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 92
    iget-object p1, p0, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->out:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_16} :catch_17

    goto :goto_1a

    :catch_17
    const/4 p1, 0x0

    .line 94
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->write:Z

    :cond_1a
    :goto_1a
    return-void
.end method


# virtual methods
.method protected onEndTask(Ljava/lang/String;I)V
    .registers 4

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->format(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string p1, ", done\n"

    .line 44
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->send(Ljava/lang/StringBuilder;)V

    return-void
.end method

.method protected onEndTask(Ljava/lang/String;III)V
    .registers 12

    .line 66
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object v0, p0

    move-object v1, v6

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .line 67
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->format(Ljava/lang/StringBuilder;Ljava/lang/String;III)V

    const-string p1, "\n"

    .line 68
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->send(Ljava/lang/StringBuilder;)V

    return-void
.end method

.method protected onUpdate(Ljava/lang/String;I)V
    .registers 4

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 34
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->format(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string p1, "   \r"

    .line 35
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->send(Ljava/lang/StringBuilder;)V

    return-void
.end method

.method protected onUpdate(Ljava/lang/String;III)V
    .registers 12

    .line 57
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object v0, p0

    move-object v1, v6

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .line 58
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->format(Ljava/lang/StringBuilder;Ljava/lang/String;III)V

    const-string p1, "   \r"

    .line 59
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->send(Ljava/lang/StringBuilder;)V

    return-void
.end method
