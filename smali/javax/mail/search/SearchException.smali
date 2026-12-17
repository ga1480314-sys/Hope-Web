###### Class javax.mail.search.SearchException (javax.mail.search.SearchException)
.class public Ljavax/mail/search/SearchException;
.super Ljavax/mail/MessagingException;
.source "SearchException.java"


# static fields
.field private static final serialVersionUID:J = -0x626efef1f03dda0eL


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljavax/mail/MessagingException;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 44
    invoke-direct {p0, p1}, Ljavax/mail/MessagingException;-><init>(Ljava/lang/String;)V

    return-void
.end method
