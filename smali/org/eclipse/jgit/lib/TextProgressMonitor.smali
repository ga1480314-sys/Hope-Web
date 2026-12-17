###### Class org.eclipse.jgit.lib.TextProgressMonitor (org.eclipse.jgit.lib.TextProgressMonitor)
.class public Lorg/eclipse/jgit/lib/TextProgressMonitor;
.super Lorg/eclipse/jgit/lib/BatchingProgressMonitor;
.source "TextProgressMonitor.java"


# instance fields
.field private final out:Ljava/io/Writer;

.field private write:Z


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 33
    new-instance v0, Ljava/io/PrintWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/TextProgressMonitor;-><init>(Ljava/io/Writer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;)V
    .registers 2

    .line 42
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BatchingProgressMonitor;-><init>()V

    .line 43
    iput-object p1, p0, Lorg/eclipse/jgit/lib/TextProgressMonitor;->out:Ljava/io/Writer;

    const/4 p1, 0x1

    .line 44
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/TextProgressMonitor;->write:Z

    return-void
.end method

.method private format(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    .registers 5

    const-string v0, "\r"

    .line 65
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    .line 67
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    :goto_d
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    const/16 v0, 0x19

    if-lt p2, v0, :cond_19

    .line 70
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    return-void

    :cond_19
    const/16 p2, 0x20

    .line 69
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_d
.end method

.method private format(Ljava/lang/StringBuilder;Ljava/lang/String;III)V
    .registers 8

    const-string v0, "\r"

    .line 92
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    .line 94
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    :goto_d
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    const/16 v0, 0x19

    const/16 v1, 0x20

    if-lt p2, v0, :cond_60

    .line 98
    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    .line 99
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    .line 100
    :goto_1f
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p4

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lt p4, v0, :cond_50

    const/16 p4, 0x64

    if-ge p5, p4, :cond_30

    .line 103
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_30
    const/16 p4, 0xa

    if-ge p5, p4, :cond_37

    .line 105
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 106
    :cond_37
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, "% ("

    .line 107
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/"

    .line 109
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    .line 111
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 101
    :cond_50
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_1f

    .line 96
    :cond_60
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_d
.end method

.method private send(Ljava/lang/StringBuilder;)V
    .registers 3

    .line 115
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/TextProgressMonitor;->write:Z

    if-eqz v0, :cond_16

    .line 117
    :try_start_4
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TextProgressMonitor;->out:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 118
    iget-object p1, p0, Lorg/eclipse/jgit/lib/TextProgressMonitor;->out:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_12} :catch_13

    goto :goto_16

    :catch_13
    const/4 p1, 0x0

    .line 120
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/TextProgressMonitor;->write:Z

    :cond_16
    :goto_16
    return-void
.end method


# virtual methods
.method protected onEndTask(Ljava/lang/String;I)V
    .registers 4

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 59
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/lib/TextProgressMonitor;->format(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    const-string p1, "\n"

    .line 60
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/TextProgressMonitor;->send(Ljava/lang/StringBuilder;)V

    return-void
.end method

.method protected onEndTask(Ljava/lang/String;III)V
    .registers 12

    .line 84
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object v0, p0

    move-object v1, v6

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .line 85
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/TextProgressMonitor;->format(Ljava/lang/StringBuilder;Ljava/lang/String;III)V

    const-string p1, "\n"

    .line 86
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/lib/TextProgressMonitor;->send(Ljava/lang/StringBuilder;)V

    return-void
.end method

.method protected onUpdate(Ljava/lang/String;I)V
    .registers 4

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 51
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/lib/TextProgressMonitor;->format(Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    .line 52
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/TextProgressMonitor;->send(Ljava/lang/StringBuilder;)V

    return-void
.end method

.method protected onUpdate(Ljava/lang/String;III)V
    .registers 12

    .line 76
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object v0, p0

    move-object v1, v6

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .line 77
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/TextProgressMonitor;->format(Ljava/lang/StringBuilder;Ljava/lang/String;III)V

    .line 78
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/lib/TextProgressMonitor;->send(Ljava/lang/StringBuilder;)V

    return-void
.end method
