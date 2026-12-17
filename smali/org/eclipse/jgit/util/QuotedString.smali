###### Class org.eclipse.jgit.util.QuotedString (org.eclipse.jgit.util.QuotedString)
.class public abstract Lorg/eclipse/jgit/util/QuotedString;
.super Ljava/lang/Object;
.source "QuotedString.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/QuotedString$BourneStyle;,
        Lorg/eclipse/jgit/util/QuotedString$BourneUserPathStyle;,
        Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;
    }
.end annotation


# static fields
.field public static final BOURNE:Lorg/eclipse/jgit/util/QuotedString$BourneStyle;

.field public static final BOURNE_USER_PATH:Lorg/eclipse/jgit/util/QuotedString$BourneUserPathStyle;

.field public static final GIT_PATH:Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;

.field public static final GIT_PATH_MINIMAL:Lorg/eclipse/jgit/util/QuotedString;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 24
    new-instance v0, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;-><init>(ZLorg/eclipse/jgit/util/QuotedString$GitPathStyle;)V

    sput-object v0, Lorg/eclipse/jgit/util/QuotedString;->GIT_PATH:Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;

    .line 32
    new-instance v0, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;-><init>(ZLorg/eclipse/jgit/util/QuotedString$GitPathStyle;)V

    sput-object v0, Lorg/eclipse/jgit/util/QuotedString;->GIT_PATH_MINIMAL:Lorg/eclipse/jgit/util/QuotedString;

    .line 41
    new-instance v0, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/QuotedString;->BOURNE:Lorg/eclipse/jgit/util/QuotedString$BourneStyle;

    .line 44
    new-instance v0, Lorg/eclipse/jgit/util/QuotedString$BourneUserPathStyle;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/QuotedString$BourneUserPathStyle;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/QuotedString;->BOURNE_USER_PATH:Lorg/eclipse/jgit/util/QuotedString$BourneUserPathStyle;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dequote(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 80
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v0, 0x0

    .line 81
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/util/QuotedString;->dequote([BII)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abstract dequote([BII)Ljava/lang/String;
.end method

.method public abstract quote(Ljava/lang/String;)Ljava/lang/String;
.end method

###### Class org.eclipse.jgit.util.QuotedString.BourneStyle (org.eclipse.jgit.util.QuotedString$BourneStyle)
.class public Lorg/eclipse/jgit/util/QuotedString$BourneStyle;
.super Lorg/eclipse/jgit/util/QuotedString;
.source "QuotedString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/QuotedString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BourneStyle"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 115
    invoke-direct {p0}, Lorg/eclipse/jgit/util/QuotedString;-><init>()V

    return-void
.end method


# virtual methods
.method public dequote([BII)Ljava/lang/String;
    .registers 10

    sub-int v0, p3, p2

    .line 142
    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_7
    if-lt p2, p3, :cond_10

    .line 161
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p1, v0, v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_10
    add-int/lit8 v4, p2, 0x1

    .line 145
    aget-byte p2, p1, p2

    const/16 v5, 0x27

    if-eq p2, v5, :cond_36

    const/16 v5, 0x5c

    if-eq p2, v5, :cond_23

    add-int/lit8 v5, v2, 0x1

    .line 157
    aput-byte p2, v0, v2

    :goto_20
    move p2, v4

    :goto_21
    move v2, v5

    goto :goto_7

    :cond_23
    if-nez v3, :cond_31

    if-ne v4, p3, :cond_28

    goto :goto_31

    :cond_28
    add-int/lit8 v5, v2, 0x1

    add-int/lit8 p2, v4, 0x1

    .line 154
    aget-byte v4, p1, v4

    aput-byte v4, v0, v2

    goto :goto_21

    :cond_31
    :goto_31
    add-int/lit8 v5, v2, 0x1

    .line 152
    aput-byte p2, v0, v2

    goto :goto_20

    :cond_36
    xor-int/lit8 v3, v3, 0x1

    move p2, v4

    goto :goto_7
.end method

.method public quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    move v2, v1

    .line 121
    :goto_9
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x27

    if-lt v1, v3, :cond_1c

    .line 134
    invoke-virtual {v0, p1, v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 135
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 136
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 122
    :cond_1c
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x21

    if-eq v3, v5, :cond_27

    if-eq v3, v4, :cond_27

    goto :goto_3b

    .line 125
    :cond_27
    invoke-virtual {v0, p1, v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    const-string v2, "\'\\"

    .line 126
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v1, 0x1

    :goto_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_9
.end method

###### Class org.eclipse.jgit.util.QuotedString.BourneUserPathStyle (org.eclipse.jgit.util.QuotedString$BourneUserPathStyle)
.class public Lorg/eclipse/jgit/util/QuotedString$BourneUserPathStyle;
.super Lorg/eclipse/jgit/util/QuotedString$BourneStyle;
.source "QuotedString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/QuotedString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BourneUserPathStyle"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 166
    invoke-direct {p0}, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;-><init>()V

    return-void
.end method


# virtual methods
.method public quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "^~[A-Za-z0-9_-]+$"

    .line 169
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1c
    const-string v0, "^~[A-Za-z0-9_-]*/.*$"

    .line 176
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_52

    const/16 v0, 0x2f

    .line 180
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 181
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_33

    return-object p1

    .line 183
    :cond_33
    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 186
    :cond_52
    invoke-super {p0, p1}, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.util.QuotedString.GitPathStyle (org.eclipse.jgit.util.QuotedString$GitPathStyle)
.class public final Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;
.super Lorg/eclipse/jgit/util/QuotedString;
.source "QuotedString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/QuotedString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GitPathStyle"
.end annotation


# static fields
.field private static final quote:[B


# instance fields
.field private final quoteHigh:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x80

    new-array v0, v0, [B

    .line 194
    sput-object v0, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quote:[B

    const/4 v1, -0x1

    .line 195
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    const/16 v0, 0x30

    :goto_c
    const/16 v1, 0x39

    const/4 v2, 0x0

    if-le v0, v1, :cond_ac

    const/16 v1, 0x61

    move v0, v1

    :goto_14
    const/16 v3, 0x7a

    if-le v0, v3, :cond_a4

    const/16 v0, 0x41

    :goto_1a
    const/16 v3, 0x5a

    if-le v0, v3, :cond_9c

    .line 203
    sget-object v0, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quote:[B

    const/16 v3, 0x20

    aput-byte v2, v0, v3

    const/16 v3, 0x24

    .line 204
    aput-byte v2, v0, v3

    const/16 v3, 0x25

    .line 205
    aput-byte v2, v0, v3

    const/16 v3, 0x26

    .line 206
    aput-byte v2, v0, v3

    const/16 v3, 0x2a

    .line 207
    aput-byte v2, v0, v3

    const/16 v3, 0x2b

    .line 208
    aput-byte v2, v0, v3

    const/16 v3, 0x2c

    .line 209
    aput-byte v2, v0, v3

    const/16 v3, 0x2d

    .line 210
    aput-byte v2, v0, v3

    const/16 v3, 0x2e

    .line 211
    aput-byte v2, v0, v3

    const/16 v3, 0x2f

    .line 212
    aput-byte v2, v0, v3

    const/16 v3, 0x3a

    .line 213
    aput-byte v2, v0, v3

    const/16 v3, 0x3b

    .line 214
    aput-byte v2, v0, v3

    const/16 v3, 0x3d

    .line 215
    aput-byte v2, v0, v3

    const/16 v3, 0x3f

    .line 216
    aput-byte v2, v0, v3

    const/16 v3, 0x40

    .line 217
    aput-byte v2, v0, v3

    const/16 v3, 0x5f

    .line 218
    aput-byte v2, v0, v3

    const/16 v3, 0x5e

    .line 219
    aput-byte v2, v0, v3

    const/16 v3, 0x7c

    .line 220
    aput-byte v2, v0, v3

    const/16 v3, 0x7e

    .line 221
    aput-byte v2, v0, v3

    const/4 v2, 0x7

    .line 223
    aput-byte v1, v0, v2

    const/16 v1, 0x8

    const/16 v2, 0x62

    .line 224
    aput-byte v2, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0x66

    .line 225
    aput-byte v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0x6e

    .line 226
    aput-byte v2, v0, v1

    const/16 v1, 0xd

    const/16 v2, 0x72

    .line 227
    aput-byte v2, v0, v1

    const/16 v1, 0x9

    const/16 v2, 0x74

    .line 228
    aput-byte v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0x76

    .line 229
    aput-byte v2, v0, v1

    const/16 v1, 0x5c

    .line 230
    aput-byte v1, v0, v1

    const/16 v1, 0x22

    .line 231
    aput-byte v1, v0, v1

    return-void

    .line 202
    :cond_9c
    sget-object v3, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quote:[B

    aput-byte v2, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1a

    .line 200
    :cond_a4
    sget-object v3, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quote:[B

    aput-byte v2, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_14

    .line 198
    :cond_ac
    sget-object v1, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quote:[B

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_c
.end method

.method private constructor <init>(Z)V
    .registers 2

    .line 361
    invoke-direct {p0}, Lorg/eclipse/jgit/util/QuotedString;-><init>()V

    .line 362
    iput-boolean p1, p0, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quoteHigh:Z

    return-void
.end method

.method synthetic constructor <init>(ZLorg/eclipse/jgit/util/QuotedString$GitPathStyle;)V
    .registers 3

    .line 361
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;-><init>(Z)V

    return-void
.end method

.method private static dq([BII)Ljava/lang/String;
    .registers 11

    sub-int v0, p2, p1

    .line 286
    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-lt p1, p2, :cond_9

    goto :goto_1f

    :cond_9
    add-int/lit8 v3, p1, 0x1

    .line 289
    aget-byte p1, p0, p1

    const/16 v4, 0x5c

    if-eq p1, v4, :cond_18

    add-int/lit8 v4, v2, 0x1

    .line 291
    aput-byte p1, v0, v2

    move p1, v3

    :goto_16
    move v2, v4

    goto :goto_6

    :cond_18
    if-ne v3, p2, :cond_26

    add-int/lit8 p0, v2, 0x1

    .line 298
    aput-byte v4, v0, v2

    move v2, p0

    .line 358
    :goto_1f
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0, v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_26
    add-int/lit8 p1, v3, 0x1

    .line 302
    aget-byte v3, p0, v3

    const/16 v5, 0x22

    if-eq v3, v5, :cond_b6

    if-eq v3, v4, :cond_b6

    const/16 v5, 0x66

    if-eq v3, v5, :cond_ae

    const/16 v5, 0x6e

    if-eq v3, v5, :cond_a6

    const/16 v5, 0x72

    if-eq v3, v5, :cond_9e

    const/16 v5, 0x74

    if-eq v3, v5, :cond_96

    const/16 v5, 0x76

    if-eq v3, v5, :cond_8f

    const/16 v5, 0x61

    if-eq v3, v5, :cond_89

    const/16 v5, 0x62

    if-eq v3, v5, :cond_82

    packed-switch v3, :pswitch_data_c0

    add-int/lit8 v3, v2, 0x1

    .line 352
    aput-byte v4, v0, v2

    add-int/lit8 v2, v3, 0x1

    add-int/lit8 v4, p1, -0x1

    .line 353
    aget-byte v4, p0, v4

    aput-byte v4, v0, v3

    goto :goto_6

    :pswitch_5c
    add-int/lit8 v3, p1, -0x1

    .line 334
    aget-byte v3, p0, v3

    const/16 v4, 0x30

    sub-int/2addr v3, v4

    const/4 v5, 0x1

    :goto_64
    const/4 v6, 0x3

    if-ge v5, v6, :cond_7c

    if-lt p1, p2, :cond_6a

    goto :goto_7c

    .line 336
    :cond_6a
    aget-byte v6, p0, p1

    if-gt v4, v6, :cond_7c

    const/16 v7, 0x37

    if-gt v6, v7, :cond_7c

    shl-int/lit8 v3, v3, 0x3

    add-int/lit8 v6, v6, -0x30

    or-int/2addr v3, v6

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_64

    :cond_7c
    :goto_7c
    add-int/lit8 v4, v2, 0x1

    int-to-byte v3, v3

    .line 345
    aput-byte v3, v0, v2

    goto :goto_16

    :cond_82
    add-int/lit8 v4, v2, 0x1

    const/16 v3, 0x8

    .line 307
    aput-byte v3, v0, v2

    goto :goto_16

    :cond_89
    add-int/lit8 v4, v2, 0x1

    const/4 v3, 0x7

    .line 304
    aput-byte v3, v0, v2

    goto :goto_16

    :cond_8f
    add-int/lit8 v4, v2, 0x1

    const/16 v3, 0xb

    .line 322
    aput-byte v3, v0, v2

    goto :goto_16

    :cond_96
    add-int/lit8 v4, v2, 0x1

    const/16 v3, 0x9

    .line 319
    aput-byte v3, v0, v2

    goto/16 :goto_16

    :cond_9e
    add-int/lit8 v4, v2, 0x1

    const/16 v3, 0xd

    .line 316
    aput-byte v3, v0, v2

    goto/16 :goto_16

    :cond_a6
    add-int/lit8 v4, v2, 0x1

    const/16 v3, 0xa

    .line 313
    aput-byte v3, v0, v2

    goto/16 :goto_16

    :cond_ae
    add-int/lit8 v4, v2, 0x1

    const/16 v3, 0xc

    .line 310
    aput-byte v3, v0, v2

    goto/16 :goto_16

    :cond_b6
    add-int/lit8 v4, v2, 0x1

    add-int/lit8 v3, p1, -0x1

    .line 327
    aget-byte v3, p0, v3

    aput-byte v3, v0, v2

    goto/16 :goto_16

    :pswitch_data_c0
    .packed-switch 0x30
        :pswitch_5c
        :pswitch_5c
        :pswitch_5c
        :pswitch_5c
    .end packed-switch
.end method


# virtual methods
.method public dequote([BII)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x2

    sub-int v1, p3, p2

    if-gt v0, v1, :cond_18

    .line 280
    aget-byte v0, p1, p2

    const/16 v1, 0x22

    if-ne v0, v1, :cond_18

    add-int/lit8 v0, p3, -0x1

    aget-byte v2, p1, v0

    if-ne v2, v1, :cond_18

    add-int/lit8 p2, p2, 0x1

    .line 281
    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->dq([BII)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 282
    :cond_18
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v0, p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .line 238
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p1, "\"\""

    return-object p1

    .line 242
    :cond_9
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    .line 243
    array-length v1, v0

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x2

    new-array v1, v1, [B

    const/4 v2, 0x0

    const/16 v3, 0x22

    .line 245
    aput-byte v3, v1, v2

    .line 246
    array-length v4, v0

    const/4 v5, 0x1

    move v7, v2

    move v6, v5

    :goto_1d
    if-lt v7, v4, :cond_2e

    if-eqz v5, :cond_22

    return-object p1

    :cond_22
    add-int/lit8 p1, v6, 0x1

    .line 274
    aput-byte v3, v1, v6

    .line 275
    new-instance v0, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2, p1, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0

    .line 246
    :cond_2e
    aget-byte v8, v0, v7

    and-int/lit16 v8, v8, 0xff

    .line 248
    sget-object v9, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quote:[B

    array-length v10, v9

    const/16 v11, 0x5c

    if-ge v8, v10, :cond_4e

    .line 249
    aget-byte v9, v9, v8

    if-nez v9, :cond_43

    add-int/lit8 v9, v6, 0x1

    int-to-byte v8, v8

    .line 251
    aput-byte v8, v1, v6

    goto :goto_57

    :cond_43
    if-lez v9, :cond_59

    add-int/lit8 v5, v6, 0x1

    .line 256
    aput-byte v11, v1, v6

    add-int/lit8 v6, v5, 0x1

    .line 257
    aput-byte v9, v1, v5

    goto :goto_7e

    .line 260
    :cond_4e
    iget-boolean v9, p0, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quoteHigh:Z

    if-nez v9, :cond_59

    add-int/lit8 v9, v6, 0x1

    int-to-byte v8, v8

    .line 261
    aput-byte v8, v1, v6

    :goto_57
    move v6, v9

    goto :goto_7f

    :cond_59
    add-int/lit8 v5, v6, 0x1

    .line 266
    aput-byte v11, v1, v6

    add-int/lit8 v6, v5, 0x1

    shr-int/lit8 v9, v8, 0x6

    and-int/lit8 v9, v9, 0x3

    add-int/lit8 v9, v9, 0x30

    int-to-byte v9, v9

    .line 267
    aput-byte v9, v1, v5

    add-int/lit8 v5, v6, 0x1

    shr-int/lit8 v9, v8, 0x3

    and-int/lit8 v9, v9, 0x7

    add-int/lit8 v9, v9, 0x30

    int-to-byte v9, v9

    .line 268
    aput-byte v9, v1, v6

    add-int/lit8 v6, v5, 0x1

    shr-int/lit8 v8, v8, 0x0

    and-int/lit8 v8, v8, 0x7

    add-int/lit8 v8, v8, 0x30

    int-to-byte v8, v8

    .line 269
    aput-byte v8, v1, v5

    :goto_7e
    move v5, v2

    :goto_7f
    add-int/lit8 v7, v7, 0x1

    goto :goto_1d
.end method
