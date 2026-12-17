###### Class org.eclipse.jgit.lib.ObjectBuilder (org.eclipse.jgit.lib.ObjectBuilder)
.class public abstract Lorg/eclipse/jgit/lib/ObjectBuilder;
.super Ljava/lang/Object;
.source "ObjectBuilder.java"


# static fields
.field private static final hencoding:[B


# instance fields
.field private author:Lorg/eclipse/jgit/lib/PersonIdent;

.field private encoding:Ljava/nio/charset/Charset;

.field private gpgSignature:Lorg/eclipse/jgit/lib/GpgSignature;

.field private message:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "encoding"

    .line 35
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectBuilder;->hencoding:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectBuilder;->encoding:Ljava/nio/charset/Charset;

    return-void
.end method

.method static writeEncoding(Ljava/nio/charset/Charset;Ljava/io/OutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/References;->isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 219
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectBuilder;->hencoding:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    const/16 v0, 0x20

    .line 220
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 221
    invoke-virtual {p0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    const/16 p0, 0xa

    .line 222
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write(I)V

    :cond_22
    return-void
.end method

.method static writeMultiLineHeader(Ljava/lang/String;Ljava/io/OutputStream;Z)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 176
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-lt v2, v0, :cond_9

    return-void

    .line 178
    :cond_9
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x20

    const/16 v5, 0xa

    const/4 v6, 0x1

    if-eq v3, v5, :cond_4d

    const/16 v7, 0xd

    if-eq v3, v7, :cond_37

    const/16 v4, 0x7f

    if-le v3, v4, :cond_33

    if-nez p2, :cond_1f

    goto :goto_33

    .line 198
    :cond_1f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 199
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->notASCIIString:Ljava/lang/String;

    new-array v0, v6, [Ljava/lang/Object;

    aput-object p0, v0, v1

    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 198
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 200
    :cond_33
    :goto_33
    invoke-virtual {p1, v3}, Ljava/io/OutputStream;->write(I)V

    goto :goto_57

    :cond_37
    add-int/lit8 v3, v2, 0x1

    if-ge v3, v0, :cond_42

    .line 181
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v5, :cond_42

    move v2, v3

    :cond_42
    add-int/lit8 v3, v2, 0x1

    if-ge v3, v0, :cond_57

    .line 185
    invoke-virtual {p1, v5}, Ljava/io/OutputStream;->write(I)V

    .line 186
    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write(I)V

    goto :goto_57

    :cond_4d
    add-int/lit8 v3, v2, 0x1

    if-ge v3, v0, :cond_57

    .line 191
    invoke-virtual {p1, v5}, Ljava/io/OutputStream;->write(I)V

    .line 192
    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write(I)V

    :cond_57
    :goto_57
    add-int/2addr v2, v6

    goto :goto_6
.end method


# virtual methods
.method public abstract build()[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation
.end method

.method protected getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 51
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectBuilder;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public getEncoding()Ljava/nio/charset/Charset;
    .registers 2

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectBuilder;->encoding:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method public getGpgSignature()Lorg/eclipse/jgit/lib/GpgSignature;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 94
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectBuilder;->gpgSignature:Lorg/eclipse/jgit/lib/GpgSignature;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 104
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectBuilder;->message:Ljava/lang/String;

    return-object v0
.end method

.method protected setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V
    .registers 2

    .line 61
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/PersonIdent;

    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectBuilder;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    return-void
.end method

.method public setEncoding(Ljava/nio/charset/Charset;)V
    .registers 2

    .line 134
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectBuilder;->encoding:Ljava/nio/charset/Charset;

    return-void
.end method

.method public setGpgSignature(Lorg/eclipse/jgit/lib/GpgSignature;)V
    .registers 2
    .param p1    # Lorg/eclipse/jgit/lib/GpgSignature;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 82
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectBuilder;->gpgSignature:Lorg/eclipse/jgit/lib/GpgSignature;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 114
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectBuilder;->message:Ljava/lang/String;

    return-void
.end method
