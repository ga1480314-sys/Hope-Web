###### Class org.eclipse.jgit.errors.InvalidPatternException (org.eclipse.jgit.errors.InvalidPatternException)
.class public Lorg/eclipse/jgit/errors/InvalidPatternException;
.super Ljava/lang/Exception;
.source "InvalidPatternException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final pattern:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 31
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 32
    iput-object p2, p0, Lorg/eclipse/jgit/errors/InvalidPatternException;->pattern:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 48
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/errors/InvalidPatternException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/errors/InvalidPatternException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public getPattern()Ljava/lang/String;
    .registers 2

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/errors/InvalidPatternException;->pattern:Ljava/lang/String;

    return-object v0
.end method
