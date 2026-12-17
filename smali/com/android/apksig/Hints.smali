###### Class com.android.apksig.Hints (com.android.apksig.Hints)
.class public final Lcom/android/apksig/Hints;
.super Ljava/lang/Object;
.source "Hints.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/Hints$PatternWithRange;,
        Lcom/android/apksig/Hints$ByteRange;
    }
.end annotation


# static fields
.field public static final PIN_BYTE_RANGE_ZIP_ENTRY_NAME:Ljava/lang/String; = "pinlist.meta"

.field public static final PIN_HINT_ASSET_ZIP_ENTRY_NAME:Ljava/lang/String; = "assets/com.android.hints.pins.txt"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clampToInt(J)I
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const-wide/32 v0, 0x7fffffff

    .line 38
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method public static encodeByteRangeList(Ljava/util/List;)[B
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pinByteRanges"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/apksig/Hints$ByteRange;",
            ">;)[B"
        }
    .end annotation

    .line 89
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x8

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 90
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 92
    :try_start_10
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/apksig/Hints$ByteRange;

    .line 93
    iget-wide v3, v2, Lcom/android/apksig/Hints$ByteRange;->start:J

    invoke-static {v3, v4}, Lcom/android/apksig/Hints;->clampToInt(J)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 94
    iget-wide v3, v2, Lcom/android/apksig/Hints$ByteRange;->end:J

    iget-wide v5, v2, Lcom/android/apksig/Hints$ByteRange;->start:J

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Lcom/android/apksig/Hints;->clampToInt(J)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeInt(I)V
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_35} :catch_3b

    goto :goto_14

    .line 99
    :cond_36
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catch_3b
    move-exception p0

    .line 97
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "impossible"

    invoke-direct {v0, v1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static parsePinPatterns([B)Ljava/util/ArrayList;
    .registers 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "patternBlob"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/ArrayList<",
            "Lcom/android/apksig/Hints$PatternWithRange;",
            ">;"
        }
    .end annotation

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 105
    :try_start_5
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string p0, "\n"

    invoke-virtual {v1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_15
    if-ge v3, v1, :cond_71

    aget-object v4, p0, v3

    const-string v5, "#.*"

    const-string v6, ""

    .line 106
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, " "

    .line 107
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 108
    array-length v6, v5

    const/4 v7, 0x1

    if-ne v6, v7, :cond_36

    .line 109
    new-instance v4, Lcom/android/apksig/Hints$PatternWithRange;

    aget-object v5, v5, v2

    invoke-direct {v4, v5}, Lcom/android/apksig/Hints$PatternWithRange;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_55

    .line 110
    :cond_36
    array-length v6, v5

    const/4 v8, 0x3

    if-ne v6, v8, :cond_58

    .line 111
    aget-object v4, v5, v7

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    const/4 v4, 0x2

    .line 112
    aget-object v4, v5, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    .line 113
    new-instance v4, Lcom/android/apksig/Hints$PatternWithRange;

    aget-object v5, v5, v2

    sub-long v10, v6, v8

    move-object v6, v4

    move-object v7, v5

    invoke-direct/range {v6 .. v11}, Lcom/android/apksig/Hints$PatternWithRange;-><init>(Ljava/lang/String;JJ)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 115
    :cond_58
    new-instance p0, Ljava/lang/AssertionError;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bad pin pattern line "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
    :try_end_71
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_5 .. :try_end_71} :catch_72

    :cond_71
    return-object v0

    :catch_72
    move-exception p0

    .line 119
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "UTF-8 must be supported"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

###### Class com.android.apksig.Hints.ByteRange (com.android.apksig.Hints$ByteRange)
.class public final Lcom/android/apksig/Hints$ByteRange;
.super Ljava/lang/Object;
.source "Hints.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/Hints;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ByteRange"
.end annotation


# instance fields
.field final end:J

.field final start:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "start",
            "end"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-wide p1, p0, Lcom/android/apksig/Hints$ByteRange;->start:J

    .line 47
    iput-wide p3, p0, Lcom/android/apksig/Hints$ByteRange;->end:J

    return-void
.end method

###### Class com.android.apksig.Hints.PatternWithRange (com.android.apksig.Hints$PatternWithRange)
.class public final Lcom/android/apksig/Hints$PatternWithRange;
.super Ljava/lang/Object;
.source "Hints.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/Hints;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PatternWithRange"
.end annotation


# instance fields
.field final offset:J

.field final pattern:Ljava/util/regex/Pattern;

.field final size:J


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pattern"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    iput-object p1, p0, Lcom/android/apksig/Hints$PatternWithRange;->pattern:Ljava/util/regex/Pattern;

    const-wide/16 v0, 0x0

    .line 58
    iput-wide v0, p0, Lcom/android/apksig/Hints$PatternWithRange;->offset:J

    const-wide v0, 0x7fffffffffffffffL

    .line 59
    iput-wide v0, p0, Lcom/android/apksig/Hints$PatternWithRange;->size:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JJ)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pattern",
            "offset",
            "size"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    iput-object p1, p0, Lcom/android/apksig/Hints$PatternWithRange;->pattern:Ljava/util/regex/Pattern;

    .line 64
    iput-wide p2, p0, Lcom/android/apksig/Hints$PatternWithRange;->offset:J

    .line 65
    iput-wide p4, p0, Lcom/android/apksig/Hints$PatternWithRange;->size:J

    return-void
.end method


# virtual methods
.method public ClampToAbsoluteByteRange(Lcom/android/apksig/Hints$ByteRange;)Lcom/android/apksig/Hints$ByteRange;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rangeIn"
        }
    .end annotation

    .line 73
    iget-wide v0, p1, Lcom/android/apksig/Hints$ByteRange;->end:J

    iget-wide v2, p1, Lcom/android/apksig/Hints$ByteRange;->start:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/apksig/Hints$PatternWithRange;->offset:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_d

    const/4 p1, 0x0

    return-object p1

    .line 76
    :cond_d
    iget-wide v0, p1, Lcom/android/apksig/Hints$ByteRange;->start:J

    iget-wide v2, p0, Lcom/android/apksig/Hints$PatternWithRange;->offset:J

    add-long/2addr v0, v2

    .line 77
    iget-wide v2, p1, Lcom/android/apksig/Hints$ByteRange;->end:J

    sub-long/2addr v2, v0

    iget-wide v4, p0, Lcom/android/apksig/Hints$PatternWithRange;->size:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 79
    new-instance p1, Lcom/android/apksig/Hints$ByteRange;

    add-long/2addr v2, v0

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/android/apksig/Hints$ByteRange;-><init>(JJ)V

    return-object p1
.end method

.method public matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "input"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/android/apksig/Hints$PatternWithRange;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    return-object p1
.end method
