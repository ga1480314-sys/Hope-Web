###### Class org.eclipse.jgit.errors.ObjectWritingException (org.eclipse.jgit.errors.ObjectWritingException)
.class public Lorg/eclipse/jgit/errors/ObjectWritingException;
.super Ljava/io/IOException;
.source "ObjectWritingException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 29
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 39
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 40
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/errors/ObjectWritingException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-void
.end method
