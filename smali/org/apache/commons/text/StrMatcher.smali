###### Class org.apache.commons.text.StrMatcher (org.apache.commons.text.StrMatcher)
.class public abstract Lorg/apache/commons/text/StrMatcher;
.super Ljava/lang/Object;
.source "StrMatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/text/StrMatcher$TrimMatcher;,
        Lorg/apache/commons/text/StrMatcher$StringMatcher;,
        Lorg/apache/commons/text/StrMatcher$NoMatcher;,
        Lorg/apache/commons/text/StrMatcher$CharSetMatcher;,
        Lorg/apache/commons/text/StrMatcher$CharMatcher;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final COMMA_MATCHER:Lorg/apache/commons/text/StrMatcher;

.field private static final DOUBLE_QUOTE_MATCHER:Lorg/apache/commons/text/StrMatcher;

.field private static final NONE_MATCHER:Lorg/apache/commons/text/StrMatcher;

.field private static final QUOTE_MATCHER:Lorg/apache/commons/text/StrMatcher;

.field private static final SINGLE_QUOTE_MATCHER:Lorg/apache/commons/text/StrMatcher;

.field private static final SPACE_MATCHER:Lorg/apache/commons/text/StrMatcher;

.field private static final SPLIT_MATCHER:Lorg/apache/commons/text/StrMatcher;

.field private static final TAB_MATCHER:Lorg/apache/commons/text/StrMatcher;

.field private static final TRIM_MATCHER:Lorg/apache/commons/text/StrMatcher;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 202
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharMatcher;

    const/16 v1, 0x2c

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrMatcher$CharMatcher;-><init>(C)V

    sput-object v0, Lorg/apache/commons/text/StrMatcher;->COMMA_MATCHER:Lorg/apache/commons/text/StrMatcher;

    .line 207
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharMatcher;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrMatcher$CharMatcher;-><init>(C)V

    sput-object v0, Lorg/apache/commons/text/StrMatcher;->TAB_MATCHER:Lorg/apache/commons/text/StrMatcher;

    .line 212
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharMatcher;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrMatcher$CharMatcher;-><init>(C)V

    sput-object v0, Lorg/apache/commons/text/StrMatcher;->SPACE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    .line 218
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;

    const-string v1, " \t\n\r\u000c"

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;-><init>([C)V

    sput-object v0, Lorg/apache/commons/text/StrMatcher;->SPLIT_MATCHER:Lorg/apache/commons/text/StrMatcher;

    .line 223
    new-instance v0, Lorg/apache/commons/text/StrMatcher$TrimMatcher;

    invoke-direct {v0}, Lorg/apache/commons/text/StrMatcher$TrimMatcher;-><init>()V

    sput-object v0, Lorg/apache/commons/text/StrMatcher;->TRIM_MATCHER:Lorg/apache/commons/text/StrMatcher;

    .line 228
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharMatcher;

    const/16 v1, 0x27

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrMatcher$CharMatcher;-><init>(C)V

    sput-object v0, Lorg/apache/commons/text/StrMatcher;->SINGLE_QUOTE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    .line 233
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharMatcher;

    const/16 v1, 0x22

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrMatcher$CharMatcher;-><init>(C)V

    sput-object v0, Lorg/apache/commons/text/StrMatcher;->DOUBLE_QUOTE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    .line 238
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;

    const-string v1, "\'\""

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;-><init>([C)V

    sput-object v0, Lorg/apache/commons/text/StrMatcher;->QUOTE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    .line 243
    new-instance v0, Lorg/apache/commons/text/StrMatcher$NoMatcher;

    invoke-direct {v0}, Lorg/apache/commons/text/StrMatcher$NoMatcher;-><init>()V

    sput-object v0, Lorg/apache/commons/text/StrMatcher;->NONE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-void
.end method

.method protected constructor <init>()V
    .registers 1

    .line 385
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static charMatcher(C)Lorg/apache/commons/text/StrMatcher;
    .registers 2

    .line 252
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharMatcher;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/StrMatcher$CharMatcher;-><init>(C)V

    return-object v0
.end method

.method public static charSetMatcher(Ljava/lang/String;)Lorg/apache/commons/text/StrMatcher;
    .registers 3

    if-eqz p0, :cond_25

    .line 278
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_25

    .line 281
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    .line 282
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharMatcher;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-direct {v0, p0}, Lorg/apache/commons/text/StrMatcher$CharMatcher;-><init>(C)V

    return-object v0

    .line 284
    :cond_1b
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;-><init>([C)V

    return-object v0

    .line 279
    :cond_25
    :goto_25
    sget-object p0, Lorg/apache/commons/text/StrMatcher;->NONE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object p0
.end method

.method public static varargs charSetMatcher([C)Lorg/apache/commons/text/StrMatcher;
    .registers 3

    .line 262
    invoke-static {p0}, Lorg/apache/commons/lang3/ArrayUtils;->isEmpty([C)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 263
    sget-object p0, Lorg/apache/commons/text/StrMatcher;->NONE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object p0

    .line 265
    :cond_9
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_16

    .line 266
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharMatcher;

    const/4 v1, 0x0

    aget-char p0, p0, v1

    invoke-direct {v0, p0}, Lorg/apache/commons/text/StrMatcher$CharMatcher;-><init>(C)V

    return-object v0

    .line 268
    :cond_16
    new-instance v0, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;-><init>([C)V

    return-object v0
.end method

.method public static commaMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 1

    .line 293
    sget-object v0, Lorg/apache/commons/text/StrMatcher;->COMMA_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public static doubleQuoteMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 1

    .line 302
    sget-object v0, Lorg/apache/commons/text/StrMatcher;->DOUBLE_QUOTE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public static noneMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 1

    .line 311
    sget-object v0, Lorg/apache/commons/text/StrMatcher;->NONE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public static quoteMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 1

    .line 320
    sget-object v0, Lorg/apache/commons/text/StrMatcher;->QUOTE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public static singleQuoteMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 1

    .line 329
    sget-object v0, Lorg/apache/commons/text/StrMatcher;->SINGLE_QUOTE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public static spaceMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 1

    .line 338
    sget-object v0, Lorg/apache/commons/text/StrMatcher;->SPACE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public static splitMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 1

    .line 348
    sget-object v0, Lorg/apache/commons/text/StrMatcher;->SPLIT_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public static stringMatcher(Ljava/lang/String;)Lorg/apache/commons/text/StrMatcher;
    .registers 2

    if-eqz p0, :cond_f

    .line 358
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_f

    .line 361
    :cond_9
    new-instance v0, Lorg/apache/commons/text/StrMatcher$StringMatcher;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/StrMatcher$StringMatcher;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 359
    :cond_f
    :goto_f
    sget-object p0, Lorg/apache/commons/text/StrMatcher;->NONE_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object p0
.end method

.method public static tabMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 1

    .line 370
    sget-object v0, Lorg/apache/commons/text/StrMatcher;->TAB_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public static trimMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 1

    .line 379
    sget-object v0, Lorg/apache/commons/text/StrMatcher;->TRIM_MATCHER:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method


# virtual methods
.method public isMatch([CI)I
    .registers 5

    const/4 v0, 0x0

    .line 411
    array-length v1, p1

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/apache/commons/text/StrMatcher;->isMatch([CIII)I

    move-result p1

    return p1
.end method

.method public abstract isMatch([CIII)I
.end method

###### Class org.apache.commons.text.StrMatcher.CharMatcher (org.apache.commons.text.StrMatcher$CharMatcher)
.class final Lorg/apache/commons/text/StrMatcher$CharMatcher;
.super Lorg/apache/commons/text/StrMatcher;
.source "StrMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/StrMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CharMatcher"
.end annotation


# instance fields
.field private final ch:C


# direct methods
.method constructor <init>(C)V
    .registers 2

    .line 50
    invoke-direct {p0}, Lorg/apache/commons/text/StrMatcher;-><init>()V

    .line 51
    iput-char p1, p0, Lorg/apache/commons/text/StrMatcher$CharMatcher;->ch:C

    return-void
.end method


# virtual methods
.method public isMatch([CIII)I
    .registers 5

    .line 65
    iget-char p3, p0, Lorg/apache/commons/text/StrMatcher$CharMatcher;->ch:C

    aget-char p1, p1, p2

    if-ne p3, p1, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

###### Class org.apache.commons.text.StrMatcher.CharSetMatcher (org.apache.commons.text.StrMatcher$CharSetMatcher)
.class final Lorg/apache/commons/text/StrMatcher$CharSetMatcher;
.super Lorg/apache/commons/text/StrMatcher;
.source "StrMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/StrMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CharSetMatcher"
.end annotation


# instance fields
.field private final chars:[C


# direct methods
.method constructor <init>([C)V
    .registers 2

    .line 81
    invoke-direct {p0}, Lorg/apache/commons/text/StrMatcher;-><init>()V

    .line 82
    invoke-virtual {p1}, [C->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [C

    iput-object p1, p0, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;->chars:[C

    .line 83
    invoke-static {p1}, Ljava/util/Arrays;->sort([C)V

    return-void
.end method


# virtual methods
.method public isMatch([CIII)I
    .registers 5

    .line 97
    iget-object p3, p0, Lorg/apache/commons/text/StrMatcher$CharSetMatcher;->chars:[C

    aget-char p1, p1, p2

    invoke-static {p3, p1}, Ljava/util/Arrays;->binarySearch([CC)I

    move-result p1

    if-ltz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    return p1
.end method

###### Class org.apache.commons.text.StrMatcher.NoMatcher (org.apache.commons.text.StrMatcher$NoMatcher)
.class final Lorg/apache/commons/text/StrMatcher$NoMatcher;
.super Lorg/apache/commons/text/StrMatcher;
.source "StrMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/StrMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "NoMatcher"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 109
    invoke-direct {p0}, Lorg/apache/commons/text/StrMatcher;-><init>()V

    return-void
.end method


# virtual methods
.method public isMatch([CIII)I
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

###### Class org.apache.commons.text.StrMatcher.StringMatcher (org.apache.commons.text.StrMatcher$StringMatcher)
.class final Lorg/apache/commons/text/StrMatcher$StringMatcher;
.super Lorg/apache/commons/text/StrMatcher;
.source "StrMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/StrMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StringMatcher"
.end annotation


# instance fields
.field private final chars:[C


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 139
    invoke-direct {p0}, Lorg/apache/commons/text/StrMatcher;-><init>()V

    .line 140
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/text/StrMatcher$StringMatcher;->chars:[C

    return-void
.end method


# virtual methods
.method public isMatch([CIII)I
    .registers 8

    .line 154
    iget-object p3, p0, Lorg/apache/commons/text/StrMatcher$StringMatcher;->chars:[C

    array-length p3, p3

    add-int v0, p2, p3

    const/4 v1, 0x0

    if-le v0, p4, :cond_9

    return v1

    :cond_9
    move p4, v1

    .line 158
    :goto_a
    iget-object v0, p0, Lorg/apache/commons/text/StrMatcher$StringMatcher;->chars:[C

    array-length v2, v0

    if-ge p4, v2, :cond_1b

    .line 159
    aget-char v0, v0, p4

    aget-char v2, p1, p2

    if-eq v0, v2, :cond_16

    return v1

    :cond_16
    add-int/lit8 p4, p4, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_a

    :cond_1b
    return p3
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/text/StrMatcher$StringMatcher;->chars:[C

    invoke-static {v1}, Ljava/util/Arrays;->toString([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.commons.text.StrMatcher.TrimMatcher (org.apache.commons.text.StrMatcher$TrimMatcher)
.class final Lorg/apache/commons/text/StrMatcher$TrimMatcher;
.super Lorg/apache/commons/text/StrMatcher;
.source "StrMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/StrMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TrimMatcher"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 181
    invoke-direct {p0}, Lorg/apache/commons/text/StrMatcher;-><init>()V

    return-void
.end method


# virtual methods
.method public isMatch([CIII)I
    .registers 5

    .line 195
    aget-char p1, p1, p2

    const/16 p2, 0x20

    if-gt p1, p2, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method
