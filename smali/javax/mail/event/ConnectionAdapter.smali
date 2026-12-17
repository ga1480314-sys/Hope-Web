###### Class javax.mail.event.ConnectionAdapter (javax.mail.event.ConnectionAdapter)
.class public abstract Ljavax/mail/event/ConnectionAdapter;
.super Ljava/lang/Object;
.source "ConnectionAdapter.java"

# interfaces
.implements Ljavax/mail/event/ConnectionListener;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public closed(Ljavax/mail/event/ConnectionEvent;)V
    .registers 2

    return-void
.end method

.method public disconnected(Ljavax/mail/event/ConnectionEvent;)V
    .registers 2

    return-void
.end method

.method public opened(Ljavax/mail/event/ConnectionEvent;)V
    .registers 2

    return-void
.end method
