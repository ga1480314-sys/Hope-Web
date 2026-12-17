###### Class org.eclipse.jgit.api.errors.AbortedByHookException (org.eclipse.jgit.api.errors.AbortedByHookException)
.class public Lorg/eclipse/jgit/api/errors/AbortedByHookException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "AbortedByHookException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final hookName:Ljava/lang/String;

.field private final hookStdErr:Ljava/lang/String;

.field private final returnCode:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    .line 54
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->commandRejectedByHook:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    .line 56
    iput-object p1, p0, Lorg/eclipse/jgit/api/errors/AbortedByHookException;->hookStdErr:Ljava/lang/String;

    .line 57
    iput-object p2, p0, Lorg/eclipse/jgit/api/errors/AbortedByHookException;->hookName:Ljava/lang/String;

    .line 58
    iput p3, p0, Lorg/eclipse/jgit/api/errors/AbortedByHookException;->returnCode:I

    return-void
.end method


# virtual methods
.method public getHookName()Ljava/lang/String;
    .registers 2

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/AbortedByHookException;->hookName:Ljava/lang/String;

    return-object v0
.end method

.method public getHookStdErr()Ljava/lang/String;
    .registers 2

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/AbortedByHookException;->hookStdErr:Ljava/lang/String;

    return-object v0
.end method

.method public getReturnCode()I
    .registers 2

    .line 76
    iget v0, p0, Lorg/eclipse/jgit/api/errors/AbortedByHookException;->returnCode:I

    return v0
.end method
