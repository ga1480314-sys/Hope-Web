###### Class org.eclipse.jgit.transport.http.HttpConnectionFactory2 (org.eclipse.jgit.transport.http.HttpConnectionFactory2)
.class public interface abstract Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2;
.super Ljava/lang/Object;
.source "HttpConnectionFactory2.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;
    }
.end annotation


# virtual methods
.method public abstract newSession()Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;
.end method

###### Class org.eclipse.jgit.transport.http.HttpConnectionFactory2.GitSession (org.eclipse.jgit.transport.http.HttpConnectionFactory2$GitSession)
.class public interface abstract Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2$GitSession;
.super Ljava/lang/Object;
.source "HttpConnectionFactory2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/http/HttpConnectionFactory2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "GitSession"
.end annotation


# virtual methods
.method public abstract close()V
.end method

.method public abstract configure(Lorg/eclipse/jgit/transport/http/HttpConnection;Z)Lorg/eclipse/jgit/transport/http/HttpConnection;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/GeneralSecurityException;
        }
    .end annotation
.end method
