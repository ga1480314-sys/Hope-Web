###### Class org.eclipse.jgit.util.sha1.Sha1CollisionException (org.eclipse.jgit.util.sha1.Sha1CollisionException)
.class public Lorg/eclipse/jgit/util/sha1/Sha1CollisionException;
.super Ljava/lang/RuntimeException;
.source "Sha1CollisionException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5

    .line 35
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->sha1CollisionDetected:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 36
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    .line 34
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method
