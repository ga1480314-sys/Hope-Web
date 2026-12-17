###### Class org.eclipse.jgit.errors.MissingObjectException (org.eclipse.jgit.errors.MissingObjectException)
.class public Lorg/eclipse/jgit/errors/MissingObjectException;
.super Ljava/io/IOException;
.source "MissingObjectException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final missing:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V
    .registers 6

    .line 65
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->missingObject:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 66
    invoke-static {p2}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    const/4 p2, 0x1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, p2

    .line 65
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 67
    iput-object p1, p0, Lorg/eclipse/jgit/errors/MissingObjectException;->missing:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;I)V
    .registers 3

    .line 52
    invoke-static {p2}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V
    .registers 6

    .line 40
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->missingObject:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 p2, 0x1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, p2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 41
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/errors/MissingObjectException;->missing:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method


# virtual methods
.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 76
    iget-object v0, p0, Lorg/eclipse/jgit/errors/MissingObjectException;->missing:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method
