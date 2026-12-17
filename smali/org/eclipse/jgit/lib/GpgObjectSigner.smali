###### Class org.eclipse.jgit.lib.GpgObjectSigner (org.eclipse.jgit.lib.GpgObjectSigner)
.class public interface abstract Lorg/eclipse/jgit/lib/GpgObjectSigner;
.super Ljava/lang/Object;
.source "GpgObjectSigner.java"


# virtual methods
.method public abstract canLocateSigningKey(Ljava/lang/String;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/transport/CredentialsProvider;Lorg/eclipse/jgit/lib/GpgConfig;)Z
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/CanceledException;,
            Lorg/eclipse/jgit/api/errors/UnsupportedSigningFormatException;
        }
    .end annotation
.end method

.method public abstract signObject(Lorg/eclipse/jgit/lib/ObjectBuilder;Ljava/lang/String;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/transport/CredentialsProvider;Lorg/eclipse/jgit/lib/GpgConfig;)V
    .param p2    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/CanceledException;,
            Lorg/eclipse/jgit/api/errors/UnsupportedSigningFormatException;
        }
    .end annotation
.end method
