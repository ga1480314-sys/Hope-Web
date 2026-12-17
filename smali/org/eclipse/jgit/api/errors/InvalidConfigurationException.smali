###### Class org.eclipse.jgit.api.errors.InvalidConfigurationException (org.eclipse.jgit.api.errors.InvalidConfigurationException)
.class public Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "InvalidConfigurationException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 66
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 56
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
