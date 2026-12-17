###### Class org.eclipse.jgit.dircache.DirCacheEntry (org.eclipse.jgit.dircache.DirCacheEntry)
.class public Lorg/eclipse/jgit/dircache/DirCacheEntry;
.super Ljava/lang/Object;
.source "DirCacheEntry.java"


# static fields
.field private static final ASSUME_VALID:I = 0x80

.field private static final EXTENDED:I = 0x40

.field private static final EXTENDED_FLAGS:I = 0x60000000

.field private static final INFO_LEN:I = 0x3e

.field private static final INFO_LEN_EXTENDED:I = 0x40

.field private static final INTENT_TO_ADD:I = 0x20000000

.field private static final NAME_MASK:I = 0xfff

.field private static final P_CTIME:I = 0x0

.field private static final P_FLAGS:I = 0x3c

.field private static final P_FLAGS2:I = 0x3e

.field private static final P_MODE:I = 0x18

.field private static final P_MTIME:I = 0x8

.field private static final P_OBJECTID:I = 0x28

.field private static final P_SIZE:I = 0x24

.field private static final SKIP_WORKTREE:I = 0x40000000

.field public static final STAGE_0:I = 0x0

.field public static final STAGE_1:I = 0x1

.field public static final STAGE_2:I = 0x2

.field public static final STAGE_3:I = 0x3

.field private static final UPDATE_NEEDED:I = 0x1

.field private static final nullpad:[B


# instance fields
.field private inCoreFlags:B

.field private final info:[B

.field private final infoOffset:I

.field final path:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    new-array v0, v0, [B

    .line 49
    sput-object v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->nullpad:[B

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 248
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([BI)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 265
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([BI)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 6

    .line 325
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 326
    iget-object v0, p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    const/16 v0, 0x3e

    new-array v1, v0, [B

    .line 327
    iput-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    const/4 v2, 0x0

    .line 328
    iput v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    .line 329
    iget-object v3, p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget p1, p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    invoke-static {v3, p1, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public constructor <init>([B)V
    .registers 3

    const/4 v0, 0x0

    .line 279
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([BI)V

    return-void
.end method

.method public constructor <init>([BI)V
    .registers 7

    .line 296
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 297
    invoke-static {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->checkPath([B)V

    const/4 v0, 0x0

    if-ltz p2, :cond_29

    const/4 v1, 0x3

    if-lt v1, p2, :cond_29

    const/16 v2, 0x3e

    new-array v2, v2, [B

    .line 303
    iput-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    .line 304
    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    .line 305
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    and-int/2addr p2, v1

    shl-int/lit8 p2, p2, 0xc

    .line 308
    array-length v1, p1

    const/16 v3, 0xfff

    if-ge v1, v3, :cond_21

    .line 309
    array-length p1, p1

    or-int/2addr p1, p2

    goto :goto_23

    :cond_21
    or-int/lit16 p1, p2, 0xfff

    :goto_23
    add-int/lit8 v0, v0, 0x3c

    .line 312
    invoke-static {v2, v0, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt16([BII)V

    return-void

    .line 299
    :cond_29
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 300
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidStageForPath:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 301
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v3, v0

    const/4 p2, 0x1

    invoke-static {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->toString([B)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, p2

    .line 299
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method constructor <init>([BLorg/eclipse/jgit/util/MutableInteger;Ljava/io/InputStream;Ljava/security/MessageDigest;Ljava/time/Instant;Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    .line 121
    iget v0, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    const/16 v1, 0x3e

    .line 123
    invoke-static {p3, p1, v0, v1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 126
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isExtended()Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_45

    add-int/lit8 v1, v0, 0x3e

    .line 128
    invoke-static {p3, p1, v1, v3}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 130
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getExtendedFlags()I

    move-result v1

    const v2, -0x60000001

    and-int/2addr v1, v2

    if-nez v1, :cond_29

    const/16 v1, 0x40

    goto :goto_45

    .line 131
    :cond_29
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    .line 132
    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->DIRCUnrecognizedExtendedFlags:Ljava/lang/String;

    new-array p3, v4, [Ljava/lang/Object;

    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getExtendedFlags()I

    move-result p4

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    aput-object p4, p3, v5

    .line 131
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 136
    :cond_45
    :goto_45
    iget v2, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/2addr v2, v1

    iput v2, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 137
    invoke-virtual {p4, p1, v0, v1}, Ljava/security/MessageDigest;->update([BII)V

    .line 140
    sget-object p1, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_PATHCOMPRESS:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    if-ne p6, p1, :cond_b0

    .line 142
    invoke-virtual {p3}, Ljava/io/InputStream;->read()I

    move-result p1

    int-to-byte p2, p1

    .line 143
    invoke-virtual {p4, p2}, Ljava/security/MessageDigest;->update(B)V

    and-int/lit8 p2, p1, 0x7f

    :goto_5b
    and-int/lit16 p1, p1, 0x80

    if-nez p1, :cond_a0

    if-ltz p2, :cond_68

    if-eqz p7, :cond_b1

    .line 152
    iget-object p1, p7, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p1, p1

    if-le p2, p1, :cond_b1

    :cond_68
    if-nez p7, :cond_82

    .line 154
    new-instance p1, Ljava/io/IOException;

    .line 155
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->DIRCCorruptLengthFirst:Ljava/lang/String;

    new-array p4, v4, [Ljava/lang/Object;

    .line 156
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p4, v5

    .line 154
    invoke-static {p3, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 158
    :cond_82
    new-instance p1, Ljava/io/IOException;

    .line 159
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->DIRCCorruptLength:Ljava/lang/String;

    new-array p4, v3, [Ljava/lang/Object;

    .line 160
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p4, v5

    invoke-virtual {p7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p4, v4

    .line 158
    invoke-static {p3, p4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a0
    add-int/lit8 p2, p2, 0x1

    .line 147
    invoke-virtual {p3}, Ljava/io/InputStream;->read()I

    move-result p1

    int-to-byte v0, p1

    .line 148
    invoke-virtual {p4, v0}, Ljava/security/MessageDigest;->update(B)V

    shl-int/lit8 p2, p2, 0x7

    and-int/lit8 v0, p1, 0x7f

    or-int/2addr p2, v0

    goto :goto_5b

    :cond_b0
    move p2, v5

    .line 163
    :cond_b1
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v0, v0, 0x3c

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/NB;->decodeUInt16([BI)I

    move-result p1

    const/16 v0, 0xfff

    and-int/2addr p1, v0

    if-ge p1, v0, :cond_f5

    .line 166
    new-array v0, p1, [B

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    .line 167
    sget-object v2, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_PATHCOMPRESS:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    if-ne p6, v2, :cond_ed

    if-eqz p7, :cond_ed

    .line 169
    iget-object v2, p7, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    .line 170
    array-length v3, v2

    sub-int/2addr v3, p2

    .line 169
    invoke-static {v2, v5, v0, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 171
    iget-object v2, p7, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length v3, v2

    sub-int/2addr v3, p2

    .line 172
    array-length v2, v2

    sub-int/2addr v2, p2

    sub-int v2, p1, v2

    .line 171
    invoke-static {p3, v0, v3, v2}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 173
    iget-object v2, p7, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length v3, v2

    sub-int/2addr v3, p2

    .line 174
    array-length v2, v2

    sub-int/2addr v2, p2

    sub-int v2, p1, v2

    .line 173
    invoke-virtual {p4, v0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 175
    iget-object p7, p7, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p7, p7

    sub-int/2addr p7, p2

    sub-int/2addr p1, p7

    goto :goto_f3

    .line 177
    :cond_ed
    invoke-static {p3, v0, v5, p1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 178
    invoke-virtual {p4, v0, v5, p1}, Ljava/security/MessageDigest;->update([BII)V

    :goto_f3
    move v4, v5

    goto :goto_141

    .line 180
    :cond_f5
    sget-object p1, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_PATHCOMPRESS:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    if-ne p6, p1, :cond_123

    if-eqz p7, :cond_123

    .line 181
    iget-object p1, p7, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p1, p1

    if-ne p2, p1, :cond_101

    goto :goto_123

    .line 193
    :cond_101
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 194
    iget-object v0, p7, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length v2, v0

    sub-int/2addr v2, p2

    invoke-virtual {p1, v0, v5, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 195
    invoke-direct {p0, p3, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->readNulTerminatedString(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    move-result v0

    .line 196
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    .line 197
    iget-object p7, p7, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p7, p7

    sub-int/2addr p7, p2

    invoke-virtual {p4, p1, p7, v0}, Ljava/security/MessageDigest;->update([BII)V

    .line 199
    invoke-virtual {p4, v5}, Ljava/security/MessageDigest;->update(B)V

    move p1, v0

    goto :goto_141

    .line 182
    :cond_123
    :goto_123
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-array p2, v0, [B

    .line 184
    invoke-static {p3, p2, v5, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 185
    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 186
    invoke-direct {p0, p3, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->readNulTerminatedString(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    .line 187
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    .line 188
    array-length p2, p1

    .line 189
    invoke-virtual {p4, p1, v5, p2}, Ljava/security/MessageDigest;->update([BII)V

    .line 191
    invoke-virtual {p4, v5}, Ljava/security/MessageDigest;->update(B)V

    move p1, p2

    .line 203
    :goto_141
    :try_start_141
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    invoke-static {p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->checkPath([B)V
    :try_end_146
    .catch Lorg/eclipse/jgit/dircache/InvalidPathException; {:try_start_141 .. :try_end_146} :catch_17f

    .line 212
    sget-object p2, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_PATHCOMPRESS:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    if-ne p6, p2, :cond_163

    if-nez v4, :cond_175

    .line 214
    invoke-virtual {p3}, Ljava/io/InputStream;->read()I

    move-result p1

    if-ltz p1, :cond_157

    int-to-byte p1, p1

    .line 218
    invoke-virtual {p4, p1}, Ljava/security/MessageDigest;->update(B)V

    goto :goto_175

    .line 216
    :cond_157
    new-instance p1, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->shortReadOfBlock:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_163
    add-int/2addr v1, p1

    add-int/lit8 p1, v1, 0x8

    and-int/lit8 p1, p1, -0x8

    sub-int/2addr p1, v1

    sub-int/2addr p1, v4

    if-lez p1, :cond_175

    int-to-long p6, p1

    .line 228
    invoke-static {p3, p6, p7}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V

    .line 229
    sget-object p2, Lorg/eclipse/jgit/dircache/DirCacheEntry;->nullpad:[B

    invoke-virtual {p4, p2, v5, p1}, Ljava/security/MessageDigest;->update([BII)V

    .line 232
    :cond_175
    :goto_175
    invoke-virtual {p0, p5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->mightBeRacilyClean(Ljava/time/Instant;)Z

    move-result p1

    if-eqz p1, :cond_17e

    .line 233
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->smudgeRacilyClean()V

    :cond_17e
    return-void

    :catch_17f
    move-exception p1

    .line 206
    new-instance p2, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/InvalidPathException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    .line 207
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/InvalidPathException;->getCause()Ljava/lang/Throwable;

    move-result-object p3

    if-eqz p3, :cond_196

    .line 208
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/InvalidPathException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 209
    :cond_196
    throw p2
.end method

.method private static checkPath([B)V
    .registers 3

    .line 908
    :try_start_0
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/util/SystemReader;->checkPath([B)V
    :try_end_7
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    .line 910
    new-instance v1, Lorg/eclipse/jgit/dircache/InvalidPathException;

    invoke-static {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/dircache/InvalidPathException;-><init>(Ljava/lang/String;)V

    .line 911
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/dircache/InvalidPathException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 912
    throw v1
.end method

.method private decodeTS(I)J
    .registers 7

    .line 874
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/2addr v0, p1

    .line 875
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result p1

    .line 876
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    add-int/lit8 v0, v0, 0x4

    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    const v1, 0xf4240

    div-int/2addr v0, v1

    const-wide/16 v1, 0x3e8

    int-to-long v3, p1

    mul-long/2addr v3, v1

    int-to-long v0, v0

    add-long/2addr v3, v0

    return-wide v3
.end method

.method private decodeTSInstant(I)Ljava/time/Instant;
    .registers 7

    .line 881
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/2addr v0, p1

    .line 882
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result p1

    .line 883
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    add-int/lit8 v0, v0, 0x4

    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    int-to-long v1, p1

    int-to-long v3, v0

    .line 884
    invoke-static {v1, v2, v3, v4}, Ljava/time/Instant;->ofEpochSecond(JJ)Ljava/time/Instant;

    move-result-object p1

    return-object p1
.end method

.method private encodeTS(IJ)V
    .registers 9

    .line 888
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/2addr v0, p1

    .line 889
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    const-wide/16 v1, 0x3e8

    div-long v3, p2, v1

    long-to-int v3, v3

    invoke-static {p1, v0, v3}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 890
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    add-int/lit8 v0, v0, 0x4

    rem-long/2addr p2, v1

    long-to-int p2, p2

    const p3, 0xf4240

    mul-int/2addr p2, p3

    invoke-static {p1, v0, p2}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    return-void
.end method

.method private encodeTS(ILjava/time/Instant;)V
    .registers 6

    .line 894
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/2addr v0, p1

    .line 895
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    invoke-virtual {p2}, Ljava/time/Instant;->getEpochSecond()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 896
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {p2}, Ljava/time/Instant;->getNano()I

    move-result p2

    invoke-static {p1, v0, p2}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    return-void
.end method

.method private getExtendedFlags()I
    .registers 3

    .line 900
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isExtended()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 901
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x3e

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeUInt16([BI)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    return v0

    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method static getMaximumInfoLength(Z)I
    .registers 1

    if-eqz p0, :cond_5

    const/16 p0, 0x40

    goto :goto_7

    :cond_5
    const/16 p0, 0x3e

    :goto_7
    return p0
.end method

.method private readNulTerminatedString(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 336
    :goto_1
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v1

    if-ltz v1, :cond_10

    if-nez v1, :cond_a

    return v0

    .line 343
    :cond_a
    invoke-virtual {p2, v1}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 338
    :cond_10
    new-instance p1, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->shortReadOfBlock:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static toString([B)Ljava/lang/String;
    .registers 2

    .line 917
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/nio/charset/Charset;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public copyMetaData(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 3

    const/4 v0, 0x0

    .line 837
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->copyMetaData(Lorg/eclipse/jgit/dircache/DirCacheEntry;Z)V

    return-void
.end method

.method copyMetaData(Lorg/eclipse/jgit/dircache/DirCacheEntry;Z)V
    .registers 9

    .line 852
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x3c

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeUInt16([BI)I

    move-result v0

    .line 853
    iget-object v1, p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v2, p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v2, v2, 0x3c

    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/NB;->decodeUInt16([BI)I

    move-result v1

    .line 854
    iget-object v2, p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget p1, p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v4, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    const/16 v5, 0x3e

    invoke-static {v2, p1, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    and-int/lit16 p1, v0, 0xfff

    if-eqz p2, :cond_28

    and-int/lit16 p2, v0, 0x3000

    goto :goto_2a

    :cond_28
    and-int/lit16 p2, v1, 0x3000

    .line 862
    :goto_2a
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v2, v2, 0x3c

    or-int/2addr p1, p2

    and-int/lit16 p2, v1, -0x1000

    and-int/lit16 p2, p2, -0x3001

    or-int/2addr p1, p2

    invoke-static {v0, v2, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt16([BII)V

    return-void
.end method

.method public getCreationTime()J
    .registers 3

    const/4 v0, 0x0

    .line 641
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->decodeTS(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getFileMode()Lorg/eclipse/jgit/lib/FileMode;
    .registers 2

    .line 606
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/FileMode;->fromBits(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    return-object v0
.end method

.method public getLastModified()J
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/16 v0, 0x8

    .line 667
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->decodeTS(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLastModifiedInstant()Ljava/time/Instant;
    .registers 2

    const/16 v0, 0x8

    .line 681
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->decodeTSInstant(I)Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method public getLength()I
    .registers 3

    .line 725
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x24

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    return v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3

    .line 758
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idBuffer()[B

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idOffset()I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public getPathString()Ljava/lang/String;
    .registers 2

    .line 800
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    invoke-static {v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->toString([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRawMode()I
    .registers 3

    .line 597
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x18

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    return v0
.end method

.method public getRawPath()[B
    .registers 2

    .line 810
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public getStage()I
    .registers 3

    .line 541
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x3c

    aget-byte v0, v0, v1

    ushr-int/lit8 v0, v0, 0x4

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method final idBuffer()[B
    .registers 2

    .line 477
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    return-object v0
.end method

.method final idOffset()I
    .registers 2

    .line 481
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v0, v0, 0x28

    return v0
.end method

.method public isAssumeValid()Z
    .registers 3

    .line 494
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x3c

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method isExtended()Z
    .registers 3

    .line 870
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x3c

    aget-byte v0, v0, v1

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public isIntentToAdd()Z
    .registers 3

    .line 577
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getExtendedFlags()I

    move-result v0

    const/high16 v1, 0x20000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method public isMerged()Z
    .registers 2

    .line 587
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public isSkipWorkTree()Z
    .registers 3

    .line 568
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getExtendedFlags()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    and-int/2addr v0, v1

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method public final isSmudged()Z
    .registers 4

    .line 472
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v0, v0, 0x28

    .line 473
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLength()I

    move-result v1

    if-nez v1, :cond_16

    sget-object v1, Lorg/eclipse/jgit/lib/Constants;->EMPTY_BLOB_ID:Lorg/eclipse/jgit/lib/ObjectId;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    invoke-virtual {v1, v2, v0}, Lorg/eclipse/jgit/lib/ObjectId;->compareTo([BI)I

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public isUpdateNeeded()Z
    .registers 3

    .line 517
    iget-byte v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->inCoreFlags:B

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    return v1

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public final mightBeRacilyClean(II)Z
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p1

    int-to-long p1, p2

    .line 408
    invoke-static {v0, v1, p1, p2}, Ljava/time/Instant;->ofEpochSecond(JJ)Ljava/time/Instant;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->mightBeRacilyClean(Ljava/time/Instant;)Z

    move-result p1

    return p1
.end method

.method public final mightBeRacilyClean(Ljava/time/Instant;)Z
    .registers 6

    .line 434
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v0, v0, 0x8

    .line 435
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    .line 436
    invoke-virtual {p1}, Ljava/time/Instant;->getEpochSecond()J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, 0x0

    if-ne v2, v1, :cond_22

    .line 437
    invoke-virtual {p1}, Ljava/time/Instant;->getNano()I

    move-result p1

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    add-int/lit8 v0, v0, 0x4

    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    if-gt p1, v0, :cond_22

    const/4 p1, 0x1

    return p1

    :cond_22
    return v3
.end method

.method public setAssumeValid(Z)V
    .registers 4

    if-eqz p1, :cond_10

    .line 506
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v0, v0, 0x3c

    aget-byte v1, p1, v0

    or-int/lit8 v1, v1, -0x80

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    goto :goto_1d

    .line 508
    :cond_10
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v0, v0, 0x3c

    aget-byte v1, p1, v0

    and-int/lit8 v1, v1, 0x7f

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    :goto_1d
    return-void
.end method

.method public setCreationTime(J)V
    .registers 4

    const/4 v0, 0x0

    .line 651
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->encodeTS(IJ)V

    return-void
.end method

.method setFileMode(I)V
    .registers 4

    .line 631
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x18

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    return-void
.end method

.method public setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V
    .registers 6

    .line 621
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v0

    const v1, 0xf000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1c

    const/16 v1, 0x4000

    if-eq v0, v1, :cond_1c

    .line 627
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x18

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result p1

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    return-void

    .line 624
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 625
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidModeForPath:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, p1

    .line 624
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setLastModified(J)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/16 v0, 0x8

    .line 693
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->encodeTS(IJ)V

    return-void
.end method

.method public setLastModified(Ljava/time/Instant;)V
    .registers 3

    const/16 v0, 0x8

    .line 704
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->encodeTS(ILjava/time/Instant;)V

    return-void
.end method

.method public setLength(I)V
    .registers 4

    .line 736
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v1, v1, 0x24

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    return-void
.end method

.method public setLength(J)V
    .registers 3

    long-to-int p1, p1

    .line 746
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(I)V

    return-void
.end method

.method public setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 4

    .line 770
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idBuffer()[B

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idOffset()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copyRawTo([BI)V

    return-void
.end method

.method public setObjectIdFromRaw([BI)V
    .registers 6

    .line 784
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idBuffer()[B

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->idOffset()I

    move-result v1

    const/16 v2, 0x14

    invoke-static {p1, p2, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public setStage(I)V
    .registers 5

    and-int/lit8 v0, p1, -0x4

    if-nez v0, :cond_17

    .line 558
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v2, v1, 0x3c

    aget-byte v2, v0, v2

    add-int/lit8 v1, v1, 0x3c

    and-int/lit16 v2, v2, 0xcf

    shl-int/lit8 p1, p1, 0x4

    or-int/2addr p1, v2

    int-to-byte p1, p1

    .line 559
    aput-byte p1, v0, v1

    return-void

    .line 555
    :cond_17
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid stage, must be in range [0..3]"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setUpdateNeeded(Z)V
    .registers 2

    if-eqz p1, :cond_a

    .line 528
    iget-byte p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->inCoreFlags:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->inCoreFlags:B

    goto :goto_11

    .line 530
    :cond_a
    iget-byte p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->inCoreFlags:B

    and-int/lit8 p1, p1, -0x2

    int-to-byte p1, p1

    iput-byte p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->inCoreFlags:B

    :goto_11
    return-void
.end method

.method public final smudgeRacilyClean()V
    .registers 5

    .line 456
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    add-int/lit8 v0, v0, 0x24

    .line 457
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    add-int/lit8 v2, v0, 0x4

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Ljava/util/Arrays;->fill([BIIB)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 821
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLength()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 822
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLastModifiedInstant()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 823
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 824
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 821
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method write(Ljava/io/OutputStream;Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 351
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isExtended()Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 v0, 0x40

    goto :goto_b

    :cond_9
    const/16 v0, 0x3e

    .line 352
    :goto_b
    sget-object v1, Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;->DIRC_VERSION_PATHCOMPRESS:Lorg/eclipse/jgit/dircache/DirCache$DirCacheVersion;

    const/4 v2, 0x0

    if-eq p2, v1, :cond_2e

    .line 353
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget p3, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    invoke-virtual {p1, p2, p3, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 354
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p3, p2

    invoke-virtual {p1, p2, v2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 358
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p2, p2

    add-int/2addr v0, p2

    add-int/lit8 p2, v0, 0x8

    and-int/lit8 p2, p2, -0x8

    if-eq v0, p2, :cond_77

    .line 361
    sget-object p3, Lorg/eclipse/jgit/dircache/DirCacheEntry;->nullpad:[B

    sub-int/2addr p2, v0

    invoke-virtual {p1, p3, v2, p2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_77

    :cond_2e
    if-eqz p3, :cond_50

    .line 367
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p2, p2

    iget-object v1, p3, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length v1, v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    move v1, v2

    :goto_3b
    if-ge v1, p2, :cond_4b

    .line 369
    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    aget-byte v3, v3, v1

    iget-object v4, p3, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    aget-byte v4, v4, v1

    if-eq v3, v4, :cond_48

    goto :goto_4b

    :cond_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    .line 372
    :cond_4b
    :goto_4b
    iget-object p2, p3, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p2, p2

    sub-int/2addr p2, v1

    goto :goto_52

    :cond_50
    move p2, v2

    move v1, p2

    :goto_52
    const/16 p3, 0x10

    new-array p3, p3, [B

    and-int/lit8 v3, p2, 0x7f

    int-to-byte v3, v3

    const/16 v4, 0xf

    aput-byte v3, p3, v4

    :goto_5d
    ushr-int/lit8 p2, p2, 0x7

    if-nez p2, :cond_78

    .line 382
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->info:[B

    iget v3, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->infoOffset:I

    invoke-virtual {p1, p2, v3, v0}, Ljava/io/OutputStream;->write([BII)V

    rsub-int/lit8 p2, v4, 0x10

    .line 383
    invoke-virtual {p1, p3, v4, p2}, Ljava/io/OutputStream;->write([BII)V

    .line 384
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length p3, p2

    sub-int/2addr p3, v1

    invoke-virtual {p1, p2, v1, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 385
    invoke-virtual {p1, v2}, Ljava/io/OutputStream;->write(I)V

    :cond_77
    :goto_77
    return-void

    :cond_78
    add-int/lit8 v4, v4, -0x1

    add-int/lit8 p2, p2, -0x1

    and-int/lit8 v3, p2, 0x7f

    or-int/lit16 v3, v3, 0x80

    int-to-byte v3, v3

    .line 380
    aput-byte v3, p3, v4

    goto :goto_5d
.end method
