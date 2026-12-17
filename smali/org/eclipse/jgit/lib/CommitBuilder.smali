###### Class org.eclipse.jgit.lib.CommitBuilder (org.eclipse.jgit.lib.CommitBuilder)
.class public Lorg/eclipse/jgit/lib/CommitBuilder;
.super Lorg/eclipse/jgit/lib/ObjectBuilder;
.source "CommitBuilder.java"


# static fields
.field private static final EMPTY_OBJECTID_LIST:[Lorg/eclipse/jgit/lib/ObjectId;

.field private static final hauthor:[B

.field private static final hcommitter:[B

.field private static final hgpgsig:[B

.field private static final hparent:[B

.field private static final htree:[B


# instance fields
.field private committer:Lorg/eclipse/jgit/lib/PersonIdent;

.field private parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

.field private treeId:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 38
    sput-object v0, Lorg/eclipse/jgit/lib/CommitBuilder;->EMPTY_OBJECTID_LIST:[Lorg/eclipse/jgit/lib/ObjectId;

    const-string v0, "tree"

    .line 40
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/CommitBuilder;->htree:[B

    const-string v0, "parent"

    .line 42
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/CommitBuilder;->hparent:[B

    const-string v0, "author"

    .line 44
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/CommitBuilder;->hauthor:[B

    const-string v0, "committer"

    .line 46
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/CommitBuilder;->hcommitter:[B

    const-string v0, "gpgsig"

    .line 48
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/CommitBuilder;->hgpgsig:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectBuilder;-><init>()V

    .line 60
    sget-object v0, Lorg/eclipse/jgit/lib/CommitBuilder;->EMPTY_OBJECTID_LIST:[Lorg/eclipse/jgit/lib/ObjectId;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method


# virtual methods
.method public addParentId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 6

    .line 187
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    array-length v1, v0

    if-nez v1, :cond_9

    .line 188
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_1e

    .line 190
    :cond_9
    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 191
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 192
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    array-length v0, v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    aput-object p1, v1, v0

    .line 193
    iput-object v1, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    :goto_1e
    return-void
.end method

.method public build()[B
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 212
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 213
    new-instance v1, Ljava/io/OutputStreamWriter;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getEncoding()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    .line 215
    :try_start_e
    sget-object v2, Lorg/eclipse/jgit/lib/CommitBuilder;->htree:[B

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/16 v2, 0x20

    .line 216
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 217
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo(Ljava/io/OutputStream;)V

    const/16 v3, 0xa

    .line 218
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 220
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getParentIds()[Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_2a
    if-lt v6, v5, :cond_96

    .line 227
    sget-object v4, Lorg/eclipse/jgit/lib/CommitBuilder;->hauthor:[B

    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 228
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 229
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/PersonIdent;->toExternalString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 230
    invoke-virtual {v1}, Ljava/io/OutputStreamWriter;->flush()V

    .line 231
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 233
    sget-object v4, Lorg/eclipse/jgit/lib/CommitBuilder;->hcommitter:[B

    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 234
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 235
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getCommitter()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/PersonIdent;->toExternalString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 236
    invoke-virtual {v1}, Ljava/io/OutputStreamWriter;->flush()V

    .line 237
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 239
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getGpgSignature()Lorg/eclipse/jgit/lib/GpgSignature;

    move-result-object v4

    if-eqz v4, :cond_77

    .line 241
    sget-object v5, Lorg/eclipse/jgit/lib/CommitBuilder;->hgpgsig:[B

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 242
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 243
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/GpgSignature;->toExternalString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    invoke-static {v2, v0, v4}, Lorg/eclipse/jgit/lib/CommitBuilder;->writeMultiLineHeader(Ljava/lang/String;Ljava/io/OutputStream;Z)V

    .line 245
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 248
    :cond_77
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getEncoding()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-static {v2, v0}, Lorg/eclipse/jgit/lib/CommitBuilder;->writeEncoding(Ljava/nio/charset/Charset;Ljava/io/OutputStream;)V

    .line 250
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 252
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_91

    .line 253
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 254
    invoke-virtual {v1}, Ljava/io/OutputStreamWriter;->flush()V
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_91} :catch_a9

    .line 262
    :cond_91
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    .line 220
    :cond_96
    :try_start_96
    aget-object v7, v4, v6

    .line 221
    sget-object v8, Lorg/eclipse/jgit/lib/CommitBuilder;->hparent:[B

    invoke-virtual {v0, v8}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 222
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 223
    invoke-virtual {v7, v0}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo(Ljava/io/OutputStream;)V

    .line 224
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_a6
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_a6} :catch_a9

    add-int/lit8 v6, v6, 0x1

    goto :goto_2a

    :catch_a9
    move-exception v0

    .line 260
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 89
    invoke-super {p0}, Lorg/eclipse/jgit/lib/ObjectBuilder;->getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    return-object v0
.end method

.method public getCommitter()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public getParentIds()[Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 128
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getTreeId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 69
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->treeId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V
    .registers 2

    .line 100
    invoke-super {p0, p1}, Lorg/eclipse/jgit/lib/ObjectBuilder;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V

    return-void
.end method

.method public setCommitter(Lorg/eclipse/jgit/lib/PersonIdent;)V
    .registers 2

    .line 119
    iput-object p1, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 207
    invoke-static {p1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/CommitBuilder;->setEncoding(Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public setParentId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v1, 0x0

    .line 138
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    aput-object p1, v0, v1

    iput-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method public setParentIds(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            ">;)V"
        }
    .end annotation

    .line 175
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lorg/eclipse/jgit/lib/ObjectId;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v0, 0x0

    .line 176
    :goto_9
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_10

    return-void

    .line 177
    :cond_10
    iget-object v1, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_9
.end method

.method public setParentIds(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 5

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v1, 0x0

    .line 153
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    aput-object p1, v0, v1

    const/4 p1, 0x1

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    aput-object p2, v0, p1

    iput-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method public varargs setParentIds([Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5

    .line 163
    array-length v0, p1

    new-array v0, v0, [Lorg/eclipse/jgit/lib/ObjectId;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v0, 0x0

    .line 164
    :goto_6
    array-length v1, p1

    if-lt v0, v1, :cond_a

    return-void

    .line 165
    :cond_a
    iget-object v1, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    aget-object v2, p1, v0

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_6
.end method

.method public setTreeId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 79
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->treeId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method public toByteArray()[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 275
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->build()[B

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Commit={\ntree "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 287
    iget-object v1, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->treeId:Lorg/eclipse/jgit/lib/ObjectId;

    const-string v2, "NOT_SET"

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v1

    goto :goto_13

    :cond_12
    move-object v1, v2

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    .line 288
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    iget-object v3, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->parentIds:[Lorg/eclipse/jgit/lib/ObjectId;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_1f
    if-lt v5, v4, :cond_98

    const-string v3, "author "

    .line 296
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v3

    if-eqz v3, :cond_35

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/PersonIdent;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_36

    :cond_35
    move-object v3, v2

    :goto_36
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\ncommitter "

    .line 298
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    iget-object v3, p0, Lorg/eclipse/jgit/lib/CommitBuilder;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    if-eqz v3, :cond_47

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/PersonIdent;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_48

    :cond_47
    move-object v3, v2

    :goto_48
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\ngpgSignature "

    .line 302
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getGpgSignature()Lorg/eclipse/jgit/lib/GpgSignature;

    move-result-object v3

    if-eqz v3, :cond_5a

    .line 306
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/GpgSignature;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_5a
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getEncoding()Ljava/nio/charset/Charset;

    move-result-object v2

    .line 311
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v2, v3}, Lorg/eclipse/jgit/util/References;->isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7b

    const-string v3, "encoding "

    .line 312
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 313
    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    :cond_7b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_89

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CommitBuilder;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_8b

    :cond_89
    const-string v1, ""

    :goto_8b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    .line 319
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 290
    :cond_98
    aget-object v6, v3, v5

    const-string v7, "parent "

    .line 291
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1f
.end method
