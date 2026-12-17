###### Class org.eclipse.jgit.transport.ServiceMayNotContinueException (org.eclipse.jgit.transport.ServiceMayNotContinueException)
.class public Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
.super Ljava/io/IOException;
.source "ServiceMayNotContinueException.java"


# static fields
.field private static final FORBIDDEN:I = 0x193

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private output:Z

.field private final statusCode:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    const/16 v0, 0x193

    .line 34
    iput v0, p0, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->statusCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x193

    .line 46
    iput p1, p0, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->statusCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 60
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 61
    iput p2, p0, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->statusCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 75
    invoke-direct {p0, p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/16 p1, 0x193

    .line 76
    iput p1, p0, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->statusCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;I)V
    .registers 4

    .line 93
    invoke-direct {p0, p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 94
    iput p3, p0, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->statusCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .registers 3

    .line 105
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->internalServerError:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public getStatusCode()I
    .registers 2

    .line 131
    iget v0, p0, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->statusCode:I

    return v0
.end method

.method public isOutput()Z
    .registers 2

    .line 114
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->output:Z

    return v0
.end method

.method public setOutput()V
    .registers 2

    const/4 v0, 0x1

    .line 121
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->output:Z

    return-void
.end method
