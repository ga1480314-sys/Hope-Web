###### Class org.eclipse.jgit.lib.RebaseTodoFile (org.eclipse.jgit.lib.RebaseTodoFile)
.class public Lorg/eclipse/jgit/lib/RebaseTodoFile;
.super Ljava/lang/Object;
.source "RebaseTodoFile.java"


# instance fields
.field private repo:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lorg/eclipse/jgit/lib/RebaseTodoFile;->repo:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

.method private static nextParsableToken([BII)I
    .registers 5

    :goto_0
    if-gt p1, p2, :cond_14

    .line 137
    aget-byte v0, p0, p1

    const/16 v1, 0x20

    if-eq v0, v1, :cond_11

    const/16 v1, 0x9

    if-eq v0, v1, :cond_11

    const/16 v1, 0xd

    if-eq v0, v1, :cond_11

    goto :goto_14

    :cond_11
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_14
    :goto_14
    if-le p1, p2, :cond_18

    const/4 p0, -0x1

    return p0

    :cond_18
    return p1
.end method

.method private static parseComments([BILjava/util/List;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/RebaseTodoLine;",
            ">;I)V"
        }
    .end annotation

    add-int/lit8 v0, p3, 0x1

    .line 99
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 p1, p1, 0x1

    const/4 v1, 0x0

    .line 103
    :try_start_9
    invoke-static {p0, p1, p3}, Lorg/eclipse/jgit/lib/RebaseTodoFile;->nextParsableToken([BII)I

    move-result p1

    const/4 v2, -0x1

    if-eq p1, v2, :cond_1e

    .line 106
    invoke-static {p0, p1, p3}, Lorg/eclipse/jgit/lib/RebaseTodoFile;->parseLine([BII)Lorg/eclipse/jgit/lib/RebaseTodoLine;

    move-result-object v1

    if-eqz v1, :cond_1e

    .line 110
    sget-object p0, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v1, p0}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->setAction(Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;)V

    .line 112
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->setComment(Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_1e} :catch_35
    .catchall {:try_start_9 .. :try_end_1e} :catchall_29

    :cond_1e
    if-nez v1, :cond_25

    .line 120
    new-instance v1, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/lib/RebaseTodoLine;-><init>(Ljava/lang/String;)V

    .line 121
    :cond_25
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    :catchall_29
    move-exception p0

    if-nez v1, :cond_31

    .line 120
    new-instance v1, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/lib/RebaseTodoLine;-><init>(Ljava/lang/String;)V

    .line 121
    :cond_31
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    throw p0

    .line 120
    :catch_35
    new-instance p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/RebaseTodoLine;-><init>(Ljava/lang/String;)V

    .line 121
    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3d
    return-void
.end method

.method private static parseLine([BII)Lorg/eclipse/jgit/lib/RebaseTodoLine;
    .registers 11

    const/16 v0, 0x20

    .line 149
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->next([BIC)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v4, v2

    move-object v5, v4

    :goto_a
    const/4 v6, 0x3

    const/4 v7, 0x2

    if-ge v3, v6, :cond_5b

    if-le v1, p2, :cond_11

    goto :goto_5b

    :cond_11
    const/4 v6, 0x1

    if-eqz v3, :cond_46

    if-eq v3, v6, :cond_24

    if-eq v3, v7, :cond_19

    goto :goto_58

    .line 175
    :cond_19
    new-instance v0, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    add-int/2addr p2, v6

    .line 176
    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p0

    .line 175
    invoke-direct {v0, v4, v5, p0}, Lorg/eclipse/jgit/lib/RebaseTodoLine;-><init>(Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/lang/String;)V

    return-object v0

    .line 162
    :cond_24
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->next([BIC)I

    move-result v1

    add-int/lit8 v5, p2, 0x1

    if-le v1, v5, :cond_37

    .line 165
    new-instance v5, Ljava/lang/String;

    sub-int v7, p2, p1

    add-int/2addr v7, v6

    .line 166
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 165
    invoke-direct {v5, p0, p1, v7, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    goto :goto_41

    .line 168
    :cond_37
    new-instance v5, Ljava/lang/String;

    sub-int v7, v1, p1

    sub-int/2addr v7, v6

    .line 169
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 168
    invoke-direct {v5, p0, p1, v7, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 172
    :goto_41
    invoke-static {v5}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v5

    goto :goto_57

    .line 154
    :cond_46
    new-instance v4, Ljava/lang/String;

    sub-int v7, v1, p1

    sub-int/2addr v7, v6

    .line 155
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 154
    invoke-direct {v4, p0, p1, v7, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 157
    invoke-static {v4}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->parse(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v4

    if-nez v4, :cond_57

    return-object v2

    :cond_57
    :goto_57
    move p1, v1

    :goto_58
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_5b
    :goto_5b
    if-ne v3, v7, :cond_65

    .line 181
    new-instance p0, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    const-string p1, ""

    invoke-direct {p0, v4, v5, p1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;-><init>(Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/lang/String;)V

    return-object p0

    :cond_65
    return-object v2
.end method


# virtual methods
.method public readRebaseTodo(Ljava/lang/String;Z)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/RebaseTodoLine;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/RebaseTodoFile;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object p1

    .line 64
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    const/4 v1, 0x0

    .line 65
    :goto_15
    array-length v2, p1

    if-lt v1, v2, :cond_19

    return-object v0

    .line 67
    :cond_19
    invoke-static {p1, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v2

    add-int/lit8 v3, v2, -0x2

    if-ltz v3, :cond_29

    .line 70
    aget-byte v4, p1, v3

    const/16 v5, 0xd

    if-ne v4, v5, :cond_29

    add-int/lit8 v3, v3, -0x1

    .line 73
    :cond_29
    aget-byte v4, p1, v1

    const/16 v5, 0x23

    if-ne v4, v5, :cond_35

    if-eqz p2, :cond_57

    .line 75
    invoke-static {p1, v1, v0, v3}, Lorg/eclipse/jgit/lib/RebaseTodoFile;->parseComments([BILjava/util/List;I)V

    goto :goto_57

    .line 78
    :cond_35
    invoke-static {p1, v1, v3}, Lorg/eclipse/jgit/lib/RebaseTodoFile;->nextParsableToken([BII)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_4d

    if-eqz p2, :cond_57

    .line 83
    new-instance v4, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    add-int/lit8 v3, v3, 0x1

    invoke-static {p1, v1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Lorg/eclipse/jgit/lib/RebaseTodoLine;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_57

    .line 87
    :cond_4d
    invoke-static {p1, v4, v3}, Lorg/eclipse/jgit/lib/RebaseTodoFile;->parseLine([BII)Lorg/eclipse/jgit/lib/RebaseTodoLine;

    move-result-object v1

    if-nez v1, :cond_54

    goto :goto_57

    .line 90
    :cond_54
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_57
    :goto_57
    move v1, v2

    goto :goto_15
.end method

.method public writeRebaseTodoFile(Ljava/lang/String;Ljava/util/List;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/RebaseTodoLine;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, " "

    const/4 v1, 0x0

    .line 199
    :try_start_3
    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    .line 200
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lorg/eclipse/jgit/lib/RebaseTodoFile;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v5

    invoke-direct {v4, v5, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v3, v4, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 199
    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_85

    .line 201
    :try_start_18
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 202
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_21
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3
    :try_end_25
    .catchall {:try_start_18 .. :try_end_25} :catchall_7f

    if-nez p3, :cond_2b

    .line 216
    :try_start_27
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_85

    return-void

    .line 202
    :cond_2b
    :try_start_2b
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/lib/RebaseTodoLine;

    const/4 v3, 0x0

    .line 203
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 204
    sget-object v3, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->COMMENT:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    iget-object v4, p3, Lorg/eclipse/jgit/lib/RebaseTodoLine;->action:Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    .line 205
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getComment()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6e

    .line 207
    :cond_47
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getAction()Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/RebaseTodoLine$Action;->toToken()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getCommit()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/RebaseTodoLine;->getShortMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_6e
    const/16 p3, 0xa

    .line 213
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 214
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/io/OutputStream;->write([B)V
    :try_end_7e
    .catchall {:try_start_2b .. :try_end_7e} :catchall_7f

    goto :goto_21

    :catchall_7f
    move-exception p1

    move-object v1, p1

    .line 216
    :try_start_81
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    throw v1
    :try_end_85
    .catchall {:try_start_81 .. :try_end_85} :catchall_85

    :catchall_85
    move-exception p1

    if-eqz v1, :cond_8e

    if-eq v1, p1, :cond_8d

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8d
    move-object p1, v1

    :cond_8e
    throw p1
.end method
