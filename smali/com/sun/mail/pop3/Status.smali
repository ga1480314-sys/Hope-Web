###### Class com.sun.mail.pop3.Status (com.sun.mail.pop3.Status)
.class Lcom/sun/mail/pop3/Status;
.super Ljava/lang/Object;
.source "Status.java"


# instance fields
.field size:I

.field total:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/sun/mail/pop3/Status;->total:I

    .line 24
    iput v0, p0, Lcom/sun/mail/pop3/Status;->size:I

    return-void
.end method
