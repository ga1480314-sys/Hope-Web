###### Class org.eclipse.jgit.errors.CheckoutConflictException (org.eclipse.jgit.errors.CheckoutConflictException)
.class public Lorg/eclipse/jgit/errors/CheckoutConflictException;
.super Ljava/io/IOException;
.source "CheckoutConflictException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final conflicting:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 6

    .line 35
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->checkoutConflictWithFile:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    new-array v0, v1, [Ljava/lang/String;

    aput-object p1, v0, v3

    .line 36
    iput-object v0, p0, Lorg/eclipse/jgit/errors/CheckoutConflictException;->conflicting:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;)V
    .registers 6

    .line 46
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->checkoutConflictWithFiles:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Lorg/eclipse/jgit/errors/CheckoutConflictException;->buildList([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 47
    iput-object p1, p0, Lorg/eclipse/jgit/errors/CheckoutConflictException;->conflicting:[Ljava/lang/String;

    return-void
.end method

.method private static buildList([Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 63
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-lt v2, v1, :cond_e

    .line 67
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 63
    :cond_e
    aget-object v3, p0, v2

    const-string v4, "\n"

    .line 64
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7
.end method


# virtual methods
.method public getConflictingFiles()[Ljava/lang/String;
    .registers 2

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/errors/CheckoutConflictException;->conflicting:[Ljava/lang/String;

    return-object v0
.end method
