###### Class org.eclipse.jgit.errors.CommandFailedException (org.eclipse.jgit.errors.CommandFailedException)
.class public Lorg/eclipse/jgit/errors/CommandFailedException;
.super Ljava/lang/Exception;
.source "CommandFailedException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private returnCode:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 32
    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 33
    iput p1, p0, Lorg/eclipse/jgit/errors/CommandFailedException;->returnCode:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 48
    invoke-direct {p0, p2, p3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 49
    iput p1, p0, Lorg/eclipse/jgit/errors/CommandFailedException;->returnCode:I

    return-void
.end method


# virtual methods
.method public getReturnCode()I
    .registers 2

    .line 58
    iget v0, p0, Lorg/eclipse/jgit/errors/CommandFailedException;->returnCode:I

    return v0
.end method
