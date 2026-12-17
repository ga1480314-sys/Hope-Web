###### Class cn.leancloud.upload.QiniuSlicingUploader (cn.leancloud.upload.QiniuSlicingUploader)
.class Lcn/leancloud/upload/QiniuSlicingUploader;
.super Lcn/leancloud/upload/HttpClientUploader;
.source "QiniuSlicingUploader.java"


# static fields
.field private static LOGGER:Lcn/leancloud/LCLogger;


# instance fields
.field private fileKey:Ljava/lang/String;

.field private progressCalculator:Lcn/leancloud/upload/FileUploader$ProgressCalculator;

.field private qiniuAccessor:Lcn/leancloud/upload/QiniuAccessor;

.field private final token:Ljava/lang/String;

.field private uploadChunkSize:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    const-class v0, Lcn/leancloud/upload/QiniuSlicingUploader;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/upload/QiniuSlicingUploader;->LOGGER:Lcn/leancloud/LCLogger;

    return-void
.end method

.method constructor <init>(Lcn/leancloud/LCFile;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/callback/ProgressCallback;)V
    .registers 6

    .line 30
    invoke-direct {p0, p1, p4}, Lcn/leancloud/upload/HttpClientUploader;-><init>(Lcn/leancloud/LCFile;Lcn/leancloud/callback/ProgressCallback;)V

    const/high16 p4, 0x40000

    .line 25
    iput p4, p0, Lcn/leancloud/upload/QiniuSlicingUploader;->uploadChunkSize:I

    const/4 p4, 0x0

    .line 26
    iput-object p4, p0, Lcn/leancloud/upload/QiniuSlicingUploader;->fileKey:Ljava/lang/String;

    .line 31
    iput-object p2, p0, Lcn/leancloud/upload/QiniuSlicingUploader;->token:Ljava/lang/String;

    .line 32
    invoke-virtual {p1}, Lcn/leancloud/LCFile;->getKey()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/upload/QiniuSlicingUploader;->fileKey:Ljava/lang/String;

    .line 33
    new-instance p1, Lcn/leancloud/upload/QiniuAccessor;

    invoke-virtual {p0}, Lcn/leancloud/upload/QiniuSlicingUploader;->getOKHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p4

    iget-object v0, p0, Lcn/leancloud/upload/QiniuSlicingUploader;->fileKey:Ljava/lang/String;

    invoke-direct {p1, p4, p2, v0, p3}, Lcn/leancloud/upload/QiniuAccessor;-><init>(Lokhttp3/OkHttpClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcn/leancloud/upload/QiniuSlicingUploader;->qiniuAccessor:Lcn/leancloud/upload/QiniuAccessor;

    .line 34
    sget-object p1, Lcn/leancloud/upload/QiniuSlicingUploader;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Constructor with token="

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ", key="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcn/leancloud/upload/QiniuSlicingUploader;->fileKey:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ", accessor="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcn/leancloud/upload/QiniuSlicingUploader;->qiniuAccessor:Lcn/leancloud/upload/QiniuAccessor;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public execute()Lcn/leancloud/LCException;
    .registers 26

    move-object/from16 v1, p0

    const-string v0, "begin to upload qiniu. chunkSize="

    .line 44
    iget v2, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->uploadChunkSize:I

    new-array v2, v2, [B

    .line 45
    iget-object v3, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->avFile:Lcn/leancloud/LCFile;

    invoke-virtual {v3}, Lcn/leancloud/LCFile;->getSize()I

    move-result v9

    const/high16 v10, 0x400000

    .line 46
    div-int v3, v9, v10

    rem-int v4, v9, v10

    const/4 v11, 0x0

    if-lez v4, :cond_19

    const/4 v4, 0x1

    goto :goto_1a

    :cond_19
    move v4, v11

    :goto_1a
    add-int v13, v3, v4

    .line 47
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14, v13}, Ljava/util/ArrayList;-><init>(I)V

    .line 49
    new-instance v3, Lcn/leancloud/upload/FileUploader$ProgressCalculator;

    new-instance v4, Lcn/leancloud/upload/QiniuSlicingUploader$1;

    invoke-direct {v4, v1}, Lcn/leancloud/upload/QiniuSlicingUploader$1;-><init>(Lcn/leancloud/upload/QiniuSlicingUploader;)V

    invoke-direct {v3, v13, v4}, Lcn/leancloud/upload/FileUploader$ProgressCalculator;-><init>(ILcn/leancloud/upload/FileUploader$FileUploadProgressCallback;)V

    iput-object v3, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->progressCalculator:Lcn/leancloud/upload/FileUploader$ProgressCalculator;

    .line 56
    :try_start_2d
    iget-object v3, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->avFile:Lcn/leancloud/LCFile;

    invoke-virtual {v3}, Lcn/leancloud/LCFile;->getDataStream()Ljava/io/InputStream;

    move-result-object v8
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_33} :catch_228
    .catchall {:try_start_2d .. :try_end_33} :catchall_224

    const/16 v7, 0x2456

    if-nez v8, :cond_4c

    .line 58
    :try_start_37
    new-instance v0, Lcn/leancloud/LCException;

    const-string v2, "failed to upload file to qiniu bcz current file has not data stream."

    invoke-direct {v0, v7, v2}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_3e} :catch_48
    .catchall {:try_start_37 .. :try_end_3e} :catchall_44

    if-eqz v8, :cond_43

    .line 117
    :try_start_40
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_43} :catch_43

    :catch_43
    :cond_43
    return-object v0

    :catchall_44
    move-exception v0

    move-object v15, v8

    goto/16 :goto_237

    :catch_48
    move-exception v0

    move-object v15, v8

    goto/16 :goto_22b

    .line 61
    :cond_4c
    :try_start_4c
    sget-object v3, Lcn/leancloud/upload/QiniuSlicingUploader;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->uploadChunkSize:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", blockCount="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", is="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_74} :catch_21e
    .catchall {:try_start_4c .. :try_end_74} :catchall_218

    move v0, v11

    :goto_75
    const/4 v6, 0x6

    const-string v5, ") result="

    if-ge v0, v13, :cond_1c7

    mul-int v4, v0, v10

    add-int/lit8 v3, v13, -0x1

    if-ne v0, v3, :cond_83

    sub-int v3, v9, v4

    goto :goto_84

    :cond_83
    move v3, v10

    .line 70
    :goto_84
    :try_start_84
    iget v7, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->uploadChunkSize:I

    div-int v17, v3, v7

    rem-int v7, v3, v7

    if-lez v7, :cond_8e

    const/4 v7, 0x1

    goto :goto_8f

    :cond_8e
    move v7, v11

    :goto_8f
    add-int v7, v17, v7

    move v10, v11

    const/16 v18, 0x0

    :goto_94
    if-ge v10, v7, :cond_16c

    .line 73
    iget v12, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->uploadChunkSize:I

    mul-int v19, v10, v12

    add-int/lit8 v15, v7, -0x1

    if-ne v10, v15, :cond_a0

    sub-int v12, v3, v19

    :cond_a0
    add-int/lit8 v15, v12, 0x0

    .line 78
    invoke-virtual {v8, v2, v11, v15}, Ljava/io/InputStream;->read([BII)I

    move-result v15
    :try_end_a6
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_a6} :catch_21e
    .catchall {:try_start_84 .. :try_end_a6} :catchall_218

    add-int/lit8 v19, v15, 0x0

    move/from16 v11, v19

    :goto_aa
    if-lez v15, :cond_b6

    if-ge v11, v12, :cond_b6

    sub-int v15, v12, v11

    .line 81
    :try_start_b0
    invoke-virtual {v8, v2, v11, v15}, Ljava/io/InputStream;->read([BII)I

    move-result v15
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_b0 .. :try_end_b4} :catch_48
    .catchall {:try_start_b0 .. :try_end_b4} :catchall_44

    add-int/2addr v11, v15

    goto :goto_aa

    :cond_b6
    const-string v11, ", curChunkSize="

    if-nez v10, :cond_fe

    .line 87
    :try_start_ba
    iget-object v15, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->qiniuAccessor:Lcn/leancloud/upload/QiniuAccessor;

    invoke-virtual {v15, v3, v12, v2, v6}, Lcn/leancloud/upload/QiniuAccessor;->createBlockInQiniu(II[BI)Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;

    move-result-object v15

    .line 88
    sget-object v6, Lcn/leancloud/upload/QiniuSlicingUploader;->LOGGER:Lcn/leancloud/LCLogger;

    move/from16 v21, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v22, v7

    const-string v7, "createBlockInQiniu(curBlockSize="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V
    :try_end_ec
    .catch Ljava/lang/Exception; {:try_start_ba .. :try_end_ec} :catch_48
    .catchall {:try_start_ba .. :try_end_ec} :catchall_44

    move-object/from16 v20, v2

    move/from16 v23, v3

    move-object v6, v5

    move-object/from16 v18, v15

    move/from16 v2, v21

    move/from16 v16, v22

    move-object/from16 v22, v8

    move/from16 v21, v13

    const/16 v13, 0x2456

    goto :goto_15a

    :cond_fe
    move/from16 v21, v4

    move/from16 v22, v7

    .line 92
    :try_start_102
    iget-object v4, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->qiniuAccessor:Lcn/leancloud/upload/QiniuAccessor;
    :try_end_104
    .catch Ljava/lang/Exception; {:try_start_102 .. :try_end_104} :catch_21e
    .catchall {:try_start_102 .. :try_end_104} :catchall_218

    const/4 v15, 0x6

    move/from16 v23, v3

    move-object v3, v4

    move/from16 v7, v21

    move-object/from16 v4, v18

    move-object v6, v5

    move v5, v7

    move-object/from16 v24, v6

    move-object v6, v2

    move-object/from16 v20, v2

    move v2, v7

    move/from16 v21, v13

    move/from16 v16, v22

    const/16 v13, 0x2456

    move v7, v12

    move-object/from16 v22, v8

    move v8, v15

    :try_start_11e
    invoke-virtual/range {v3 .. v8}, Lcn/leancloud/upload/QiniuAccessor;->putFileBlocksToQiniu(Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;I[BII)Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;

    move-result-object v3

    .line 93
    sget-object v4, Lcn/leancloud/upload/QiniuSlicingUploader;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "putFileBlocksToQiniu(lastRes="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v15, v18

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", curBlockOffset="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v6, v24

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    move-object/from16 v18, v3

    :goto_15a
    add-int/lit8 v10, v10, 0x1

    move v4, v2

    move-object v5, v6

    move/from16 v7, v16

    move-object/from16 v2, v20

    move/from16 v13, v21

    move-object/from16 v8, v22

    move/from16 v3, v23

    const/4 v6, 0x6

    const/4 v11, 0x0

    goto/16 :goto_94

    :cond_16c
    move-object/from16 v20, v2

    move-object/from16 v22, v8

    move/from16 v21, v13

    move-object/from16 v15, v18

    const/16 v13, 0x2456

    if-eqz v15, :cond_1ba

    .line 99
    invoke-virtual {v15}, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->getCtx()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v14, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object v2, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->progressCalculator:Lcn/leancloud/upload/FileUploader$ProgressCalculator;

    const/16 v3, 0x64

    invoke-virtual {v2, v0, v3}, Lcn/leancloud/upload/FileUploader$ProgressCalculator;->publishProgress(II)V

    .line 101
    sget-object v2, Lcn/leancloud/upload/QiniuSlicingUploader;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "finished to upload block("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "), ctx="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v15}, Lcn/leancloud/upload/QiniuAccessor$QiniuBlockResponseData;->getCtx()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    move v7, v13

    move-object/from16 v2, v20

    move/from16 v13, v21

    move-object/from16 v8, v22

    const/high16 v10, 0x400000

    const/4 v11, 0x0

    goto/16 :goto_75

    .line 104
    :cond_1ba
    new-instance v0, Lcn/leancloud/LCException;

    const-string v2, "failed to upload file to qiniu."

    invoke-direct {v0, v13, v2}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V
    :try_end_1c1
    .catch Ljava/lang/Exception; {:try_start_11e .. :try_end_1c1} :catch_216
    .catchall {:try_start_11e .. :try_end_1c1} :catchall_214

    if-eqz v22, :cond_1c6

    .line 117
    :try_start_1c3
    invoke-virtual/range {v22 .. v22}, Ljava/io/InputStream;->close()V
    :try_end_1c6
    .catch Ljava/lang/Exception; {:try_start_1c3 .. :try_end_1c6} :catch_1c6

    :catch_1c6
    :cond_1c6
    return-object v0

    :cond_1c7
    move-object v6, v5

    move-object/from16 v22, v8

    .line 107
    :try_start_1ca
    iget-object v0, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->qiniuAccessor:Lcn/leancloud/upload/QiniuAccessor;

    const/4 v2, 0x6

    invoke-virtual {v0, v9, v14, v2}, Lcn/leancloud/upload/QiniuAccessor;->makeFile(ILjava/util/List;I)Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;

    move-result-object v0

    .line 108
    sget-object v2, Lcn/leancloud/upload/QiniuSlicingUploader;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "makeFile(fileSize="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    if-eqz v0, :cond_205

    .line 109
    iget-object v0, v0, Lcn/leancloud/upload/QiniuAccessor$QiniuMKFileResponseData;->key:Ljava/lang/String;

    iget-object v2, v1, Lcn/leancloud/upload/QiniuSlicingUploader;->fileKey:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1fb
    .catch Ljava/lang/Exception; {:try_start_1ca .. :try_end_1fb} :catch_216
    .catchall {:try_start_1ca .. :try_end_1fb} :catchall_214

    if-nez v0, :cond_1fe

    goto :goto_205

    :cond_1fe
    if-eqz v22, :cond_203

    .line 117
    :try_start_200
    invoke-virtual/range {v22 .. v22}, Ljava/io/InputStream;->close()V
    :try_end_203
    .catch Ljava/lang/Exception; {:try_start_200 .. :try_end_203} :catch_203

    :catch_203
    :cond_203
    const/4 v2, 0x0

    return-object v2

    .line 110
    :cond_205
    :goto_205
    :try_start_205
    new-instance v0, Lcn/leancloud/LCException;

    const-string/jumbo v2, "upload file failure"

    const/4 v3, -0x1

    invoke-direct {v0, v3, v2}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V
    :try_end_20e
    .catch Ljava/lang/Exception; {:try_start_205 .. :try_end_20e} :catch_216
    .catchall {:try_start_205 .. :try_end_20e} :catchall_214

    if-eqz v22, :cond_213

    .line 117
    :try_start_210
    invoke-virtual/range {v22 .. v22}, Ljava/io/InputStream;->close()V
    :try_end_213
    .catch Ljava/lang/Exception; {:try_start_210 .. :try_end_213} :catch_213

    :catch_213
    :cond_213
    return-object v0

    :catchall_214
    move-exception v0

    goto :goto_21b

    :catch_216
    move-exception v0

    goto :goto_221

    :catchall_218
    move-exception v0

    move-object/from16 v22, v8

    :goto_21b
    move-object/from16 v15, v22

    goto :goto_237

    :catch_21e
    move-exception v0

    move-object/from16 v22, v8

    :goto_221
    move-object/from16 v15, v22

    goto :goto_22b

    :catchall_224
    move-exception v0

    const/4 v2, 0x0

    move-object v15, v2

    goto :goto_237

    :catch_228
    move-exception v0

    const/4 v2, 0x0

    move-object v15, v2

    .line 113
    :goto_22b
    :try_start_22b
    new-instance v2, Lcn/leancloud/LCException;

    invoke-direct {v2, v0}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V
    :try_end_230
    .catchall {:try_start_22b .. :try_end_230} :catchall_236

    if-eqz v15, :cond_235

    .line 117
    :try_start_232
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_235
    .catch Ljava/lang/Exception; {:try_start_232 .. :try_end_235} :catch_235

    :catch_235
    :cond_235
    return-object v2

    :catchall_236
    move-exception v0

    :goto_237
    if-eqz v15, :cond_23c

    :try_start_239
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_23c
    .catch Ljava/lang/Exception; {:try_start_239 .. :try_end_23c} :catch_23c

    .line 122
    :catch_23c
    :cond_23c
    throw v0
.end method

###### Class cn.leancloud.upload.QiniuSlicingUploader.AnonymousClass1 (cn.leancloud.upload.QiniuSlicingUploader$1)
.class Lcn/leancloud/upload/QiniuSlicingUploader$1;
.super Ljava/lang/Object;
.source "QiniuSlicingUploader.java"

# interfaces
.implements Lcn/leancloud/upload/FileUploader$FileUploadProgressCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/upload/QiniuSlicingUploader;->execute()Lcn/leancloud/LCException;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/upload/QiniuSlicingUploader;


# direct methods
.method constructor <init>(Lcn/leancloud/upload/QiniuSlicingUploader;)V
    .registers 2

    .line 49
    iput-object p1, p0, Lcn/leancloud/upload/QiniuSlicingUploader$1;->this$0:Lcn/leancloud/upload/QiniuSlicingUploader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(I)V
    .registers 3

    .line 51
    iget-object v0, p0, Lcn/leancloud/upload/QiniuSlicingUploader$1;->this$0:Lcn/leancloud/upload/QiniuSlicingUploader;

    invoke-virtual {v0, p1}, Lcn/leancloud/upload/QiniuSlicingUploader;->publishProgress(I)V

    return-void
.end method
