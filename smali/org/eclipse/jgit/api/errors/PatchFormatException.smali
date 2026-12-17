###### Class org.eclipse.jgit.api.errors.PatchFormatException (org.eclipse.jgit.api.errors.PatchFormatException)
.class public Lorg/eclipse/jgit/api/errors/PatchFormatException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "PatchFormatException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private errors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/patch/FormatError;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/patch/FormatError;",
            ">;)V"
        }
    .end annotation

    .line 35
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->patchFormatException:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    .line 36
    iput-object p1, p0, Lorg/eclipse/jgit/api/errors/PatchFormatException;->errors:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getErrors()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/patch/FormatError;",
            ">;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/PatchFormatException;->errors:Ljava/util/List;

    return-object v0
.end method
