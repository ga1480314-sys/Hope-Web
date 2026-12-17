###### Class org.eclipse.jgit.util.io.ThrowingPrintWriter (org.eclipse.jgit.util.io.ThrowingPrintWriter)
.class public Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;
.super Ljava/io/Writer;
.source "ThrowingPrintWriter.java"


# instance fields
.field private final LF:Ljava/lang/String;

.field private final out:Ljava/io/Writer;


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    .line 37
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->out:Ljava/io/Writer;

    .line 39
    new-instance p1, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->LF:Ljava/lang/String;

    return-void
.end method

.method static synthetic lambda$0()Ljava/lang/String;
    .registers 2

    .line 40
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "line.separator"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    return-void
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public varargs format(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->print(Ljava/lang/Object;)V

    return-void
.end method

.method public print(C)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->print(Ljava/lang/Object;)V

    return-void
.end method

.method public print(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->print(Ljava/lang/Object;)V

    return-void
.end method

.method public print(J)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->print(Ljava/lang/Object;)V

    return-void
.end method

.method public print(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->out:Ljava/io/Writer;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method public print(S)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->print(Ljava/lang/Object;)V

    return-void
.end method

.method public println()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->LF:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->print(Ljava/lang/Object;)V

    return-void
.end method

.method public println(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->LF:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->print(Ljava/lang/Object;)V

    return-void
.end method

.method public write([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->out:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    return-void
.end method

###### Class org.eclipse.jgit.util.io.ThrowingPrintWriter$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.io.ThrowingPrintWriter$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/io/ThrowingPrintWriter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/security/PrivilegedAction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/eclipse/jgit/util/io/ThrowingPrintWriter;->lambda$0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
