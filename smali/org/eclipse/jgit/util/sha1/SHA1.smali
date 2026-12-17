###### Class org.eclipse.jgit.util.sha1.SHA1 (org.eclipse.jgit.util.sha1.SHA1)
.class public Lorg/eclipse/jgit/util/sha1/SHA1;
.super Ljava/lang/Object;
.source "SHA1.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/sha1/SHA1$State;
    }
.end annotation


# static fields
.field private static final DETECT_COLLISIONS:Z

.field private static final LOG:Lorg/slf4j/Logger;


# instance fields
.field private final buffer:[B

.field private detectCollision:Z

.field private foundCollision:Z

.field private final h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

.field private final hIn:Lorg/eclipse/jgit/util/sha1/SHA1$State;

.field private final hTmp:Lorg/eclipse/jgit/util/sha1/SHA1$State;

.field private length:J

.field private final state58:Lorg/eclipse/jgit/util/sha1/SHA1$State;

.field private final state65:Lorg/eclipse/jgit/util/sha1/SHA1$State;

.field private final w:[I

.field private final w2:[I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 48
    const-class v0, Lorg/eclipse/jgit/util/sha1/SHA1;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/sha1/SHA1;->LOG:Lorg/slf4j/Logger;

    .line 52
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "org.eclipse.jgit.util.sha1.detectCollision"

    .line 53
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 54
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    goto :goto_1a

    :cond_19
    const/4 v0, 0x1

    :goto_1a
    sput-boolean v0, Lorg/eclipse/jgit/util/sha1/SHA1;->DETECT_COLLISIONS:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 5

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1$State;-><init>(Lorg/eclipse/jgit/util/sha1/SHA1$State;)V

    iput-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    const/16 v2, 0x50

    new-array v3, v2, [I

    .line 67
    iput-object v3, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v3, 0x40

    new-array v3, v3, [B

    .line 70
    iput-object v3, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    .line 75
    sget-boolean v3, Lorg/eclipse/jgit/util/sha1/SHA1;->DETECT_COLLISIONS:Z

    iput-boolean v3, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->detectCollision:Z

    new-array v2, v2, [I

    .line 78
    iput-object v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    .line 79
    new-instance v2, Lorg/eclipse/jgit/util/sha1/SHA1$State;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/util/sha1/SHA1$State;-><init>(Lorg/eclipse/jgit/util/sha1/SHA1$State;)V

    iput-object v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->state58:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    .line 80
    new-instance v2, Lorg/eclipse/jgit/util/sha1/SHA1$State;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/util/sha1/SHA1$State;-><init>(Lorg/eclipse/jgit/util/sha1/SHA1$State;)V

    iput-object v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->state65:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    .line 81
    new-instance v2, Lorg/eclipse/jgit/util/sha1/SHA1$State;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/util/sha1/SHA1$State;-><init>(Lorg/eclipse/jgit/util/sha1/SHA1$State;)V

    iput-object v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->hIn:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    .line 82
    new-instance v2, Lorg/eclipse/jgit/util/sha1/SHA1$State;

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/util/sha1/SHA1$State;-><init>(Lorg/eclipse/jgit/util/sha1/SHA1$State;)V

    iput-object v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->hTmp:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    .line 85
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->init()V

    return-void
.end method

.method private compress()V
    .registers 13

    .line 200
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v0, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    iget-object v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v2, v2, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    iget-object v3, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v3, v3, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    iget-object v4, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v4, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    .line 203
    iget-object v5, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/4 v6, 0x0

    aget v5, v5, v6

    invoke-static {v0, v1, v2, v3, v5}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v5

    add-int/2addr v4, v5

    const/16 v5, 0x1e

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 204
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 205
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/4 v7, 0x2

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 206
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/4 v7, 0x3

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 207
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/4 v7, 0x4

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 208
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/4 v7, 0x5

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 209
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/4 v7, 0x6

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 210
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/4 v7, 0x7

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 211
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x8

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 212
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x9

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 213
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0xa

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 214
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0xb

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 215
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0xc

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 216
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0xd

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 217
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0xe

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 218
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0xf

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 219
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x10

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 220
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x11

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 221
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x12

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 222
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x13

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 224
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x14

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 225
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x15

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 226
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x16

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 227
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x17

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 228
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x18

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 229
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x19

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 230
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x1a

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 231
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x1b

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 232
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x1c

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 233
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x1d

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 234
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    aget v6, v6, v5

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 235
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x1f

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 236
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x20

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 237
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x21

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 238
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x22

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 239
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x23

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 240
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x24

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 241
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x25

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 242
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x26

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 243
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x27

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 245
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x28

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 246
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x29

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 247
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x2a

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 248
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x2b

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 249
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x2c

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 250
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x2d

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 251
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x2e

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 252
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x2f

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 253
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x30

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 254
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x31

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 255
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x32

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 256
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x33

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 257
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x34

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 258
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x35

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 259
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x36

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 260
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x37

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 261
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x38

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 262
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x39

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 263
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->state58:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    move v7, v0

    move v8, v1

    move v9, v2

    move v10, v3

    move v11, v4

    invoke-virtual/range {v6 .. v11}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->save(IIIII)V

    .line 264
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x3a

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 265
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x3b

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 267
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x3c

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 268
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x3d

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 269
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x3e

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 270
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x3f

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 271
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x40

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 272
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->state65:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    move v7, v0

    move v8, v1

    move v9, v2

    move v10, v3

    move v11, v4

    invoke-virtual/range {v6 .. v11}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->save(IIIII)V

    .line 273
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x41

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 274
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x42

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 275
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x43

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 276
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x44

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 277
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x45

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 278
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x46

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 279
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x47

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 280
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x48

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 281
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x49

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 282
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x4a

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 283
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x4b

    aget v6, v6, v7

    invoke-static {v0, v1, v2, v3, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v1, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 284
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x4c

    aget v6, v6, v7

    invoke-static {v4, v0, v1, v2, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v0, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v0

    .line 285
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x4d

    aget v6, v6, v7

    invoke-static {v3, v4, v0, v1, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 286
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x4e

    aget v6, v6, v7

    invoke-static {v2, v3, v4, v0, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v1, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 287
    iget-object v6, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    const/16 v7, 0x4f

    aget v6, v6, v7

    invoke-static {v1, v2, v3, v4, v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v6

    add-int/2addr v0, v6

    invoke-static {v2, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 290
    iget-object v5, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v6, v5, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    add-int/2addr v6, v0

    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v0, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    add-int v7, v0, v1

    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v0, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    add-int v8, v0, v2

    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v0, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    add-int v9, v0, v3

    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v0, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    add-int v10, v0, v4

    invoke-virtual/range {v5 .. v10}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->save(IIIII)V

    return-void
.end method

.method private compress([BI)V
    .registers 9

    .line 166
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/util/sha1/SHA1;->initBlock([BI)V

    .line 167
    iget-boolean p1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->detectCollision:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_f

    iget-object p1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    invoke-static {p1}, Lorg/eclipse/jgit/util/sha1/UbcCheck;->check([I)I

    move-result p1

    goto :goto_10

    :cond_f
    move p1, p2

    .line 168
    :goto_10
    invoke-direct {p0}, Lorg/eclipse/jgit/util/sha1/SHA1;->compress()V

    :goto_13
    if-nez p1, :cond_16

    goto :goto_39

    .line 171
    :cond_16
    invoke-static {p1}, Ljava/lang/Integer;->lowestOneBit(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v0

    .line 172
    sget-object v1, Lorg/eclipse/jgit/util/sha1/UbcCheck;->DV:[Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;

    aget-object v1, v1, v0

    move v2, p2

    :goto_23
    const/16 v3, 0x50

    if-lt v2, v3, :cond_3f

    .line 176
    iget v1, v1, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;->testt:I

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->recompress(I)V

    .line 177
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->hTmp:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget-object v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    invoke-static {v1, v2}, Lorg/eclipse/jgit/util/sha1/SHA1;->eq(Lorg/eclipse/jgit/util/sha1/SHA1$State;Lorg/eclipse/jgit/util/sha1/SHA1$State;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3a

    .line 178
    iput-boolean v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->foundCollision:Z

    :goto_39
    return-void

    :cond_3a
    shl-int v0, v2, v0

    not-int v0, v0

    and-int/2addr p1, v0

    goto :goto_13

    .line 174
    :cond_3f
    iget-object v3, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    iget-object v4, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    aget v4, v4, v2

    iget-object v5, v1, Lorg/eclipse/jgit/util/sha1/UbcCheck$DvInfo;->dm:[I

    aget v5, v5, v2

    xor-int/2addr v4, v5

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_23
.end method

.method private static eq(Lorg/eclipse/jgit/util/sha1/SHA1$State;Lorg/eclipse/jgit/util/sha1/SHA1$State;)Z
    .registers 4

    .line 441
    iget v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    iget v1, p1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    if-ne v0, v1, :cond_20

    .line 442
    iget v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    iget v1, p1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    if-ne v0, v1, :cond_20

    .line 443
    iget v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    iget v1, p1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    if-ne v0, v1, :cond_20

    .line 444
    iget v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    iget v1, p1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    if-ne v0, v1, :cond_20

    .line 445
    iget p0, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    iget p1, p1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    if-ne p0, p1, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method private finish()V
    .registers 7

    .line 449
    iget-wide v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->length:J

    const-wide/16 v2, 0x3f

    and-long/2addr v0, v2

    long-to-int v0, v0

    const/16 v1, 0x37

    const/16 v2, -0x80

    const/16 v3, 0x38

    const/4 v4, 0x0

    if-le v0, v1, :cond_25

    .line 452
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    add-int/lit8 v5, v0, 0x1

    aput-byte v2, v1, v0

    const/16 v0, 0x40

    .line 453
    invoke-static {v1, v5, v0, v4}, Ljava/util/Arrays;->fill([BIIB)V

    .line 454
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    invoke-direct {p0, v0, v4}, Lorg/eclipse/jgit/util/sha1/SHA1;->compress([BI)V

    .line 455
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    invoke-static {v0, v4, v3, v4}, Ljava/util/Arrays;->fill([BIIB)V

    goto :goto_2e

    .line 458
    :cond_25
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    add-int/lit8 v5, v0, 0x1

    aput-byte v2, v1, v0

    .line 459
    invoke-static {v1, v5, v3, v4}, Ljava/util/Arrays;->fill([BIIB)V

    .line 466
    :goto_2e
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    iget-wide v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->length:J

    const/16 v5, 0x1d

    ushr-long/2addr v1, v5

    long-to-int v1, v1

    invoke-static {v0, v3, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 467
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    iget-wide v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->length:J

    const/4 v3, 0x3

    shl-long/2addr v1, v3

    long-to-int v1, v1

    const/16 v2, 0x3c

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 468
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    invoke-direct {p0, v0, v4}, Lorg/eclipse/jgit/util/sha1/SHA1;->compress([BI)V

    .line 470
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->foundCollision:Z

    if-nez v0, :cond_4f

    return-void

    .line 471
    :cond_4f
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 472
    sget-object v1, Lorg/eclipse/jgit/util/sha1/SHA1;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->sha1CollisionDetected:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 473
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 472
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 474
    new-instance v1, Lorg/eclipse/jgit/util/sha1/Sha1CollisionException;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/util/sha1/Sha1CollisionException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;)V

    throw v1
.end method

.method private initBlock([BI)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x10

    if-lt v0, v1, :cond_29

    :goto_5
    const/16 p1, 0x50

    if-lt v1, p1, :cond_a

    return-void

    .line 192
    :cond_a
    iget-object p1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    add-int/lit8 p2, v1, -0x3

    aget p2, p1, p2

    add-int/lit8 v0, v1, -0x8

    aget v0, p1, v0

    xor-int/2addr p2, v0

    add-int/lit8 v0, v1, -0xe

    aget v0, p1, v0

    xor-int/2addr p2, v0

    add-int/lit8 v0, v1, -0x10

    aget v0, p1, v0

    xor-int/2addr p2, v0

    const/4 v0, 0x1

    .line 193
    invoke-static {p2, v0}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p2

    aput p2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 187
    :cond_29
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->w:[I

    shl-int/lit8 v2, v0, 0x2

    add-int/2addr v2, p2

    invoke-static {p1, v2}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public static newInstance()Lorg/eclipse/jgit/util/sha1/SHA1;
    .registers 1

    .line 63
    new-instance v0, Lorg/eclipse/jgit/util/sha1/SHA1;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;-><init>()V

    return-object v0
.end method

.method private recompress(I)V
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/16 v2, 0x41

    const/16 v3, 0x3a

    if-eq v1, v3, :cond_15

    if-ne v1, v2, :cond_f

    .line 300
    iget-object v4, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->state65:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    goto :goto_17

    .line 303
    :cond_f
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    .line 297
    :cond_15
    iget-object v4, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->state58:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    .line 305
    :goto_17
    iget v5, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    iget v6, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    iget v7, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    iget v8, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    iget v9, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    const/16 v10, 0x3b

    const/16 v11, 0x3c

    const/16 v12, 0x3d

    const/16 v13, 0x3e

    const/16 v14, 0x3f

    const/16 v15, 0x40

    const/16 v3, 0x1e

    if-ne v1, v2, :cond_8f

    .line 309
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v2, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v2, v2, v15

    invoke-static {v6, v7, v8, v9, v2}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v2

    sub-int/2addr v5, v2

    .line 310
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v8, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v8, v8, v14

    invoke-static {v7, v2, v9, v5, v8}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v8

    sub-int/2addr v6, v8

    .line 311
    invoke-static {v9, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v9, v9, v13

    invoke-static {v2, v8, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 312
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v9, v9, v12

    invoke-static {v8, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 313
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v9, v9, v11

    invoke-static {v5, v6, v7, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v9

    sub-int v9, v8, v9

    .line 315
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v8, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v8, v8, v10

    invoke-static {v6, v7, v2, v9, v8}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v8

    sub-int/2addr v5, v8

    .line 316
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v2, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v16, 0x3a

    aget v2, v2, v16

    invoke-static {v7, v8, v9, v5, v2}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v2

    sub-int/2addr v6, v2

    .line 318
    :cond_8f
    invoke-static {v9, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x39

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 319
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x38

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 320
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x37

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 321
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x36

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 322
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x35

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 323
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x34

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 324
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x33

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 325
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x32

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 326
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x31

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 327
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x30

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 328
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x2f

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 329
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x2e

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 330
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x2d

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 331
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x2c

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 332
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x2b

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 333
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x2a

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 334
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x29

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 335
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x28

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 337
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x27

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 338
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x26

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 339
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x25

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 340
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x24

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 341
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x23

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 342
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x22

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 343
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x21

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 344
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x20

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 345
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x1f

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 346
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v9, v9, v3

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 347
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x1d

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 348
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x1c

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 349
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x1b

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 350
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x1a

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 351
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x19

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 352
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x18

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 353
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x17

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 354
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x16

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 355
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x15

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 356
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x14

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s2(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 358
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x13

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 359
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x12

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 360
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x11

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 361
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x10

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 362
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0xf

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 363
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0xe

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 364
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0xd

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 365
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0xc

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 366
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0xb

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 367
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0xa

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 368
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x9

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 369
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x8

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 370
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x7

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 371
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x6

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 372
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x5

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v2, v9

    .line 373
    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v7

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x4

    aget v9, v9, v17

    invoke-static {v6, v7, v8, v2, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v5, v9

    .line 374
    invoke-static {v8, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v8

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x3

    aget v9, v9, v17

    invoke-static {v7, v8, v2, v5, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v6, v9

    .line 375
    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v2

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x2

    aget v9, v9, v17

    invoke-static {v8, v2, v5, v6, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v7, v9

    .line 376
    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v5

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x1

    aget v9, v9, v17

    invoke-static {v2, v5, v6, v7, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int/2addr v8, v9

    .line 377
    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result v6

    iget-object v9, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v17, 0x0

    aget v9, v9, v17

    invoke-static {v5, v6, v7, v8, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->s1(IIIII)I

    move-result v9

    sub-int v22, v2, v9

    .line 379
    iget-object v2, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->hIn:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    move-object/from16 v17, v2

    move/from16 v18, v5

    move/from16 v19, v6

    move/from16 v20, v7

    move/from16 v21, v8

    invoke-virtual/range {v17 .. v22}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->save(IIIII)V

    .line 380
    iget v2, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    iget v5, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    iget v6, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    iget v7, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    iget v4, v4, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    const/16 v8, 0x3a

    if-ne v1, v8, :cond_46c

    .line 383
    iget-object v1, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v1, v1, v8

    invoke-static {v6, v7, v4, v2, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v1

    add-int/2addr v5, v1

    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 384
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v7, v7, v10

    invoke-static {v5, v6, v1, v4, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s3(IIIII)I

    move-result v7

    add-int/2addr v2, v7

    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v6

    .line 386
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v7, v7, v11

    invoke-static {v2, v5, v6, v1, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v4, v7

    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v5

    .line 387
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v7, v7, v12

    invoke-static {v4, v2, v5, v6, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v1, v7

    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 388
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v7, v7, v13

    invoke-static {v1, v4, v2, v5, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v6, v7

    invoke-static {v4, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 389
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v7, v7, v14

    invoke-static {v6, v1, v4, v2, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v5, v7

    invoke-static {v1, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v7

    .line 390
    iget-object v1, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    aget v1, v1, v15

    invoke-static {v5, v6, v7, v4, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v1

    add-int/2addr v2, v1

    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v6

    .line 392
    :cond_46c
    iget-object v1, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x41

    aget v1, v1, v8

    invoke-static {v2, v5, v6, v7, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v1

    add-int/2addr v4, v1

    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 393
    iget-object v5, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x42

    aget v5, v5, v8

    invoke-static {v4, v2, v1, v6, v5}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v5

    add-int/2addr v7, v5

    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 394
    iget-object v5, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x43

    aget v5, v5, v8

    invoke-static {v7, v4, v2, v1, v5}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v5

    add-int/2addr v6, v5

    invoke-static {v4, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 395
    iget-object v5, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x44

    aget v5, v5, v8

    invoke-static {v6, v7, v4, v2, v5}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v5

    add-int/2addr v1, v5

    invoke-static {v7, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v5

    .line 396
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x45

    aget v7, v7, v8

    invoke-static {v1, v6, v5, v4, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v2, v7

    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v6

    .line 397
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x46

    aget v7, v7, v8

    invoke-static {v2, v1, v6, v5, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v4, v7

    invoke-static {v1, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 398
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x47

    aget v7, v7, v8

    invoke-static {v4, v2, v1, v6, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v5, v7

    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 399
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x48

    aget v7, v7, v8

    invoke-static {v5, v4, v2, v1, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v6, v7

    invoke-static {v4, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 400
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x49

    aget v7, v7, v8

    invoke-static {v6, v5, v4, v2, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v1, v7

    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v5

    .line 401
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x4a

    aget v7, v7, v8

    invoke-static {v1, v6, v5, v4, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v2, v7

    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v6

    .line 402
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x4b

    aget v7, v7, v8

    invoke-static {v2, v1, v6, v5, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v4, v7

    invoke-static {v1, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    .line 403
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x4c

    aget v7, v7, v8

    invoke-static {v4, v2, v1, v6, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v5, v7

    invoke-static {v2, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v2

    .line 404
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x4d

    aget v7, v7, v8

    invoke-static {v5, v4, v2, v1, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v6, v7

    invoke-static {v4, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v4

    .line 405
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x4e

    aget v7, v7, v8

    invoke-static {v6, v5, v4, v2, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v1, v7

    invoke-static {v5, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v5

    .line 406
    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->w2:[I

    const/16 v8, 0x4f

    aget v7, v7, v8

    invoke-static {v1, v6, v5, v4, v7}, Lorg/eclipse/jgit/util/sha1/SHA1;->s4(IIIII)I

    move-result v7

    add-int/2addr v2, v7

    invoke-static {v6, v3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v3

    .line 409
    iget-object v6, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->hTmp:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget-object v7, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->hIn:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v7, v7, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    add-int/2addr v7, v2

    iget-object v2, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->hIn:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v2, v2, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    add-int v8, v2, v1

    iget-object v1, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->hIn:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    add-int v9, v1, v3

    iget-object v1, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->hIn:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    add-int v10, v1, v5

    iget-object v1, v0, Lorg/eclipse/jgit/util/sha1/SHA1;->hIn:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    add-int v11, v1, v4

    invoke-virtual/range {v6 .. v11}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->save(IIIII)V

    return-void
.end method

.method private static s1(IIIII)I
    .registers 6

    const/4 v0, 0x5

    .line 413
    invoke-static {p0, v0}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p0

    and-int/2addr p2, p1

    not-int p1, p1

    and-int/2addr p1, p3

    or-int/2addr p1, p2

    add-int/2addr p0, p1

    const p1, 0x5a827999

    add-int/2addr p0, p1

    add-int/2addr p0, p4

    return p0
.end method

.method private static s2(IIIII)I
    .registers 6

    const/4 v0, 0x5

    .line 420
    invoke-static {p0, v0}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p0

    xor-int/2addr p1, p2

    xor-int/2addr p1, p3

    add-int/2addr p0, p1

    const p1, 0x6ed9eba1

    add-int/2addr p0, p1

    add-int/2addr p0, p4

    return p0
.end method

.method private static s3(IIIII)I
    .registers 6

    const/4 v0, 0x5

    .line 427
    invoke-static {p0, v0}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p0

    and-int v0, p1, p2

    and-int/2addr p1, p3

    or-int/2addr p1, v0

    and-int/2addr p2, p3

    or-int/2addr p1, p2

    add-int/2addr p0, p1

    const p1, -0x70e44324

    add-int/2addr p0, p1

    add-int/2addr p0, p4

    return p0
.end method

.method private static s4(IIIII)I
    .registers 6

    const/4 v0, 0x5

    .line 434
    invoke-static {p0, v0}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p0

    xor-int/2addr p1, p2

    xor-int/2addr p1, p3

    add-int/2addr p0, p1

    const p1, -0x359d3e2a    # -3715189.5f

    add-int/2addr p0, p1

    add-int/2addr p0, p4

    return p0
.end method


# virtual methods
.method public digest(Lorg/eclipse/jgit/lib/MutableObjectId;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/util/sha1/Sha1CollisionException;
        }
    .end annotation

    .line 524
    invoke-direct {p0}, Lorg/eclipse/jgit/util/sha1/SHA1;->finish()V

    .line 525
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v2, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v3, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v4, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v5, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v6, v0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/lib/MutableObjectId;->set(IIIII)V

    return-void
.end method

.method public digest()[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/util/sha1/Sha1CollisionException;
        }
    .end annotation

    .line 488
    invoke-direct {p0}, Lorg/eclipse/jgit/util/sha1/SHA1;->finish()V

    const/16 v0, 0x14

    new-array v0, v0, [B

    .line 491
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 492
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    const/4 v2, 0x4

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 493
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    const/16 v2, 0x8

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 494
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    const/16 v2, 0xc

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 495
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    iget v1, v1, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    const/16 v2, 0x10

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    return-object v0
.end method

.method public hasCollision()Z
    .registers 2

    .line 540
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->foundCollision:Z

    return v0
.end method

.method public reset()Lorg/eclipse/jgit/util/sha1/SHA1;
    .registers 3

    .line 549
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->init()V

    const-wide/16 v0, 0x0

    .line 550
    iput-wide v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->length:J

    const/4 v0, 0x0

    .line 551
    iput-boolean v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->foundCollision:Z

    return-object p0
.end method

.method public setDetectCollision(Z)Lorg/eclipse/jgit/util/sha1/SHA1;
    .registers 2

    .line 101
    iput-boolean p1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->detectCollision:Z

    return-object p0
.end method

.method public toObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/util/sha1/Sha1CollisionException;
        }
    .end annotation

    .line 509
    invoke-direct {p0}, Lorg/eclipse/jgit/util/sha1/SHA1;->finish()V

    .line 510
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->h:Lorg/eclipse/jgit/util/sha1/SHA1$State;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public update(B)V
    .registers 7

    .line 111
    iget-wide v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->length:J

    const-wide/16 v2, 0x3f

    and-long/2addr v2, v0

    long-to-int v2, v2

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    .line 112
    iput-wide v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->length:J

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    aput-byte p1, v0, v2

    const/16 p1, 0x3f

    if-ne v2, p1, :cond_17

    const/4 p1, 0x0

    .line 115
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->compress([BI)V

    :cond_17
    return-void
.end method

.method public update([B)V
    .registers 4

    const/4 v0, 0x0

    .line 126
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    return-void
.end method

.method public update([BII)V
    .registers 9

    .line 142
    iget-wide v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->length:J

    const-wide/16 v2, 0x3f

    and-long/2addr v2, v0

    long-to-int v2, v2

    int-to-long v3, p3

    add-long/2addr v0, v3

    .line 143
    iput-wide v0, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->length:J

    const/4 v0, 0x0

    const/16 v1, 0x40

    if-lez v2, :cond_25

    rsub-int/lit8 v3, v2, 0x40

    .line 146
    invoke-static {v3, p3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 147
    iget-object v4, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    invoke-static {p1, p2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v3

    sub-int/2addr p3, v3

    add-int/2addr v2, v3

    if-ge v2, v1, :cond_20

    return-void

    .line 153
    :cond_20
    iget-object v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    invoke-direct {p0, v2, v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->compress([BI)V

    :cond_25
    :goto_25
    if-ge p3, v1, :cond_2f

    if-lez p3, :cond_2e

    .line 161
    iget-object v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1;->buffer:[B

    invoke-static {p1, p2, v1, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_2e
    return-void

    .line 156
    :cond_2f
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/util/sha1/SHA1;->compress([BI)V

    add-int/lit8 p2, p2, 0x40

    add-int/lit8 p3, p3, -0x40

    goto :goto_25
.end method

###### Class org.eclipse.jgit.util.sha1.SHA1.State (org.eclipse.jgit.util.sha1.SHA1$State)
.class final Lorg/eclipse/jgit/util/sha1/SHA1$State;
.super Ljava/lang/Object;
.source "SHA1.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/sha1/SHA1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field a:I

.field b:I

.field c:I

.field d:I

.field e:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 555
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/util/sha1/SHA1$State;)V
    .registers 2

    .line 555
    invoke-direct {p0}, Lorg/eclipse/jgit/util/sha1/SHA1$State;-><init>()V

    return-void
.end method


# virtual methods
.method final init()V
    .registers 7

    const v1, 0x67452301

    const v2, -0x10325477

    const v3, -0x67452302

    const v4, 0x10325476

    const v5, -0x3c2d1e10

    move-object v0, p0

    .line 564
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/util/sha1/SHA1$State;->save(IIIII)V

    return-void
.end method

.method final save(IIIII)V
    .registers 6

    .line 568
    iput p1, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    .line 569
    iput p2, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    .line 570
    iput p3, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    .line 571
    iput p4, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    .line 572
    iput p5, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    return-void
.end method

.method toObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 8

    .line 576
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectId;

    iget v1, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->a:I

    iget v2, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->b:I

    iget v3, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->c:I

    iget v4, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->d:I

    iget v5, p0, Lorg/eclipse/jgit/util/sha1/SHA1$State;->e:I

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(IIIII)V

    return-object v6
.end method
