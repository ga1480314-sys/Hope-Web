###### Class org.eclipse.jgit.transport.RemoteSession2 (org.eclipse.jgit.transport.RemoteSession2)
.class public interface abstract Lorg/eclipse/jgit/transport/RemoteSession2;
.super Ljava/lang/Object;
.source "RemoteSession2.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/RemoteSession;


# virtual methods
.method public abstract exec(Ljava/lang/String;Ljava/util/Map;I)Ljava/lang/Process;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/lang/Process;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
