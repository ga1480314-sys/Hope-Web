###### Class org.eclipse.jgit.transport.RequestNotYetReadException (org.eclipse.jgit.transport.RequestNotYetReadException)
.class public Lorg/eclipse/jgit/transport/RequestNotYetReadException;
.super Ljava/lang/IllegalStateException;
.source "RequestNotYetReadException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    return-void
.end method
