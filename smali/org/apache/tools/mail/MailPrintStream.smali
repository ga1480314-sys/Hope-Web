###### Class org.apache.tools.mail.MailPrintStream (org.apache.tools.mail.MailPrintStream)
.class Lorg/apache/tools/mail/MailPrintStream;
.super Ljava/io/PrintStream;
.source "MailMessage.java"


# instance fields
.field private lastChar:I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 3

    const/4 v0, 0x1

    .line 479
    invoke-direct {p0, p1, v0}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;Z)V

    return-void
.end method


# virtual methods
.method rawPrint(Ljava/lang/String;)V
    .registers 5

    .line 510
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_10

    aget-char v2, p1, v1

    .line 511
    invoke-virtual {p0, v2}, Lorg/apache/tools/mail/MailPrintStream;->rawWrite(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_10
    return-void
.end method

.method rawWrite(I)V
    .registers 2

    .line 506
    invoke-super {p0, p1}, Ljava/io/PrintStream;->write(I)V

    return-void
.end method

.method public write(I)V
    .registers 5

    const/16 v0, 0xa

    if-ne p1, v0, :cond_11

    .line 486
    iget v1, p0, Lorg/apache/tools/mail/MailPrintStream;->lastChar:I

    const/16 v2, 0xd

    if-eq v1, v2, :cond_11

    .line 487
    invoke-virtual {p0, v2}, Lorg/apache/tools/mail/MailPrintStream;->rawWrite(I)V

    .line 488
    invoke-virtual {p0, p1}, Lorg/apache/tools/mail/MailPrintStream;->rawWrite(I)V

    goto :goto_23

    :cond_11
    const/16 v1, 0x2e

    if-ne p1, v1, :cond_20

    .line 489
    iget v2, p0, Lorg/apache/tools/mail/MailPrintStream;->lastChar:I

    if-ne v2, v0, :cond_20

    .line 490
    invoke-virtual {p0, v1}, Lorg/apache/tools/mail/MailPrintStream;->rawWrite(I)V

    .line 491
    invoke-virtual {p0, p1}, Lorg/apache/tools/mail/MailPrintStream;->rawWrite(I)V

    goto :goto_23

    .line 493
    :cond_20
    invoke-virtual {p0, p1}, Lorg/apache/tools/mail/MailPrintStream;->rawWrite(I)V

    .line 495
    :goto_23
    iput p1, p0, Lorg/apache/tools/mail/MailPrintStream;->lastChar:I

    return-void
.end method

.method public write([BII)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_d

    add-int v1, p2, v0

    .line 501
    aget-byte v1, p1, v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/mail/MailPrintStream;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_d
    return-void
.end method
