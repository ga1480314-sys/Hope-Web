###### Class org.apache.commons.text.translate.NumericEntityUnescaper (org.apache.commons.text.translate.NumericEntityUnescaper)
.class public Lorg/apache/commons/text/translate/NumericEntityUnescaper;
.super Lorg/apache/commons/text/translate/CharSequenceTranslator;
.source "NumericEntityUnescaper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;
    }
.end annotation


# static fields
.field private static final DEFAULT_OPTIONS:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final options:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 57
    sget-object v0, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;->semiColonRequired:Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    .line 58
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/text/translate/NumericEntityUnescaper;->DEFAULT_OPTIONS:Ljava/util/EnumSet;

    return-void
.end method

.method public varargs constructor <init>([Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;)V
    .registers 3

    .line 79
    invoke-direct {p0}, Lorg/apache/commons/text/translate/CharSequenceTranslator;-><init>()V

    .line 80
    invoke-static {p1}, Lorg/apache/commons/lang3/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object p1, Lorg/apache/commons/text/translate/NumericEntityUnescaper;->DEFAULT_OPTIONS:Ljava/util/EnumSet;

    goto :goto_14

    :cond_c
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    :goto_14
    iput-object p1, p0, Lorg/apache/commons/text/translate/NumericEntityUnescaper;->options:Ljava/util/EnumSet;

    return-void
.end method


# virtual methods
.method public isSet(Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;)Z
    .registers 3

    .line 90
    iget-object v0, p0, Lorg/apache/commons/text/translate/NumericEntityUnescaper;->options:Ljava/util/EnumSet;

    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public translate(Ljava/lang/CharSequence;ILjava/io/Writer;)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 100
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x26

    const/4 v3, 0x0

    if-ne v1, v2, :cond_ce

    add-int/lit8 v1, v0, -0x2

    if-ge p2, v1, :cond_ce

    add-int/lit8 v1, p2, 0x1

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x23

    if-ne v1, v2, :cond_ce

    add-int/lit8 p2, p2, 0x2

    .line 104
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x78

    const/4 v4, 0x1

    if-eq v1, v2, :cond_2d

    const/16 v2, 0x58

    if-ne v1, v2, :cond_2b

    goto :goto_2d

    :cond_2b
    move v1, v3

    goto :goto_33

    :cond_2d
    :goto_2d
    add-int/lit8 p2, p2, 0x1

    if-ne p2, v0, :cond_32

    return v3

    :cond_32
    move v1, v4

    :goto_33
    move v2, p2

    :goto_34
    if-ge v2, v0, :cond_69

    .line 117
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x30

    if-lt v5, v6, :cond_46

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x39

    if-le v5, v6, :cond_66

    .line 118
    :cond_46
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x61

    if-lt v5, v6, :cond_56

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x66

    if-le v5, v6, :cond_66

    .line 119
    :cond_56
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x41

    if-lt v5, v6, :cond_69

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0x46

    if-gt v5, v6, :cond_69

    :cond_66
    add-int/lit8 v2, v2, 0x1

    goto :goto_34

    :cond_69
    if-eq v2, v0, :cond_75

    .line 123
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v5, 0x3b

    if-ne v0, v5, :cond_75

    move v0, v4

    goto :goto_76

    :cond_75
    move v0, v3

    :goto_76
    if-nez v0, :cond_92

    .line 126
    sget-object v5, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;->semiColonRequired:Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    invoke-virtual {p0, v5}, Lorg/apache/commons/text/translate/NumericEntityUnescaper;->isSet(Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;)Z

    move-result v5

    if-eqz v5, :cond_81

    return v3

    .line 129
    :cond_81
    sget-object v5, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;->errorIfNoSemiColon:Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    invoke-virtual {p0, v5}, Lorg/apache/commons/text/translate/NumericEntityUnescaper;->isSet(Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;)Z

    move-result v5

    if-nez v5, :cond_8a

    goto :goto_92

    .line 130
    :cond_8a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Semi-colon required at end of numeric entity"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_92
    :goto_92
    if-eqz v1, :cond_a3

    .line 137
    :try_start_94
    invoke-interface {p1, p2, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v5, 0x10

    invoke-static {p1, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    goto :goto_b1

    .line 139
    :cond_a3
    invoke-interface {p1, p2, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v5, 0xa

    invoke-static {p1, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1
    :try_end_b1
    .catch Ljava/lang/NumberFormatException; {:try_start_94 .. :try_end_b1} :catch_ce

    :goto_b1
    const v5, 0xffff

    if-le p1, v5, :cond_c5

    .line 146
    invoke-static {p1}, Ljava/lang/Character;->toChars(I)[C

    move-result-object p1

    .line 147
    aget-char v3, p1, v3

    invoke-virtual {p3, v3}, Ljava/io/Writer;->write(I)V

    .line 148
    aget-char p1, p1, v4

    invoke-virtual {p3, p1}, Ljava/io/Writer;->write(I)V

    goto :goto_c8

    .line 150
    :cond_c5
    invoke-virtual {p3, p1}, Ljava/io/Writer;->write(I)V

    :goto_c8
    add-int/lit8 v2, v2, 0x2

    sub-int/2addr v2, p2

    add-int/2addr v2, v1

    add-int/2addr v2, v0

    return v2

    :catch_ce
    :cond_ce
    return v3
.end method

###### Class org.apache.commons.text.translate.NumericEntityUnescaper.OPTION (org.apache.commons.text.translate.NumericEntityUnescaper$OPTION)
.class public final enum Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;
.super Ljava/lang/Enum;
.source "NumericEntityUnescaper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/translate/NumericEntityUnescaper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OPTION"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

.field public static final enum errorIfNoSemiColon:Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

.field public static final enum semiColonOptional:Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

.field public static final enum semiColonRequired:Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 43
    new-instance v0, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    const-string v1, "semiColonRequired"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;->semiColonRequired:Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    .line 48
    new-instance v1, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    const-string v3, "semiColonOptional"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;->semiColonOptional:Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    .line 53
    new-instance v3, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    const-string v5, "errorIfNoSemiColon"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;->errorIfNoSemiColon:Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 38
    sput-object v5, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;->$VALUES:[Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;
    .registers 2

    .line 38
    const-class v0, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    return-object p0
.end method

.method public static values()[Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;
    .registers 1

    .line 38
    sget-object v0, Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;->$VALUES:[Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    invoke-virtual {v0}, [Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/commons/text/translate/NumericEntityUnescaper$OPTION;

    return-object v0
.end method
