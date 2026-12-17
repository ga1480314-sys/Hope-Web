###### Class org.eclipse.jgit.api.errors.WrongObjectTypeException (org.eclipse.jgit.api.errors.WrongObjectTypeException)
.class public Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "WrongObjectTypeException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private name:Ljava/lang/String;

.field private type:I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;I)V
    .registers 7

    .line 42
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->objectIsNotA:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    .line 43
    invoke-static {p2}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 42
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    .line 44
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;->name:Ljava/lang/String;

    .line 45
    iput p2, p0, Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;->type:I

    return-void
.end method


# virtual methods
.method public getExpectedType()I
    .registers 2

    .line 63
    iget v0, p0, Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;->type:I

    return v0
.end method

.method public getObjectId()Ljava/lang/String;
    .registers 2

    .line 54
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;->name:Ljava/lang/String;

    return-object v0
.end method
