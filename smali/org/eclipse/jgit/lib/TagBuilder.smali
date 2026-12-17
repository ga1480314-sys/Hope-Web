###### Class org.eclipse.jgit.lib.TagBuilder (org.eclipse.jgit.lib.TagBuilder)
.class public Lorg/eclipse/jgit/lib/TagBuilder;
.super Lorg/eclipse/jgit/lib/ObjectBuilder;
.source "TagBuilder.java"


# static fields
.field private static final hobject:[B

.field private static final htag:[B

.field private static final htagger:[B

.field private static final htype:[B


# instance fields
.field private object:Lorg/eclipse/jgit/lib/ObjectId;

.field private tag:Ljava/lang/String;

.field private type:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "object"

    .line 40
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/TagBuilder;->hobject:[B

    const-string v0, "type"

    .line 42
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/TagBuilder;->htype:[B

    const-string v0, "tag"

    .line 44
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/TagBuilder;->htag:[B

    const-string v0, "tagger"

    .line 46
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/TagBuilder;->htagger:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectBuilder;-><init>()V

    const/4 v0, -0x1

    .line 50
    iput v0, p0, Lorg/eclipse/jgit/lib/TagBuilder;->type:I

    return-void
.end method


# virtual methods
.method public build()[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 143
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x0

    .line 144
    :try_start_6
    new-instance v2, Ljava/io/OutputStreamWriter;

    .line 145
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getEncoding()Ljava/nio/charset/Charset;

    move-result-object v3

    .line 144
    invoke-direct {v2, v0, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_cd

    .line 147
    :try_start_f
    sget-object v3, Lorg/eclipse/jgit/lib/TagBuilder;->hobject:[B

    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/16 v3, 0x20

    .line 148
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 149
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo(Ljava/io/OutputStream;)V

    const/16 v4, 0xa

    .line 150
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 152
    sget-object v5, Lorg/eclipse/jgit/lib/TagBuilder;->htype:[B

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 153
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 155
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getObjectType()I

    move-result v5

    invoke-static {v5}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v5

    .line 154
    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 156
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 158
    sget-object v5, Lorg/eclipse/jgit/lib/TagBuilder;->htag:[B

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 159
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 160
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 161
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->flush()V

    .line 162
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 164
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getTagger()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v5

    if-eqz v5, :cond_73

    .line 165
    sget-object v5, Lorg/eclipse/jgit/lib/TagBuilder;->htagger:[B

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 166
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 167
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getTagger()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/PersonIdent;->toExternalString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 168
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->flush()V

    .line 169
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 172
    :cond_73
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getEncoding()Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-static {v3, v0}, Lorg/eclipse/jgit/lib/TagBuilder;->writeEncoding(Ljava/nio/charset/Charset;Ljava/io/OutputStream;)V

    .line 174
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 175
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_89

    .line 177
    invoke-virtual {v2, v3}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 178
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->flush()V

    .line 181
    :cond_89
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getGpgSignature()Lorg/eclipse/jgit/lib/GpgSignature;

    move-result-object v5
    :try_end_8d
    .catchall {:try_start_f .. :try_end_8d} :catchall_c7

    if-eqz v5, :cond_bf

    const-string v6, "\n"

    if-eqz v3, :cond_ac

    .line 183
    :try_start_93
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_ac

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a0

    goto :goto_ac

    .line 190
    :cond_a0
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 191
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->signedTagMessageNoLf:Ljava/lang/String;

    .line 190
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 193
    :cond_ac
    :goto_ac
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/GpgSignature;->toExternalString()Ljava/lang/String;

    move-result-object v3

    .line 194
    invoke-virtual {v2, v3}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 195
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->flush()V

    .line 196
    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_bf

    .line 197
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_bf
    .catchall {:try_start_93 .. :try_end_bf} :catchall_c7

    .line 200
    :cond_bf
    :try_start_bf
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_c2
    .catchall {:try_start_bf .. :try_end_c2} :catchall_cd

    .line 206
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    :catchall_c7
    move-exception v0

    move-object v1, v0

    .line 200
    :try_start_c9
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->close()V

    throw v1
    :try_end_cd
    .catchall {:try_start_c9 .. :try_end_cd} :catchall_cd

    :catchall_cd
    move-exception v0

    if-eqz v1, :cond_d6

    if-eq v1, v0, :cond_d5

    :try_start_d2
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d5
    move-object v0, v1

    :cond_d6
    throw v0
    :try_end_d7
    .catch Ljava/io/IOException; {:try_start_d2 .. :try_end_d7} :catch_d7

    :catch_d7
    move-exception v0

    .line 204
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 69
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TagBuilder;->object:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getObjectType()I
    .registers 2

    .line 60
    iget v0, p0, Lorg/eclipse/jgit/lib/TagBuilder;->type:I

    return v0
.end method

.method public getTag()Ljava/lang/String;
    .registers 2

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/lib/TagBuilder;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public getTagger()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 122
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    return-object v0
.end method

.method public setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;I)V
    .registers 3

    .line 81
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/TagBuilder;->object:Lorg/eclipse/jgit/lib/ObjectId;

    .line 82
    iput p2, p0, Lorg/eclipse/jgit/lib/TagBuilder;->type:I

    return-void
.end method

.method public setObjectId(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3

    .line 92
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/TagBuilder;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;I)V

    return-void
.end method

.method public setTag(Ljava/lang/String;)V
    .registers 2

    .line 113
    iput-object p1, p0, Lorg/eclipse/jgit/lib/TagBuilder;->tag:Ljava/lang/String;

    return-void
.end method

.method public setTagger(Lorg/eclipse/jgit/lib/PersonIdent;)V
    .registers 2

    .line 132
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/TagBuilder;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V

    return-void
.end method

.method public toByteArray()[B
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 220
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->build()[B

    move-result-object v0
    :try_end_4
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Tag={\nobject "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 235
    iget-object v1, p0, Lorg/eclipse/jgit/lib/TagBuilder;->object:Lorg/eclipse/jgit/lib/ObjectId;

    const-string v2, "NOT_SET"

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v1

    goto :goto_13

    :cond_12
    move-object v1, v2

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\ntype "

    .line 236
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    iget-object v1, p0, Lorg/eclipse/jgit/lib/TagBuilder;->object:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v1, :cond_26

    iget v1, p0, Lorg/eclipse/jgit/lib/TagBuilder;->type:I

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_27

    :cond_26
    move-object v1, v2

    :goto_27
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\ntag "

    .line 240
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 243
    iget-object v1, p0, Lorg/eclipse/jgit/lib/TagBuilder;->tag:Ljava/lang/String;

    if-eqz v1, :cond_34

    move-object v2, v1

    :cond_34
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    .line 244
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getTagger()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v2

    if-eqz v2, :cond_51

    const-string v2, "tagger "

    .line 247
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getTagger()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 249
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    :cond_51
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getEncoding()Ljava/nio/charset/Charset;

    move-result-object v2

    .line 253
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v2, v3}, Lorg/eclipse/jgit/util/References;->isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6c

    const-string v3, "encoding "

    .line 254
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    :cond_6c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-eqz v1, :cond_7c

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_7d

    :cond_7c
    move-object v1, v2

    :goto_7d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/TagBuilder;->getGpgSignature()Lorg/eclipse/jgit/lib/GpgSignature;

    move-result-object v1

    if-eqz v1, :cond_8a

    .line 262
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/GpgSignature;->toExternalString()Ljava/lang/String;

    move-result-object v2

    :cond_8a
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    .line 263
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
