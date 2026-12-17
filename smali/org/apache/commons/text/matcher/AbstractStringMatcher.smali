###### Class org.apache.commons.text.matcher.AbstractStringMatcher (org.apache.commons.text.matcher.AbstractStringMatcher)
.class abstract Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.super Ljava/lang/Object;
.source "AbstractStringMatcher.java"

# interfaces
.implements Lorg/apache/commons/text/matcher/StringMatcher;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/text/matcher/AbstractStringMatcher$TrimMatcher;,
        Lorg/apache/commons/text/matcher/AbstractStringMatcher$NoneMatcher;,
        Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharSetMatcher;,
        Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharMatcher;,
        Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;,
        Lorg/apache/commons/text/matcher/AbstractStringMatcher$AndStringMatcher;
    }
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 434
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.apache.commons.text.matcher.AbstractStringMatcher.AndStringMatcher (org.apache.commons.text.matcher.AbstractStringMatcher$AndStringMatcher)
.class final Lorg/apache/commons/text/matcher/AbstractStringMatcher$AndStringMatcher;
.super Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.source "AbstractStringMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "AndStringMatcher"
.end annotation


# instance fields
.field private final stringMatchers:[Lorg/apache/commons/text/matcher/StringMatcher;


# direct methods
.method varargs constructor <init>([Lorg/apache/commons/text/matcher/StringMatcher;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Lorg/apache/commons/text/matcher/AbstractStringMatcher;-><init>()V

    .line 51
    invoke-virtual {p1}, [Lorg/apache/commons/text/matcher/StringMatcher;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/apache/commons/text/matcher/StringMatcher;

    iput-object p1, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$AndStringMatcher;->stringMatchers:[Lorg/apache/commons/text/matcher/StringMatcher;

    return-void
.end method


# virtual methods
.method public isMatch(Ljava/lang/CharSequence;III)I
    .registers 11

    .line 75
    iget-object v0, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$AndStringMatcher;->stringMatchers:[Lorg/apache/commons/text/matcher/StringMatcher;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_6
    if-ge v3, v1, :cond_18

    aget-object v5, v0, v3

    if-eqz v5, :cond_15

    .line 77
    invoke-interface {v5, p1, p2, p3, p4}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch(Ljava/lang/CharSequence;III)I

    move-result v5

    if-nez v5, :cond_13

    return v2

    :cond_13
    add-int/2addr v4, v5

    add-int/2addr p2, v5

    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_18
    return v4
.end method

.method public isMatch([CIII)I
    .registers 11

    .line 58
    iget-object v0, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$AndStringMatcher;->stringMatchers:[Lorg/apache/commons/text/matcher/StringMatcher;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_6
    if-ge v3, v1, :cond_18

    aget-object v5, v0, v3

    if-eqz v5, :cond_15

    .line 60
    invoke-interface {v5, p1, p2, p3, p4}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v5

    if-nez v5, :cond_13

    return v2

    :cond_13
    add-int/2addr v4, v5

    add-int/2addr p2, v5

    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_18
    return v4
.end method

.method public size()I
    .registers 6

    .line 91
    iget-object v0, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$AndStringMatcher;->stringMatchers:[Lorg/apache/commons/text/matcher/StringMatcher;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v2, v1, :cond_13

    aget-object v4, v0, v2

    if-eqz v4, :cond_10

    .line 93
    invoke-interface {v4}, Lorg/apache/commons/text/matcher/StringMatcher;->size()I

    move-result v4

    add-int/2addr v3, v4

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_13
    return v3
.end method

###### Class org.apache.commons.text.matcher.AbstractStringMatcher.CharArrayMatcher (org.apache.commons.text.matcher.AbstractStringMatcher$CharArrayMatcher)
.class final Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;
.super Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.source "AbstractStringMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CharArrayMatcher"
.end annotation


# instance fields
.field private final chars:[C

.field private final string:Ljava/lang/String;


# direct methods
.method varargs constructor <init>([C)V
    .registers 3

    .line 119
    invoke-direct {p0}, Lorg/apache/commons/text/matcher/AbstractStringMatcher;-><init>()V

    .line 120
    invoke-static {p1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;->string:Ljava/lang/String;

    .line 121
    invoke-virtual {p1}, [C->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [C

    iput-object p1, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;->chars:[C

    return-void
.end method


# virtual methods
.method public isMatch(Ljava/lang/CharSequence;III)I
    .registers 8

    .line 159
    invoke-virtual {p0}, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;->size()I

    move-result p3

    add-int v0, p2, p3

    const/4 v1, 0x0

    if-le v0, p4, :cond_a

    return v1

    :cond_a
    move p4, v1

    :goto_b
    if-ge p4, p3, :cond_1d

    .line 165
    iget-object v0, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;->chars:[C

    aget-char v0, v0, p4

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    if-eq v0, v2, :cond_18

    return v1

    :cond_18
    add-int/lit8 p4, p4, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_b

    :cond_1d
    return p3
.end method

.method public isMatch([CIII)I
    .registers 8

    .line 135
    invoke-virtual {p0}, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;->size()I

    move-result p3

    add-int v0, p2, p3

    const/4 v1, 0x0

    if-le v0, p4, :cond_a

    return v1

    :cond_a
    move p4, v1

    :goto_b
    if-ge p4, p3, :cond_1b

    .line 141
    iget-object v0, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;->chars:[C

    aget-char v0, v0, p4

    aget-char v2, p1, p2

    if-eq v0, v2, :cond_16

    return v1

    :cond_16
    add-int/lit8 p4, p4, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_b

    :cond_1b
    return p3
.end method

.method public size()I
    .registers 2

    .line 179
    iget-object v0, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;->chars:[C

    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "[\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharArrayMatcher;->string:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.commons.text.matcher.AbstractStringMatcher.CharMatcher (org.apache.commons.text.matcher.AbstractStringMatcher$CharMatcher)
.class final Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharMatcher;
.super Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.source "AbstractStringMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/matcher/AbstractStringMatcher;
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

    .line 205
    invoke-direct {p0}, Lorg/apache/commons/text/matcher/AbstractStringMatcher;-><init>()V

    .line 206
    iput-char p1, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharMatcher;->ch:C

    return-void
.end method


# virtual methods
.method public isMatch(Ljava/lang/CharSequence;III)I
    .registers 5

    .line 234
    iget-char p3, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharMatcher;->ch:C

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    if-ne p3, p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method

.method public isMatch([CIII)I
    .registers 5

    .line 220
    iget-char p3, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharMatcher;->ch:C

    aget-char p1, p1, p2

    if-ne p3, p1, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "[\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-char v1, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharMatcher;->ch:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\']"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.commons.text.matcher.AbstractStringMatcher.CharSetMatcher (org.apache.commons.text.matcher.AbstractStringMatcher$CharSetMatcher)
.class final Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharSetMatcher;
.super Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.source "AbstractStringMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/matcher/AbstractStringMatcher;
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

    .line 269
    invoke-direct {p0}, Lorg/apache/commons/text/matcher/AbstractStringMatcher;-><init>()V

    .line 270
    invoke-virtual {p1}, [C->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [C

    iput-object p1, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharSetMatcher;->chars:[C

    .line 271
    invoke-static {p1}, Ljava/util/Arrays;->sort([C)V

    return-void
.end method


# virtual methods
.method public isMatch(Ljava/lang/CharSequence;III)I
    .registers 5

    .line 299
    iget-object p3, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharSetMatcher;->chars:[C

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    invoke-static {p3, p1}, Ljava/util/Arrays;->binarySearch([CC)I

    move-result p1

    if-ltz p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method public isMatch([CIII)I
    .registers 5

    .line 285
    iget-object p3, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharSetMatcher;->chars:[C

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

.method public size()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/text/matcher/AbstractStringMatcher$CharSetMatcher;->chars:[C

    invoke-static {v1}, Ljava/util/Arrays;->toString([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.commons.text.matcher.AbstractStringMatcher.NoneMatcher (org.apache.commons.text.matcher.AbstractStringMatcher$NoneMatcher)
.class final Lorg/apache/commons/text/matcher/AbstractStringMatcher$NoneMatcher;
.super Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.source "AbstractStringMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "NoneMatcher"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 330
    invoke-direct {p0}, Lorg/apache/commons/text/matcher/AbstractStringMatcher;-><init>()V

    return-void
.end method


# virtual methods
.method public isMatch(Ljava/lang/CharSequence;III)I
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

.method public isMatch([CIII)I
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.apache.commons.text.matcher.AbstractStringMatcher.TrimMatcher (org.apache.commons.text.matcher.AbstractStringMatcher$TrimMatcher)
.class final Lorg/apache/commons/text/matcher/AbstractStringMatcher$TrimMatcher;
.super Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.source "AbstractStringMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/matcher/AbstractStringMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TrimMatcher"
.end annotation


# static fields
.field private static final SPACE_INT:I = 0x20


# direct methods
.method constructor <init>()V
    .registers 1

    .line 389
    invoke-direct {p0}, Lorg/apache/commons/text/matcher/AbstractStringMatcher;-><init>()V

    return-void
.end method


# virtual methods
.method public isMatch(Ljava/lang/CharSequence;III)I
    .registers 5

    .line 417
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    const/16 p2, 0x20

    if-gt p1, p2, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method

.method public isMatch([CIII)I
    .registers 5

    .line 403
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

.method public size()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
