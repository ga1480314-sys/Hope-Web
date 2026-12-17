###### Class org.eclipse.jgit.transport.WantNotValidException (org.eclipse.jgit.transport.WantNotValidException)
.class public Lorg/eclipse/jgit/transport/WantNotValidException;
.super Lorg/eclipse/jgit/errors/PackProtocolException;
.source "WantNotValidException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 38
    invoke-static {p1}, Lorg/eclipse/jgit/transport/WantNotValidException;->msg(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V
    .registers 3

    .line 51
    invoke-static {p1}, Lorg/eclipse/jgit/transport/WantNotValidException;->msg(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static msg(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/lang/String;
    .registers 4

    .line 55
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->wantNotValid:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
