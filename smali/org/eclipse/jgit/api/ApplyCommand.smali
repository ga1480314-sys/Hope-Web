###### Class org.eclipse.jgit.api.ApplyCommand (org.eclipse.jgit.api.ApplyCommand)
.class public Lorg/eclipse/jgit/api/ApplyCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "ApplyCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;,
        Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;,
        Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/api/ApplyResult;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$patch$BinaryHunk$Type:[I


# instance fields
.field private in:Ljava/io/InputStream;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I
    .registers 3

    .line 82
    sget-object v0, Lorg/eclipse/jgit/api/ApplyCommand;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->values()[Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/api/ApplyCommand;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$patch$BinaryHunk$Type()[I
    .registers 3

    .line 82
    sget-object v0, Lorg/eclipse/jgit/api/ApplyCommand;->$SWITCH_TABLE$org$eclipse$jgit$patch$BinaryHunk$Type:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->values()[Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->DELTA_DEFLATED:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->LITERAL_DEFLATED:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    sput-object v0, Lorg/eclipse/jgit/api/ApplyCommand;->$SWITCH_TABLE$org$eclipse$jgit$patch$BinaryHunk$Type:[I

    return-object v0
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 92
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method

.method private apply(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCache;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/PatchApplyException;
        }
    .end annotation

    move-object v0, p1

    move-object/from16 v7, p4

    .line 200
    sget-object v1, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    invoke-virtual/range {p5 .. p5}, Lorg/eclipse/jgit/patch/FileHeader;->getPatchType()Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    return-void

    :cond_10
    move-object v9, p0

    move-object/from16 v8, p5

    .line 203
    invoke-direct {p0, v7, v8}, Lorg/eclipse/jgit/api/ApplyCommand;->needsCrLfConversion(Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;)Z

    move-result v5

    const/4 v10, 0x0

    .line 207
    :try_start_18
    new-instance v11, Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-direct {v11, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_16d

    .line 208
    :try_start_1d
    sget-object v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v11, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setOperationType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)V

    .line 209
    new-instance v1, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 210
    invoke-virtual {v11, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v2

    .line 211
    new-instance v3, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    move-object/from16 v4, p3

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v11, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v3

    .line 212
    invoke-virtual {v1, v11, v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    const/4 v1, 0x1

    new-array v3, v1, [Ljava/lang/String;

    const/4 v12, 0x0

    aput-object p2, v3, v12

    .line 214
    invoke-static {v3}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings([Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v3

    .line 215
    new-instance v4, Lorg/eclipse/jgit/treewalk/filter/NotIgnoredFilter;

    invoke-direct {v4, v2}, Lorg/eclipse/jgit/treewalk/filter/NotIgnoredFilter;-><init>(I)V

    .line 213
    invoke-static {v3, v4}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v3

    invoke-virtual {v11, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 216
    invoke-virtual {v11, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 217
    invoke-virtual {v11}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v1

    if-eqz v1, :cond_e6

    if-eqz v5, :cond_5d

    .line 221
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    goto :goto_63

    .line 222
    :cond_5d
    sget-object v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v11, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v1

    :goto_63
    const-string v3, "smudge"

    .line 223
    invoke-virtual {v11, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFilterCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 225
    new-instance v13, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    invoke-direct {v13, v1, v3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    .line 227
    const-class v1, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    .line 226
    invoke-virtual {v11, v2, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    if-eqz v1, :cond_e6

    .line 229
    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->GIT_BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    invoke-virtual/range {p5 .. p5}, Lorg/eclipse/jgit/patch/FileHeader;->getPatchType()Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9e

    .line 231
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda1;

    invoke-direct {v6, v1}, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/treewalk/FileTreeIterator;)V

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v12

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object v7, v12

    move-object v8, v13

    .line 230
    invoke-direct/range {v1 .. v8}, Lorg/eclipse/jgit/api/ApplyCommand;->applyBinary(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    goto :goto_cf

    :cond_9e
    const-string v1, "clean"

    .line 234
    invoke-virtual {v11, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFilterCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_a4
    .catchall {:try_start_1d .. :try_end_a4} :catchall_167

    .line 240
    :try_start_a4
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    .line 239
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/api/ApplyCommand;->filterClean(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/io/InputStream;ZLjava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_b1
    .catchall {:try_start_a4 .. :try_end_b1} :catchall_db

    .line 241
    :try_start_b1
    new-instance v4, Lorg/eclipse/jgit/diff/RawText;

    .line 242
    invoke-static {v1, v12}, Lorg/eclipse/jgit/util/IO;->readWholeStream(Ljava/io/InputStream;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    .line 241
    invoke-direct {v4, v2}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V
    :try_end_be
    .catchall {:try_start_b1 .. :try_end_be} :catchall_d3

    if-eqz v1, :cond_c3

    .line 243
    :try_start_c0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_db

    :cond_c3
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object v7, v13

    .line 244
    :try_start_cc
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/api/ApplyCommand;->applyText(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/diff/RawText;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    :try_end_cf
    .catchall {:try_start_cc .. :try_end_cf} :catchall_167

    .line 249
    :goto_cf
    :try_start_cf
    invoke-virtual {v11}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_d2
    .catchall {:try_start_cf .. :try_end_d2} :catchall_16d

    return-void

    :catchall_d3
    move-exception v0

    move-object v10, v0

    if-eqz v1, :cond_da

    .line 243
    :try_start_d7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_da
    throw v10
    :try_end_db
    .catchall {:try_start_d7 .. :try_end_db} :catchall_db

    :catchall_db
    move-exception v0

    if-eqz v10, :cond_e4

    if-eq v10, v0, :cond_e5

    :try_start_e0
    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_e5

    :cond_e4
    move-object v10, v0

    :cond_e5
    :goto_e5
    throw v10
    :try_end_e6
    .catchall {:try_start_e0 .. :try_end_e6} :catchall_167

    .line 249
    :cond_e6
    :try_start_e6
    invoke-virtual {v11}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_e9
    .catchall {:try_start_e6 .. :try_end_e9} :catchall_16d

    .line 253
    sget-object v1, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->GIT_BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    invoke-virtual/range {p5 .. p5}, Lorg/eclipse/jgit/patch/FileHeader;->getPatchType()Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_110

    .line 254
    new-instance v11, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-direct {v11, v1, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    .line 255
    new-instance v6, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda2;

    invoke-direct {v6, v7}, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda2;-><init>(Ljava/io/File;)V

    const/4 v10, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object v7, v10

    move-object v8, v11

    invoke-direct/range {v1 .. v8}, Lorg/eclipse/jgit/api/ApplyCommand;->applyBinary(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    goto :goto_166

    :cond_110
    if-eqz v5, :cond_14c

    .line 260
    :try_start_112
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v2, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    .line 259
    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->wrapInputStream(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_11d
    .catchall {:try_start_112 .. :try_end_11d} :catchall_141

    .line 261
    :try_start_11d
    new-instance v2, Lorg/eclipse/jgit/diff/RawText;

    invoke-static {v1, v12}, Lorg/eclipse/jgit/util/IO;->readWholeStream(Ljava/io/InputStream;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V
    :try_end_12a
    .catchall {:try_start_11d .. :try_end_12a} :catchall_139

    if-eqz v1, :cond_12f

    .line 262
    :try_start_12c
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_12f
    .catchall {:try_start_12c .. :try_end_12f} :catchall_141

    .line 263
    :cond_12f
    new-instance v1, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    sget-object v3, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-direct {v1, v3, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    move-object v10, v1

    move-object v4, v2

    goto :goto_15a

    :catchall_139
    move-exception v0

    move-object v10, v0

    if-eqz v1, :cond_140

    .line 262
    :try_start_13d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_140
    throw v10
    :try_end_141
    .catchall {:try_start_13d .. :try_end_141} :catchall_141

    :catchall_141
    move-exception v0

    if-eqz v10, :cond_14a

    if-eq v10, v0, :cond_14b

    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_14b

    :cond_14a
    move-object v10, v0

    :cond_14b
    :goto_14b
    throw v10

    .line 265
    :cond_14c
    new-instance v1, Lorg/eclipse/jgit/diff/RawText;

    invoke-direct {v1, v7}, Lorg/eclipse/jgit/diff/RawText;-><init>(Ljava/io/File;)V

    .line 266
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    sget-object v3, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-direct {v2, v3, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    move-object v4, v1

    move-object v10, v2

    :goto_15a
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object v7, v10

    .line 268
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/api/ApplyCommand;->applyText(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/diff/RawText;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    :goto_166
    return-void

    :catchall_167
    move-exception v0

    move-object v10, v0

    .line 249
    :try_start_169
    invoke-virtual {v11}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v10
    :try_end_16d
    .catchall {:try_start_169 .. :try_end_16d} :catchall_16d

    :catchall_16d
    move-exception v0

    if-eqz v10, :cond_176

    if-eq v10, v0, :cond_177

    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_177

    :cond_176
    move-object v10, v0

    :cond_177
    :goto_177
    throw v10
.end method

.method private applyBinary(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/PatchApplyException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p0

    .line 462
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/patch/FileHeader;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->isComplete()Z

    move-result v0

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v0, :cond_204

    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/patch/FileHeader;->getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->isComplete()Z

    move-result v0

    if-eqz v0, :cond_204

    .line 466
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/patch/FileHeader;->getForwardBinaryHunk()Lorg/eclipse/jgit/patch/BinaryHunk;

    move-result-object v0

    .line 469
    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/BinaryHunk;->getBuffer()[B

    move-result-object v1

    .line 470
    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/BinaryHunk;->getStartOffset()I

    move-result v2

    .line 469
    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v10

    .line 471
    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/BinaryHunk;->getEndOffset()I

    move-result v1

    sub-int v11, v1, v10

    .line 472
    invoke-static {}, Lorg/eclipse/jgit/util/sha1/SHA1;->newInstance()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v12

    .line 474
    new-instance v13, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;

    const/4 v14, 0x0

    invoke-direct {v13, v14}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;-><init>(Ljava/io/File;)V

    .line 476
    :try_start_38
    invoke-static {}, Lorg/eclipse/jgit/api/ApplyCommand;->$SWITCH_TABLE$org$eclipse$jgit$patch$BinaryHunk$Type()[I

    move-result-object v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/BinaryHunk;->getType()Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->ordinal()I

    move-result v2

    aget v1, v1, v2
    :try_end_46
    .catchall {:try_start_38 .. :try_end_46} :catchall_1ff

    if-eq v1, v9, :cond_135

    const/4 v2, 0x2

    if-eq v1, v2, :cond_4d

    goto/16 :goto_1b4

    .line 508
    :cond_4d
    :try_start_4d
    invoke-interface/range {p5 .. p5}, Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;->load()Ljava/io/InputStream;

    move-result-object v1
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_12a

    .line 509
    :try_start_51
    invoke-static {v1, v8}, Lorg/eclipse/jgit/util/IO;->readWholeStream(Ljava/io/InputStream;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2
    :try_end_59
    .catchall {:try_start_51 .. :try_end_59} :catchall_122

    if-eqz v1, :cond_5e

    .line 510
    :try_start_5b
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_12a

    .line 512
    :cond_5e
    :try_start_5e
    new-instance v15, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;

    .line 514
    new-instance v1, Ljava/util/zip/InflaterInputStream;

    new-instance v3, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;

    .line 515
    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/BinaryHunk;->getBuffer()[B

    move-result-object v0

    invoke-direct {v4, v0, v10, v11}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;-><init>(Ljava/io/InputStream;)V

    .line 514
    invoke-direct {v1, v3}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 512
    invoke-direct {v15, v2, v1}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;-><init>([BLjava/io/InputStream;)V
    :try_end_76
    .catchall {:try_start_5e .. :try_end_76} :catchall_117

    .line 517
    :try_start_76
    invoke-virtual {v15}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->getExpectedResultSize()J

    move-result-wide v0

    .line 518
    invoke-direct {v7, v12, v0, v1}, Lorg/eclipse/jgit/api/ApplyCommand;->initHash(Lorg/eclipse/jgit/util/sha1/SHA1;J)V
    :try_end_7d
    .catchall {:try_start_76 .. :try_end_7d} :catchall_111

    .line 520
    :try_start_7d
    new-instance v10, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;

    invoke-direct {v10, v12, v15}, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;-><init>(Lorg/eclipse/jgit/util/sha1/SHA1;Ljava/io/InputStream;)V
    :try_end_82
    .catchall {:try_start_7d .. :try_end_82} :catchall_f7

    .line 523
    :try_start_82
    new-instance v4, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;

    new-instance v2, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda4;

    invoke-direct {v2, v10}, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda4;-><init>(Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;)V

    invoke-direct {v4, v2, v0, v1}, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;-><init>(Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;J)V

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p7

    move-object v6, v13

    .line 522
    invoke-static/range {v1 .. v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getContent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Ljava/io/OutputStream;)V

    .line 525
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/patch/FileHeader;->getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 526
    invoke-virtual {v12}, Lorg/eclipse/jgit/util/sha1/SHA1;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0
    :try_end_a7
    .catchall {:try_start_82 .. :try_end_a7} :catchall_f1

    if-eqz v0, :cond_dd

    .line 531
    :try_start_a9
    invoke-virtual {v10}, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;->close()V
    :try_end_ac
    .catchall {:try_start_a9 .. :try_end_ac} :catchall_f7

    :try_start_ac
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_af
    .catchall {:try_start_ac .. :try_end_af} :catchall_100

    .line 532
    :try_start_af
    invoke-virtual {v15}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->close()V
    :try_end_b2
    .catchall {:try_start_af .. :try_end_b2} :catchall_117

    .line 533
    :try_start_b2
    invoke-virtual {v13}, Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_b6
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_d2

    .line 534
    :try_start_b6
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    new-array v2, v9, [Ljava/nio/file/CopyOption;

    .line 535
    sget-object v3, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v3, v2, v8

    .line 534
    invoke-static {v1, v0, v2}, Ljava/nio/file/Files;->copy(Ljava/io/InputStream;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)J
    :try_end_c3
    .catchall {:try_start_b6 .. :try_end_c3} :catchall_ca

    if-eqz v1, :cond_1b4

    .line 536
    :try_start_c5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto/16 :goto_1b4

    :catchall_ca
    move-exception v0

    move-object v14, v0

    if-eqz v1, :cond_d1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_d1
    throw v14
    :try_end_d2
    .catchall {:try_start_c5 .. :try_end_d2} :catchall_d2

    :catchall_d2
    move-exception v0

    if-eqz v14, :cond_db

    if-eq v14, v0, :cond_dc

    :try_start_d7
    invoke-virtual {v14, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_dc

    :cond_db
    move-object v14, v0

    :cond_dc
    :goto_dc
    throw v14
    :try_end_dd
    .catchall {:try_start_d7 .. :try_end_dd} :catchall_1ff

    .line 527
    :cond_dd
    :try_start_dd
    new-instance v0, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 528
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->applyBinaryResultOidWrong:Ljava/lang/String;

    new-array v2, v9, [Ljava/lang/Object;

    aput-object p2, v2, v8

    .line 527
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f1
    .catchall {:try_start_dd .. :try_end_f1} :catchall_f1

    :catchall_f1
    move-exception v0

    move-object v14, v0

    .line 531
    :try_start_f3
    invoke-virtual {v10}, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;->close()V

    throw v14
    :try_end_f7
    .catchall {:try_start_f3 .. :try_end_f7} :catchall_f7

    :catchall_f7
    move-exception v0

    if-eqz v14, :cond_102

    if-eq v14, v0, :cond_103

    :try_start_fc
    invoke-virtual {v14, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_103

    :catchall_100
    move-exception v0

    goto :goto_107

    :cond_102
    move-object v14, v0

    :cond_103
    :goto_103
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    throw v14
    :try_end_107
    .catchall {:try_start_fc .. :try_end_107} :catchall_100

    :goto_107
    if-eqz v14, :cond_10f

    if-eq v14, v0, :cond_110

    :try_start_10b
    invoke-virtual {v14, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_110

    :cond_10f
    move-object v14, v0

    :cond_110
    :goto_110
    throw v14
    :try_end_111
    .catchall {:try_start_10b .. :try_end_111} :catchall_111

    :catchall_111
    move-exception v0

    move-object v14, v0

    .line 532
    :try_start_113
    invoke-virtual {v15}, Lorg/eclipse/jgit/util/io/BinaryDeltaInputStream;->close()V

    throw v14
    :try_end_117
    .catchall {:try_start_113 .. :try_end_117} :catchall_117

    :catchall_117
    move-exception v0

    if-eqz v14, :cond_120

    if-eq v14, v0, :cond_121

    :try_start_11c
    invoke-virtual {v14, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_121

    :cond_120
    move-object v14, v0

    :cond_121
    :goto_121
    throw v14
    :try_end_122
    .catchall {:try_start_11c .. :try_end_122} :catchall_1ff

    :catchall_122
    move-exception v0

    move-object v14, v0

    if-eqz v1, :cond_129

    .line 510
    :try_start_126
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_129
    throw v14
    :try_end_12a
    .catchall {:try_start_126 .. :try_end_12a} :catchall_12a

    :catchall_12a
    move-exception v0

    if-eqz v14, :cond_133

    if-eq v14, v0, :cond_134

    :try_start_12f
    invoke-virtual {v14, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_134

    :cond_133
    move-object v14, v0

    :cond_134
    :goto_134
    throw v14

    .line 480
    :cond_135
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/patch/FileHeader;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/patch/FileHeader;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v4

    move-object/from16 v1, p0

    move-object/from16 v3, p6

    move-object/from16 v5, p3

    move-object/from16 v6, p2

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/api/ApplyCommand;->checkOid(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Ljava/io/File;Ljava/lang/String;)V

    .line 482
    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/BinaryHunk;->getSize()I

    move-result v1

    int-to-long v1, v1

    invoke-direct {v7, v12, v1, v2}, Lorg/eclipse/jgit/api/ApplyCommand;->initHash(Lorg/eclipse/jgit/util/sha1/SHA1;J)V
    :try_end_154
    .catchall {:try_start_12f .. :try_end_154} :catchall_1ff

    .line 484
    :try_start_154
    new-instance v15, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;

    .line 485
    new-instance v1, Ljava/util/zip/InflaterInputStream;

    .line 486
    new-instance v2, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;

    .line 487
    new-instance v3, Ljava/io/ByteArrayInputStream;

    .line 488
    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/BinaryHunk;->getBuffer()[B

    move-result-object v4

    .line 487
    invoke-direct {v3, v4, v10, v11}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 486
    invoke-direct {v2, v3}, Lorg/eclipse/jgit/util/io/BinaryHunkInputStream;-><init>(Ljava/io/InputStream;)V

    .line 485
    invoke-direct {v1, v2}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 484
    invoke-direct {v15, v12, v1}, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;-><init>(Lorg/eclipse/jgit/util/sha1/SHA1;Ljava/io/InputStream;)V
    :try_end_16c
    .catchall {:try_start_154 .. :try_end_16c} :catchall_1e5

    .line 491
    :try_start_16c
    new-instance v4, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;

    new-instance v1, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda3;

    invoke-direct {v1, v15}, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda3;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/BinaryHunk;->getSize()I

    move-result v0

    int-to-long v2, v0

    invoke-direct {v4, v1, v2, v3}, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;-><init>(Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;J)V

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p7

    move-object v6, v13

    .line 490
    invoke-static/range {v1 .. v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getContent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Ljava/io/OutputStream;)V

    .line 493
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/patch/FileHeader;->getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v12}, Lorg/eclipse/jgit/util/sha1/SHA1;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0
    :try_end_196
    .catchall {:try_start_16c .. :try_end_196} :catchall_1df

    if-eqz v0, :cond_1cb

    .line 498
    :try_start_198
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_19b
    .catchall {:try_start_198 .. :try_end_19b} :catchall_1e5

    :try_start_19b
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_19e
    .catchall {:try_start_19b .. :try_end_19e} :catchall_1ee

    .line 499
    :try_start_19e
    invoke-virtual {v13}, Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1a2
    .catchall {:try_start_19e .. :try_end_1a2} :catchall_1c0

    .line 500
    :try_start_1a2
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    new-array v2, v9, [Ljava/nio/file/CopyOption;

    .line 501
    sget-object v3, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v3, v2, v8

    .line 500
    invoke-static {v1, v0, v2}, Ljava/nio/file/Files;->copy(Ljava/io/InputStream;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)J
    :try_end_1af
    .catchall {:try_start_1a2 .. :try_end_1af} :catchall_1b8

    if-eqz v1, :cond_1b4

    .line 502
    :try_start_1b1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1b4
    .catchall {:try_start_1b1 .. :try_end_1b4} :catchall_1c0

    .line 542
    :cond_1b4
    :goto_1b4
    invoke-virtual {v13}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    return-void

    :catchall_1b8
    move-exception v0

    move-object v14, v0

    if-eqz v1, :cond_1bf

    .line 502
    :try_start_1bc
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_1bf
    throw v14
    :try_end_1c0
    .catchall {:try_start_1bc .. :try_end_1c0} :catchall_1c0

    :catchall_1c0
    move-exception v0

    if-eqz v14, :cond_1c9

    if-eq v14, v0, :cond_1ca

    :try_start_1c5
    invoke-virtual {v14, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1ca

    :cond_1c9
    move-object v14, v0

    :cond_1ca
    :goto_1ca
    throw v14
    :try_end_1cb
    .catchall {:try_start_1c5 .. :try_end_1cb} :catchall_1ff

    .line 494
    :cond_1cb
    :try_start_1cb
    new-instance v0, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 495
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->applyBinaryResultOidWrong:Ljava/lang/String;

    new-array v2, v9, [Ljava/lang/Object;

    aput-object p2, v2, v8

    .line 494
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1df
    .catchall {:try_start_1cb .. :try_end_1df} :catchall_1df

    :catchall_1df
    move-exception v0

    move-object v14, v0

    .line 498
    :try_start_1e1
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    throw v14
    :try_end_1e5
    .catchall {:try_start_1e1 .. :try_end_1e5} :catchall_1e5

    :catchall_1e5
    move-exception v0

    if-eqz v14, :cond_1f0

    if-eq v14, v0, :cond_1f1

    :try_start_1ea
    invoke-virtual {v14, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1f1

    :catchall_1ee
    move-exception v0

    goto :goto_1f5

    :cond_1f0
    move-object v14, v0

    :cond_1f1
    :goto_1f1
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    throw v14
    :try_end_1f5
    .catchall {:try_start_1ea .. :try_end_1f5} :catchall_1ee

    :goto_1f5
    if-eqz v14, :cond_1fd

    if-eq v14, v0, :cond_1fe

    :try_start_1f9
    invoke-virtual {v14, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1fe

    :cond_1fd
    move-object v14, v0

    :cond_1fe
    :goto_1fe
    throw v14
    :try_end_1ff
    .catchall {:try_start_1f9 .. :try_end_1ff} :catchall_1ff

    :catchall_1ff
    move-exception v0

    .line 542
    invoke-virtual {v13}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    .line 543
    throw v0

    .line 463
    :cond_204
    new-instance v0, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 464
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->applyBinaryOidTooShort:Ljava/lang/String;

    new-array v2, v9, [Ljava/lang/Object;

    aput-object p2, v2, v8

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 463
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private applyText(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/diff/RawText;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/PatchApplyException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p4

    .line 549
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    move v4, v3

    .line 550
    :goto_f
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v5

    if-lt v4, v5, :cond_259

    .line 553
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 557
    invoke-virtual/range {p5 .. p5}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, -0x1

    move v7, v3

    move v8, v7

    :goto_25
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x1

    if-nez v9, :cond_2f

    :goto_2c
    move-object/from16 v14, p5

    goto :goto_84

    :cond_2f
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/patch/HunkHeader;

    .line 560
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewStartLine()I

    move-result v11

    if-le v11, v6, :cond_244

    .line 564
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewStartLine()I

    move-result v6

    .line 566
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getEndOffset()I

    move-result v11

    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getStartOffset()I

    move-result v12

    sub-int/2addr v11, v12

    new-array v12, v11, [B

    .line 567
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getBuffer()[B

    move-result-object v13

    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getStartOffset()I

    move-result v14

    invoke-static {v13, v14, v12, v3, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 569
    new-instance v11, Lorg/eclipse/jgit/diff/RawText;

    invoke-direct {v11, v12}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    .line 571
    new-instance v12, Ljava/util/ArrayList;

    invoke-virtual {v11}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    move v13, v3

    .line 572
    :goto_64
    invoke-virtual {v11}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v14

    if-lt v13, v14, :cond_236

    .line 576
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewStartLine()I

    move-result v11

    if-nez v11, :cond_148

    .line 578
    invoke-virtual/range {p5 .. p5}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v10, :cond_134

    .line 579
    invoke-direct {v1, v12, v4, v3}, Lorg/eclipse/jgit/api/ApplyCommand;->canApplyAt(Ljava/util/List;Ljava/util/List;I)Z

    move-result v5

    if-eqz v5, :cond_134

    .line 580
    invoke-interface {v4}, Ljava/util/List;->clear()V

    goto :goto_2c

    .line 664
    :goto_84
    invoke-direct {v1, v14}, Lorg/eclipse/jgit/api/ApplyCommand;->isNoNewlineAtEndOfFile(Lorg/eclipse/jgit/patch/FileHeader;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_8e

    .line 665
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 667
    :cond_8e
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/diff/RawText;->isMissingNewlineAtEnd()Z

    move-result v5

    if-nez v5, :cond_97

    .line 668
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 670
    :cond_97
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9e

    return-void

    .line 674
    :cond_9e
    new-instance v2, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;

    invoke-direct {v2, v6}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;-><init>(Ljava/io/File;)V

    .line 677
    :try_start_a3
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 678
    :cond_a7
    :goto_a7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_ae

    goto :goto_b6

    .line 679
    :cond_ae
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;
    :try_end_b4
    .catchall {:try_start_a3 .. :try_end_b4} :catchall_11e

    if-nez v5, :cond_103

    .line 689
    :goto_b6
    :try_start_b6
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_b9
    .catchall {:try_start_b6 .. :try_end_b9} :catchall_124

    .line 690
    :try_start_b9
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_be
    .catchall {:try_start_b9 .. :try_end_be} :catchall_f8

    .line 692
    :try_start_be
    new-instance v5, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;

    new-instance v7, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda0;

    invoke-direct {v7, v2}, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/util/TemporaryBuffer;)V

    .line 693
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v8

    .line 692
    invoke-direct {v5, v7, v8, v9}, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;-><init>(Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;J)V

    const/16 v19, 0x0

    move-object/from16 v15, p1

    move-object/from16 v16, p2

    move-object/from16 v17, p6

    move-object/from16 v18, v5

    move-object/from16 v20, v4

    .line 691
    invoke-static/range {v15 .. v20}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getContent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Ljava/io/OutputStream;)V
    :try_end_db
    .catchall {:try_start_be .. :try_end_db} :catchall_f2

    .line 695
    :try_start_db
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_de
    .catchall {:try_start_db .. :try_end_de} :catchall_f8

    .line 697
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    .line 699
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v2

    .line 700
    invoke-virtual/range {p5 .. p5}, Lorg/eclipse/jgit/patch/FileHeader;->getNewMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v4

    sget-object v5, Lorg/eclipse/jgit/lib/FileMode;->EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v4, v5, :cond_ee

    move v3, v10

    .line 699
    :cond_ee
    invoke-virtual {v2, v0, v3}, Lorg/eclipse/jgit/util/FS;->setExecute(Ljava/io/File;Z)Z

    return-void

    :catchall_f2
    move-exception v0

    move-object v6, v0

    .line 695
    :try_start_f4
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    throw v6
    :try_end_f8
    .catchall {:try_start_f4 .. :try_end_f8} :catchall_f8

    :catchall_f8
    move-exception v0

    if-eqz v6, :cond_101

    if-eq v6, v0, :cond_102

    :try_start_fd
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_102

    :cond_101
    move-object v6, v0

    :cond_102
    :goto_102
    throw v6
    :try_end_103
    .catchall {:try_start_fd .. :try_end_103} :catchall_12f

    .line 684
    :cond_103
    :try_start_103
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v7

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v8

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    invoke-virtual {v2, v7, v8, v5}, Ljava/io/OutputStream;->write([BII)V

    .line 685
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a7

    const/16 v5, 0xa

    .line 686
    invoke-virtual {v2, v5}, Ljava/io/OutputStream;->write(I)V
    :try_end_11d
    .catchall {:try_start_103 .. :try_end_11d} :catchall_11e

    goto :goto_a7

    :catchall_11e
    move-exception v0

    move-object v6, v0

    .line 689
    :try_start_120
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    throw v6
    :try_end_124
    .catchall {:try_start_120 .. :try_end_124} :catchall_124

    :catchall_124
    move-exception v0

    if-eqz v6, :cond_12d

    if-eq v6, v0, :cond_12e

    :try_start_129
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_12e

    :cond_12d
    move-object v6, v0

    :cond_12e
    :goto_12e
    throw v6
    :try_end_12f
    .catchall {:try_start_129 .. :try_end_12f} :catchall_12f

    :catchall_12f
    move-exception v0

    .line 697
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    .line 698
    throw v0

    .line 583
    :cond_134
    new-instance v0, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 584
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->patchApplyException:Ljava/lang/String;

    new-array v4, v10, [Ljava/lang/Object;

    aput-object v9, v4, v3

    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 583
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_148
    move-object/from16 v14, p5

    .line 588
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewStartLine()I

    move-result v11

    sub-int/2addr v11, v10

    add-int/2addr v11, v7

    if-ge v11, v8, :cond_15b

    if-gez v7, :cond_15b

    .line 591
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewStartLine()I

    move-result v7

    add-int/lit8 v11, v7, -0x1

    move v7, v3

    :cond_15b
    if-lt v11, v8, :cond_220

    .line 599
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getLinesContext()I

    move-result v13

    .line 600
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getOldImage()Lorg/eclipse/jgit/patch/HunkHeader$OldImage;

    move-result-object v15

    invoke-virtual {v15}, Lorg/eclipse/jgit/patch/HunkHeader$OldImage;->getLinesDeleted()I

    move-result v15

    add-int/2addr v13, v15

    if-gt v13, v10, :cond_183

    .line 605
    invoke-direct {v1, v12, v4, v11}, Lorg/eclipse/jgit/api/ApplyCommand;->canApplyAt(Ljava/util/List;Ljava/util/List;I)Z

    move-result v13

    if-nez v13, :cond_1b6

    if-eqz v7, :cond_1b6

    .line 607
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewStartLine()I

    move-result v7

    add-int/lit8 v11, v7, -0x1

    if-lt v11, v8, :cond_1b5

    .line 609
    invoke-direct {v1, v12, v4, v11}, Lorg/eclipse/jgit/api/ApplyCommand;->canApplyAt(Ljava/util/List;Ljava/util/List;I)Z

    move-result v7

    if-eqz v7, :cond_1b5

    goto :goto_1b0

    :cond_183
    sub-int v8, v11, v8

    move v15, v3

    :goto_186
    if-le v15, v8, :cond_189

    goto :goto_193

    :cond_189
    sub-int v3, v11, v15

    .line 614
    invoke-direct {v1, v12, v4, v3}, Lorg/eclipse/jgit/api/ApplyCommand;->canApplyAt(Ljava/util/List;Ljava/util/List;I)Z

    move-result v17

    if-eqz v17, :cond_218

    move v11, v3

    move v3, v10

    :goto_193
    if-nez v3, :cond_1b5

    .line 622
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewStartLine()I

    move-result v8

    sub-int/2addr v8, v10

    add-int/2addr v7, v8

    .line 623
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v7

    sub-int/2addr v8, v13

    move v11, v10

    :goto_1a2
    if-le v11, v8, :cond_1a7

    move v13, v3

    move v11, v7

    goto :goto_1b6

    :cond_1a7
    add-int v13, v7, v11

    .line 625
    invoke-direct {v1, v12, v4, v13}, Lorg/eclipse/jgit/api/ApplyCommand;->canApplyAt(Ljava/util/List;Ljava/util/List;I)Z

    move-result v15

    if-eqz v15, :cond_1b2

    move v11, v13

    :goto_1b0
    move v13, v10

    goto :goto_1b6

    :cond_1b2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1a2

    :cond_1b5
    move v13, v3

    :cond_1b6
    :goto_1b6
    if-eqz v13, :cond_202

    .line 639
    invoke-virtual {v9}, Lorg/eclipse/jgit/patch/HunkHeader;->getNewStartLine()I

    move-result v3

    sub-int v3, v11, v3

    add-int/lit8 v7, v3, 0x1

    .line 640
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v3

    move v9, v10

    move v8, v11

    :goto_1c6
    if-lt v9, v3, :cond_1cb

    const/4 v3, 0x0

    goto/16 :goto_25

    .line 642
    :cond_1cb
    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/nio/ByteBuffer;

    .line 643
    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v13

    if-nez v13, :cond_1da

    :cond_1d7
    add-int/lit8 v8, v8, 0x1

    goto :goto_1ff

    .line 648
    :cond_1da
    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v13

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->position()I

    move-result v15

    aget-byte v13, v13, v15

    const/16 v15, 0x20

    if-eq v13, v15, :cond_1d7

    const/16 v15, 0x2b

    if-eq v13, v15, :cond_1f5

    const/16 v11, 0x2d

    if-eq v13, v11, :cond_1f1

    goto :goto_1ff

    .line 653
    :cond_1f1
    invoke-interface {v4, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_1ff

    :cond_1f5
    add-int/lit8 v13, v8, 0x1

    .line 656
    invoke-direct {v1, v11, v10}, Lorg/eclipse/jgit/api/ApplyCommand;->slice(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v11

    invoke-interface {v4, v8, v11}, Ljava/util/List;->add(ILjava/lang/Object;)V

    move v8, v13

    :goto_1ff
    add-int/lit8 v9, v9, 0x1

    goto :goto_1c6

    .line 634
    :cond_202
    new-instance v0, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 635
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->patchApplyException:Ljava/lang/String;

    new-array v3, v10, [Ljava/lang/Object;

    const/16 v16, 0x0

    aput-object v9, v3, v16

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 634
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_218
    const/16 v16, 0x0

    add-int/lit8 v15, v15, 0x1

    move/from16 v3, v16

    goto/16 :goto_186

    :cond_220
    move/from16 v16, v3

    .line 595
    new-instance v0, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 596
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->patchApplyException:Ljava/lang/String;

    new-array v3, v10, [Ljava/lang/Object;

    aput-object v9, v3, v16

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 595
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_236
    move-object/from16 v14, p5

    .line 573
    invoke-virtual {v11, v13}, Lorg/eclipse/jgit/diff/RawText;->getRawString(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    const/4 v3, 0x0

    goto/16 :goto_64

    .line 561
    :cond_244
    new-instance v0, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 562
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->patchApplyException:Ljava/lang/String;

    new-array v3, v10, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v9, v3, v5

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 561
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_259
    move-object/from16 v14, p5

    move v5, v3

    move-object/from16 v3, p3

    .line 551
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/diff/RawText;->getRawString(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    move v3, v5

    goto/16 :goto_f
.end method

.method private canApplyAt(Ljava/util/List;Ljava/util/List;I)Z
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;I)Z"
        }
    .end annotation

    .line 705
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 706
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    move v3, v2

    :goto_a
    if-lt v3, v0, :cond_d

    return v2

    .line 709
    :cond_d
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    .line 710
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_2d

    if-ge p3, v1, :cond_2c

    .line 712
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v4

    if-eqz v4, :cond_29

    goto :goto_2c

    :cond_29
    add-int/lit8 p3, p3, 0x1

    goto :goto_53

    :cond_2c
    :goto_2c
    return v6

    .line 718
    :cond_2d
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v5

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    aget-byte v5, v5, v7

    const/16 v7, 0x20

    if-eq v5, v7, :cond_40

    const/16 v7, 0x2d

    if-eq v5, v7, :cond_40

    goto :goto_53

    :cond_40
    if-ge p3, v1, :cond_56

    .line 722
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    invoke-direct {p0, v4, v2}, Lorg/eclipse/jgit/api/ApplyCommand;->slice(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_29

    goto :goto_56

    :goto_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_56
    :goto_56
    return v6
.end method

.method private checkOid(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Ljava/io/File;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/PatchApplyException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_23

    .line 437
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p4

    if-nez p4, :cond_49

    .line 438
    sget-object v2, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v2, p3}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_49

    .line 439
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_49

    .line 442
    sget-object p1, Lorg/eclipse/jgit/lib/Constants;->EMPTY_BLOB_ID:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p4

    goto :goto_49

    .line 445
    :cond_23
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p2

    if-eqz p2, :cond_41

    .line 447
    invoke-virtual {p4}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3f

    invoke-virtual {p4}, Ljava/io/File;->length()J

    move-result-wide p1

    const-wide/16 p3, 0x0

    cmp-long p1, p1, p3

    if-eqz p1, :cond_3f

    move p4, v0

    goto :goto_49

    :cond_3f
    move p4, v1

    goto :goto_49

    .line 449
    :cond_41
    invoke-direct {p0, p4}, Lorg/eclipse/jgit/api/ApplyCommand;->hash(Ljava/io/File;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p4

    :cond_49
    :goto_49
    if-eqz p4, :cond_4c

    return-void

    .line 453
    :cond_4c
    new-instance p1, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 454
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->applyBinaryBaseOidWrong:Ljava/lang/String;

    new-array p3, v1, [Ljava/lang/Object;

    aput-object p5, p3, v0

    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 453
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private filterClean(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/io/InputStream;ZLjava/lang/String;)Ljava/io/InputStream;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p4, :cond_8

    .line 322
    sget-object p4, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    .line 321
    invoke-static {p3, p4}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->wrapInputStream(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;)Ljava/io/InputStream;

    move-result-object p3

    .line 324
    :cond_8
    invoke-static {p5}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_f

    return-object p3

    .line 327
    :cond_f
    invoke-static {p5}, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->isRegistered(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_2b

    .line 328
    new-instance p4, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;

    const/4 p2, 0x0

    invoke-direct {p4, p2}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;-><init>(Ljava/io/File;)V

    .line 329
    invoke-static {p5, p1, p3, p4}, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->createFilterCommand(Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/eclipse/jgit/attributes/FilterCommand;

    move-result-object p3

    .line 331
    :cond_1f
    invoke-virtual {p3}, Lorg/eclipse/jgit/attributes/FilterCommand;->run()I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_1f

    .line 334
    invoke-virtual {p4}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->openInputStreamWithAutoDestroy()Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 336
    :cond_2b
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object p3

    const/4 p4, 0x0

    new-array p4, p4, [Ljava/lang/String;

    .line 337
    invoke-virtual {p3, p5, p4}, Lorg/eclipse/jgit/util/FS;->runInShell(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object p4

    .line 339
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 340
    invoke-virtual {p4}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v0

    .line 341
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v1, "GIT_DIR"

    .line 340
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    :try_start_4e
    iget-object p1, p0, Lorg/eclipse/jgit/api/ApplyCommand;->in:Ljava/io/InputStream;

    invoke-virtual {p3, p4, p1}, Lorg/eclipse/jgit/util/FS;->execute(Ljava/lang/ProcessBuilder;Ljava/io/InputStream;)Lorg/eclipse/jgit/util/FS$ExecutionResult;

    move-result-object p1
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_54} :catch_89
    .catch Ljava/lang/InterruptedException; {:try_start_4e .. :try_end_54} :catch_87

    .line 349
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getRc()I

    move-result v1

    if-nez v1, :cond_63

    .line 355
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getStdout()Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStreamWithAutoDestroy()Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 351
    :cond_63
    new-instance p3, Ljava/io/IOException;

    new-instance p4, Lorg/eclipse/jgit/api/errors/FilterFailedException;

    .line 352
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getStdout()Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object v0

    const/16 v2, 0x1000

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray(I)[B

    move-result-object v4

    .line 353
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getStderr()Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object p1

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray(I)[B

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object v5

    move-object v0, p4

    move-object v2, p5

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/api/errors/FilterFailedException;-><init>(ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;)V

    .line 351
    invoke-direct {p3, p4}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    :catch_87
    move-exception p1

    goto :goto_8a

    :catch_89
    move-exception p1

    .line 346
    :goto_8a
    new-instance p3, Ljava/io/IOException;

    .line 347
    new-instance p4, Lorg/eclipse/jgit/api/errors/FilterFailedException;

    invoke-direct {p4, p1, p5, p2}, Lorg/eclipse/jgit/api/errors/FilterFailedException;-><init>(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    invoke-direct {p3, p4}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p3
.end method

.method private getFile(Ljava/lang/String;Z)Ljava/io/File;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/PatchApplyException;
        }
    .end annotation

    .line 184
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ApplyCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p2, :cond_31

    const/4 p1, 0x1

    .line 187
    :try_start_10
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    .line 188
    invoke-static {p2, p1}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;Z)V

    .line 189
    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->createNewFile(Ljava/io/File;)V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_1a} :catch_1b

    goto :goto_31

    :catch_1b
    move-exception p2

    .line 191
    new-instance v1, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 192
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->createNewFileFailed:Ljava/lang/String;

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, p1, v3

    .line 191
    invoke-static {v2, p1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p2}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_31
    :goto_31
    return-object v0
.end method

.method private static hasCrLf(Lorg/eclipse/jgit/patch/FileHeader;)Z
    .registers 8

    .line 286
    sget-object v0, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->GIT_BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getPatchType()Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    return v1

    .line 289
    :cond_e
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1d

    return v1

    :cond_1d
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/patch/HunkHeader;

    .line 290
    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/HunkHeader;->getBuffer()[B

    move-result-object v2

    .line 291
    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/HunkHeader;->getEndOffset()I

    move-result v3

    .line 292
    invoke-virtual {v0}, Lorg/eclipse/jgit/patch/HunkHeader;->getStartOffset()I

    move-result v0

    :goto_2f
    if-lt v0, v3, :cond_32

    goto :goto_16

    .line 294
    :cond_32
    invoke-static {v2, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v4

    if-le v4, v3, :cond_39

    move v4, v3

    :cond_39
    if-gt v4, v0, :cond_3c

    goto :goto_16

    :cond_3c
    sub-int v5, v4, v0

    const/4 v6, 0x1

    if-le v5, v6, :cond_57

    .line 302
    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    int-to-char v0, v0

    const/16 v5, 0x20

    if-eq v0, v5, :cond_4e

    const/16 v5, 0x2d

    if-ne v0, v5, :cond_57

    :cond_4e
    add-int/lit8 v0, v4, -0x2

    .line 305
    aget-byte v0, v2, v0

    const/16 v5, 0xd

    if-ne v0, v5, :cond_57

    return v6

    :cond_57
    move v0, v4

    goto :goto_2f
.end method

.method private hash(Ljava/io/File;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 420
    invoke-static {}, Lorg/eclipse/jgit/util/sha1/SHA1;->newInstance()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    .line 421
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/api/ApplyCommand;->initHash(Lorg/eclipse/jgit/util/sha1/SHA1;J)V

    const/4 v1, 0x0

    .line 422
    :try_start_c
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_2e

    const/16 p1, 0x2000

    :try_start_13
    new-array p1, p1, [B

    .line 425
    :goto_15
    invoke-virtual {v2, p1}, Ljava/io/InputStream;->read([B)I

    move-result v3
    :try_end_19
    .catchall {:try_start_13 .. :try_end_19} :catchall_28

    if-gez v3, :cond_23

    .line 428
    :try_start_1b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_2e

    .line 429
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    :cond_23
    const/4 v4, 0x0

    .line 426
    :try_start_24
    invoke-virtual {v0, p1, v4, v3}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_15

    :catchall_28
    move-exception p1

    move-object v1, p1

    .line 428
    :try_start_2a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    throw v1
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_2e

    :catchall_2e
    move-exception p1

    if-eqz v1, :cond_37

    if-eq v1, p1, :cond_36

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_36
    move-object p1, v1

    :cond_37
    throw p1
.end method

.method private initHash(Lorg/eclipse/jgit/util/sha1/SHA1;J)V
    .registers 5

    const/4 v0, 0x3

    .line 413
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodedTypeString(I)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/16 v0, 0x20

    .line 414
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 415
    invoke-static {p2, p3}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/4 p2, 0x0

    .line 416
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    return-void
.end method

.method private isNoNewlineAtEndOfFile(Lorg/eclipse/jgit/patch/FileHeader;)Z
    .registers 6

    .line 740
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_46

    .line 741
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_46

    .line 744
    :cond_e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/patch/HunkHeader;

    .line 745
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/HunkHeader;->getEndOffset()I

    move-result v1

    .line 746
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/HunkHeader;->getStartOffset()I

    move-result v2

    sub-int/2addr v1, v2

    .line 745
    new-array v2, v1, [B

    .line 747
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/HunkHeader;->getBuffer()[B

    move-result-object v3

    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/HunkHeader;->getStartOffset()I

    move-result p1

    invoke-static {v3, p1, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 749
    new-instance p1, Lorg/eclipse/jgit/diff/RawText;

    invoke-direct {p1, v2}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    .line 750
    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/diff/RawText;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\ No newline at end of file"

    .line 751
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_46
    :goto_46
    return v0
.end method

.method static synthetic lambda$1(Ljava/io/File;)Ljava/io/InputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method static synthetic lambda$2(Ljava/io/InputStream;)Ljava/io/InputStream;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-object p0
.end method

.method static synthetic lambda$3(Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;)Ljava/io/InputStream;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-object p0
.end method

.method private needsCrLfConversion(Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    sget-object v0, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->GIT_BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    invoke-virtual {p2}, Lorg/eclipse/jgit/patch/FileHeader;->getPatchType()Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    return v1

    .line 277
    :cond_e
    invoke-static {p2}, Lorg/eclipse/jgit/api/ApplyCommand;->hasCrLf(Lorg/eclipse/jgit/patch/FileHeader;)Z

    move-result p2

    if-nez p2, :cond_31

    const/4 p2, 0x0

    .line 278
    :try_start_15
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_27

    .line 279
    :try_start_1a
    invoke-static {v0}, Lorg/eclipse/jgit/diff/RawText;->isCrLfText(Ljava/io/InputStream;)Z

    move-result p1
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_22

    .line 280
    :try_start_1e
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return p1

    :catchall_22
    move-exception p2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    throw p2
    :try_end_27
    .catchall {:try_start_1e .. :try_end_27} :catchall_27

    :catchall_27
    move-exception p1

    if-eqz p2, :cond_30

    if-eq p2, p1, :cond_2f

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2f
    move-object p1, p2

    :cond_30
    throw p1

    :cond_31
    return v1
.end method

.method private slice(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;
    .registers 4

    .line 735
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, p2

    .line 736
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p1

    sub-int/2addr p1, v0

    invoke-static {p2, v0, p1}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ApplyCommand;->call()Lorg/eclipse/jgit/api/ApplyResult;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/api/ApplyResult;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/PatchFormatException;,
            Lorg/eclipse/jgit/api/errors/PatchApplyException;
        }
    .end annotation

    .line 120
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ApplyCommand;->checkCallable()V

    const/4 v0, 0x0

    .line 121
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/ApplyCommand;->setCallable(Z)V

    .line 122
    new-instance v1, Lorg/eclipse/jgit/api/ApplyResult;

    invoke-direct {v1}, Lorg/eclipse/jgit/api/ApplyResult;-><init>()V

    const/4 v2, 0x1

    .line 124
    :try_start_d
    new-instance v3, Lorg/eclipse/jgit/patch/Patch;

    invoke-direct {v3}, Lorg/eclipse/jgit/patch/Patch;-><init>()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_12} :catch_136

    .line 126
    :try_start_12
    iget-object v4, p0, Lorg/eclipse/jgit/api/ApplyCommand;->in:Ljava/io/InputStream;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/patch/Patch;->parse(Ljava/io/InputStream;)V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_12f

    .line 128
    :try_start_17
    iget-object v4, p0, Lorg/eclipse/jgit/api/ApplyCommand;->in:Ljava/io/InputStream;

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 130
    invoke-virtual {v3}, Lorg/eclipse/jgit/patch/Patch;->getErrors()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_125

    .line 133
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ApplyCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v4

    .line 134
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v11

    .line 135
    invoke-virtual {v3}, Lorg/eclipse/jgit/patch/Patch;->getFiles()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_36
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_3d

    return-object v1

    :cond_3d
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Lorg/eclipse/jgit/patch/FileHeader;

    .line 136
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v5

    .line 138
    invoke-static {}, Lorg/eclipse/jgit/api/ApplyCommand;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I

    move-result-object v6

    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v5

    aget v5, v6, v5

    if-eq v5, v2, :cond_10c

    const/4 v6, 0x2

    if-eq v5, v6, :cond_f8

    const/4 v7, 0x3

    if-eq v5, v7, :cond_d5

    const/4 v7, 0x4

    if-eq v5, v7, :cond_93

    const/4 v6, 0x5

    if-eq v5, v6, :cond_63

    const/4 v5, 0x0

    goto/16 :goto_120

    .line 167
    :cond_63
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getOldPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v0}, Lorg/eclipse/jgit/api/ApplyCommand;->getFile(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v12

    .line 168
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getNewPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v0}, Lorg/eclipse/jgit/api/ApplyCommand;->getFile(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v9

    .line 169
    invoke-virtual {v9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-static {v5, v2}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;Z)V

    .line 170
    invoke-virtual {v12}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-virtual {v9}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    new-array v7, v0, [Ljava/nio/file/CopyOption;

    invoke-static {v5, v6, v7}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 171
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getOldPath()Ljava/lang/String;

    move-result-object v7

    move-object v5, p0

    move-object v6, v4

    move-object v8, v11

    invoke-direct/range {v5 .. v10}, Lorg/eclipse/jgit/api/ApplyCommand;->apply(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCache;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;)V

    goto/16 :goto_11f

    .line 154
    :cond_93
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getOldPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v0}, Lorg/eclipse/jgit/api/ApplyCommand;->getFile(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v12

    .line 155
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getNewPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v0}, Lorg/eclipse/jgit/api/ApplyCommand;->getFile(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v9
    :try_end_a3
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_a3} :catch_136

    .line 157
    :try_start_a3
    invoke-virtual {v9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-static {v5, v2}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;Z)V

    new-array v5, v2, [Ljava/nio/file/CopyOption;

    .line 159
    sget-object v7, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v7, v5, v0

    .line 158
    invoke-static {v12, v9, v5}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_b3
    .catch Ljava/io/IOException; {:try_start_a3 .. :try_end_b3} :catch_be

    .line 164
    :try_start_b3
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getOldPath()Ljava/lang/String;

    move-result-object v7

    move-object v5, p0

    move-object v6, v4

    move-object v8, v11

    invoke-direct/range {v5 .. v10}, Lorg/eclipse/jgit/api/ApplyCommand;->apply(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCache;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;)V

    goto :goto_11f

    :catch_be
    move-exception v1

    .line 161
    new-instance v3, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 162
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->renameFileFailed:Ljava/lang/String;

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v12, v5, v0

    aput-object v9, v5, v2

    .line 161
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 148
    :cond_d5
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getOldPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v0}, Lorg/eclipse/jgit/api/ApplyCommand;->getFile(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v5

    .line 149
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v6

    if-eqz v6, :cond_e4

    goto :goto_120

    .line 150
    :cond_e4
    new-instance v1, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 151
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotDeleteFile:Ljava/lang/String;

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v5, v4, v0

    .line 150
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 144
    :cond_f8
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getOldPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v0}, Lorg/eclipse/jgit/api/ApplyCommand;->getFile(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v12

    .line 145
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getOldPath()Ljava/lang/String;

    move-result-object v7

    move-object v5, p0

    move-object v6, v4

    move-object v8, v11

    move-object v9, v12

    invoke-direct/range {v5 .. v10}, Lorg/eclipse/jgit/api/ApplyCommand;->apply(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCache;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;)V

    goto :goto_11f

    .line 140
    :cond_10c
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getNewPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v2}, Lorg/eclipse/jgit/api/ApplyCommand;->getFile(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v12

    .line 141
    invoke-virtual {v10}, Lorg/eclipse/jgit/patch/FileHeader;->getNewPath()Ljava/lang/String;

    move-result-object v7

    move-object v5, p0

    move-object v6, v4

    move-object v8, v11

    move-object v9, v12

    invoke-direct/range {v5 .. v10}, Lorg/eclipse/jgit/api/ApplyCommand;->apply(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCache;Ljava/io/File;Lorg/eclipse/jgit/patch/FileHeader;)V

    :goto_11f
    move-object v5, v12

    .line 173
    :goto_120
    invoke-virtual {v1, v5}, Lorg/eclipse/jgit/api/ApplyResult;->addUpdatedFile(Ljava/io/File;)Lorg/eclipse/jgit/api/ApplyResult;

    goto/16 :goto_36

    .line 131
    :cond_125
    new-instance v1, Lorg/eclipse/jgit/api/errors/PatchFormatException;

    invoke-virtual {v3}, Lorg/eclipse/jgit/patch/Patch;->getErrors()Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v3}, Lorg/eclipse/jgit/api/errors/PatchFormatException;-><init>(Ljava/util/List;)V

    throw v1

    :catchall_12f
    move-exception v1

    .line 128
    iget-object v3, p0, Lorg/eclipse/jgit/api/ApplyCommand;->in:Ljava/io/InputStream;

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 129
    throw v1
    :try_end_136
    .catch Ljava/io/IOException; {:try_start_b3 .. :try_end_136} :catch_136

    :catch_136
    move-exception v1

    .line 176
    new-instance v3, Lorg/eclipse/jgit/api/errors/PatchApplyException;

    .line 177
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->patchApplyException:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v0

    .line 176
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0, v1}, Lorg/eclipse/jgit/api/errors/PatchApplyException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public setPatch(Ljava/io/InputStream;)Lorg/eclipse/jgit/api/ApplyCommand;
    .registers 2

    .line 103
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ApplyCommand;->checkCallable()V

    .line 104
    iput-object p1, p0, Lorg/eclipse/jgit/api/ApplyCommand;->in:Ljava/io/InputStream;

    return-object p0
.end method

###### Class org.eclipse.jgit.api.ApplyCommand.SHA1InputStream (org.eclipse.jgit.api.ApplyCommand$SHA1InputStream)
.class Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;
.super Ljava/io/InputStream;
.source "ApplyCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/ApplyCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SHA1InputStream"
.end annotation


# instance fields
.field private final hash:Lorg/eclipse/jgit/util/sha1/SHA1;

.field private final in:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/sha1/SHA1;Ljava/io/InputStream;)V
    .registers 3

    .line 764
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 765
    iput-object p1, p0, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;->hash:Lorg/eclipse/jgit/util/sha1/SHA1;

    .line 766
    iput-object p2, p0, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;->in:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 789
    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 771
    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_e

    .line 773
    iget-object v1, p0, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;->hash:Lorg/eclipse/jgit/util/sha1/SHA1;

    int-to-byte v2, v0

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    :cond_e
    return v0
.end method

.method public read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 780
    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p3

    if-lez p3, :cond_d

    .line 782
    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;->hash:Lorg/eclipse/jgit/util/sha1/SHA1;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    :cond_d
    return p3
.end method

###### Class org.eclipse.jgit.api.ApplyCommand.StreamLoader (org.eclipse.jgit.api.ApplyCommand$StreamLoader)
.class Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;
.super Lorg/eclipse/jgit/lib/ObjectLoader;
.source "ApplyCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/ApplyCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StreamLoader"
.end annotation


# instance fields
.field private data:Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;

.field private size:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;J)V
    .registers 4

    .line 379
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;-><init>()V

    .line 380
    iput-object p1, p0, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;->data:Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;

    .line 381
    iput-wide p2, p0, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;->size:J

    return-void
.end method


# virtual methods
.method public getCachedBytes()[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 401
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>()V

    throw v0
.end method

.method public getSize()J
    .registers 3

    .line 391
    iget-wide v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;->size:J

    return-wide v0
.end method

.method public getType()I
    .registers 2

    const/4 v0, 0x3

    return v0
.end method

.method public isLarge()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public openStream()Lorg/eclipse/jgit/lib/ObjectStream;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 407
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectStream$Filter;

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;->getType()I

    move-result v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;->getSize()J

    move-result-wide v2

    .line 408
    new-instance v4, Ljava/io/BufferedInputStream;

    iget-object v5, p0, Lorg/eclipse/jgit/api/ApplyCommand$StreamLoader;->data:Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;

    invoke-interface {v5}, Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;->load()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 407
    invoke-direct {v0, v1, v2, v3, v4}, Lorg/eclipse/jgit/lib/ObjectStream$Filter;-><init>(IJLjava/io/InputStream;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.api.ApplyCommand.StreamSupplier (org.eclipse.jgit.api.ApplyCommand$StreamSupplier)
.class interface abstract Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;
.super Ljava/lang/Object;
.source "ApplyCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/ApplyCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "StreamSupplier"
.end annotation


# virtual methods
.method public abstract load()Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda0 (org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/util/TemporaryBuffer;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/util/TemporaryBuffer;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/util/TemporaryBuffer;

    return-void
.end method


# virtual methods
.method public final load()Ljava/io/InputStream;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/util/TemporaryBuffer;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda1 (org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/treewalk/FileTreeIterator;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/treewalk/FileTreeIterator;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    return-void
.end method


# virtual methods
.method public final load()Ljava/io/InputStream;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->openEntryStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda2 (org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;


# instance fields
.field public final synthetic f$0:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda2;->f$0:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final load()Ljava/io/InputStream;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda2;->f$0:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/api/ApplyCommand;->lambda$1(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda3 (org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;


# instance fields
.field public final synthetic f$0:Ljava/io/InputStream;


# direct methods
.method public synthetic constructor <init>(Ljava/io/InputStream;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda3;->f$0:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public final load()Ljava/io/InputStream;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda3;->f$0:Ljava/io/InputStream;

    invoke-static {v0}, Lorg/eclipse/jgit/api/ApplyCommand;->lambda$2(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda4 (org.eclipse.jgit.api.ApplyCommand$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/api/ApplyCommand$StreamSupplier;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda4;->f$0:Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;

    return-void
.end method


# virtual methods
.method public final load()Ljava/io/InputStream;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/api/ApplyCommand$$ExternalSyntheticLambda4;->f$0:Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;

    invoke-static {v0}, Lorg/eclipse/jgit/api/ApplyCommand;->lambda$3(Lorg/eclipse/jgit/api/ApplyCommand$SHA1InputStream;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method
