###### Class org.eclipse.jgit.transport.NonceGenerator (org.eclipse.jgit.transport.NonceGenerator)
.class public interface abstract Lorg/eclipse/jgit/transport/NonceGenerator;
.super Ljava/lang/Object;
.source "NonceGenerator.java"


# virtual methods
.method public abstract createNonce(Lorg/eclipse/jgit/lib/Repository;J)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation
.end method

.method public abstract verify(Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;ZI)Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;
.end method
