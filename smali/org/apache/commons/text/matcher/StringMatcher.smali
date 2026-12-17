###### Class org.apache.commons.text.matcher.StringMatcher (org.apache.commons.text.matcher.StringMatcher)
.class public interface abstract Lorg/apache/commons/text/matcher/StringMatcher;
.super Ljava/lang/Object;
.source "StringMatcher.java"


# virtual methods
.method public andThen(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/matcher/StringMatcher;
    .registers 5

    .line 37
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    const/4 v1, 0x2

    new-array v1, v1, [Lorg/apache/commons/text/matcher/StringMatcher;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->andMatcher([Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object p1

    return-object p1
.end method

.method public isMatch(Ljava/lang/CharSequence;I)I
    .registers 5

    const/4 v0, 0x0

    .line 115
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-interface {p0, p1, p2, v0, v1}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch(Ljava/lang/CharSequence;III)I

    move-result p1

    return p1
.end method

.method public isMatch(Ljava/lang/CharSequence;III)I
    .registers 5

    .line 146
    invoke-static {p1}, Lorg/apache/commons/lang3/CharSequenceUtils;->toCharArray(Ljava/lang/CharSequence;)[C

    move-result-object p1

    invoke-interface {p0, p1, p2, p4, p4}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result p1

    return p1
.end method

.method public isMatch([CI)I
    .registers 5

    const/4 v0, 0x0

    .line 62
    array-length v1, p1

    invoke-interface {p0, p1, p2, v0, v1}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result p1

    return p1
.end method

.method public abstract isMatch([CIII)I
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
