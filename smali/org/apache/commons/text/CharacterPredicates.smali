###### Class org.apache.commons.text.CharacterPredicates (org.apache.commons.text.CharacterPredicates)
.class public abstract enum Lorg/apache/commons/text/CharacterPredicates;
.super Ljava/lang/Enum;
.source "CharacterPredicates.java"

# interfaces
.implements Lorg/apache/commons/text/CharacterPredicate;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/commons/text/CharacterPredicates;",
        ">;",
        "Lorg/apache/commons/text/CharacterPredicate;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/commons/text/CharacterPredicates;

.field public static final enum ARABIC_NUMERALS:Lorg/apache/commons/text/CharacterPredicates;

.field public static final enum ASCII_ALPHA_NUMERALS:Lorg/apache/commons/text/CharacterPredicates;

.field public static final enum ASCII_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

.field public static final enum ASCII_LOWERCASE_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

.field public static final enum ASCII_UPPERCASE_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

.field public static final enum DIGITS:Lorg/apache/commons/text/CharacterPredicates;

.field public static final enum LETTERS:Lorg/apache/commons/text/CharacterPredicates;


# direct methods
.method static constructor <clinit>()V
    .registers 15

    .line 32
    new-instance v0, Lorg/apache/commons/text/CharacterPredicates$1;

    const-string v1, "LETTERS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/apache/commons/text/CharacterPredicates$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/commons/text/CharacterPredicates;->LETTERS:Lorg/apache/commons/text/CharacterPredicates;

    .line 44
    new-instance v1, Lorg/apache/commons/text/CharacterPredicates$2;

    const-string v3, "DIGITS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/apache/commons/text/CharacterPredicates$2;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/apache/commons/text/CharacterPredicates;->DIGITS:Lorg/apache/commons/text/CharacterPredicates;

    .line 56
    new-instance v3, Lorg/apache/commons/text/CharacterPredicates$3;

    const-string v5, "ARABIC_NUMERALS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/apache/commons/text/CharacterPredicates$3;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/apache/commons/text/CharacterPredicates;->ARABIC_NUMERALS:Lorg/apache/commons/text/CharacterPredicates;

    .line 68
    new-instance v5, Lorg/apache/commons/text/CharacterPredicates$4;

    const-string v7, "ASCII_LOWERCASE_LETTERS"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/apache/commons/text/CharacterPredicates$4;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/apache/commons/text/CharacterPredicates;->ASCII_LOWERCASE_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

    .line 80
    new-instance v7, Lorg/apache/commons/text/CharacterPredicates$5;

    const-string v9, "ASCII_UPPERCASE_LETTERS"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/apache/commons/text/CharacterPredicates$5;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lorg/apache/commons/text/CharacterPredicates;->ASCII_UPPERCASE_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

    .line 92
    new-instance v9, Lorg/apache/commons/text/CharacterPredicates$6;

    const-string v11, "ASCII_LETTERS"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/apache/commons/text/CharacterPredicates$6;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lorg/apache/commons/text/CharacterPredicates;->ASCII_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

    .line 104
    new-instance v11, Lorg/apache/commons/text/CharacterPredicates$7;

    const-string v13, "ASCII_ALPHA_NUMERALS"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/apache/commons/text/CharacterPredicates$7;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lorg/apache/commons/text/CharacterPredicates;->ASCII_ALPHA_NUMERALS:Lorg/apache/commons/text/CharacterPredicates;

    const/4 v13, 0x7

    new-array v13, v13, [Lorg/apache/commons/text/CharacterPredicates;

    aput-object v0, v13, v2

    aput-object v1, v13, v4

    aput-object v3, v13, v6

    aput-object v5, v13, v8

    aput-object v7, v13, v10

    aput-object v9, v13, v12

    aput-object v11, v13, v14

    .line 25
    sput-object v13, Lorg/apache/commons/text/CharacterPredicates;->$VALUES:[Lorg/apache/commons/text/CharacterPredicates;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILorg/apache/commons/text/CharacterPredicates$1;)V
    .registers 4

    .line 25
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/CharacterPredicates;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/commons/text/CharacterPredicates;
    .registers 2

    .line 25
    const-class v0, Lorg/apache/commons/text/CharacterPredicates;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/commons/text/CharacterPredicates;

    return-object p0
.end method

.method public static values()[Lorg/apache/commons/text/CharacterPredicates;
    .registers 1

    .line 25
    sget-object v0, Lorg/apache/commons/text/CharacterPredicates;->$VALUES:[Lorg/apache/commons/text/CharacterPredicates;

    invoke-virtual {v0}, [Lorg/apache/commons/text/CharacterPredicates;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/commons/text/CharacterPredicates;

    return-object v0
.end method

###### Class org.apache.commons.text.CharacterPredicates.AnonymousClass1 (org.apache.commons.text.CharacterPredicates$1)
.class final enum Lorg/apache/commons/text/CharacterPredicates$1;
.super Lorg/apache/commons/text/CharacterPredicates;
.source "CharacterPredicates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/CharacterPredicates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/text/CharacterPredicates;-><init>(Ljava/lang/String;ILorg/apache/commons/text/CharacterPredicates$1;)V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .registers 2

    .line 35
    invoke-static {p1}, Ljava/lang/Character;->isLetter(I)Z

    move-result p1

    return p1
.end method

###### Class org.apache.commons.text.CharacterPredicates.AnonymousClass2 (org.apache.commons.text.CharacterPredicates$2)
.class final enum Lorg/apache/commons/text/CharacterPredicates$2;
.super Lorg/apache/commons/text/CharacterPredicates;
.source "CharacterPredicates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/CharacterPredicates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/text/CharacterPredicates;-><init>(Ljava/lang/String;ILorg/apache/commons/text/CharacterPredicates$1;)V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .registers 2

    .line 47
    invoke-static {p1}, Ljava/lang/Character;->isDigit(I)Z

    move-result p1

    return p1
.end method

###### Class org.apache.commons.text.CharacterPredicates.AnonymousClass3 (org.apache.commons.text.CharacterPredicates$3)
.class final enum Lorg/apache/commons/text/CharacterPredicates$3;
.super Lorg/apache/commons/text/CharacterPredicates;
.source "CharacterPredicates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/CharacterPredicates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 56
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/text/CharacterPredicates;-><init>(Ljava/lang/String;ILorg/apache/commons/text/CharacterPredicates$1;)V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .registers 3

    const/16 v0, 0x30

    if-lt p1, v0, :cond_a

    const/16 v0, 0x39

    if-gt p1, v0, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method

###### Class org.apache.commons.text.CharacterPredicates.AnonymousClass4 (org.apache.commons.text.CharacterPredicates$4)
.class final enum Lorg/apache/commons/text/CharacterPredicates$4;
.super Lorg/apache/commons/text/CharacterPredicates;
.source "CharacterPredicates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/CharacterPredicates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 68
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/text/CharacterPredicates;-><init>(Ljava/lang/String;ILorg/apache/commons/text/CharacterPredicates$1;)V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .registers 3

    const/16 v0, 0x61

    if-lt p1, v0, :cond_a

    const/16 v0, 0x7a

    if-gt p1, v0, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method

###### Class org.apache.commons.text.CharacterPredicates.AnonymousClass5 (org.apache.commons.text.CharacterPredicates$5)
.class final enum Lorg/apache/commons/text/CharacterPredicates$5;
.super Lorg/apache/commons/text/CharacterPredicates;
.source "CharacterPredicates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/CharacterPredicates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 80
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/text/CharacterPredicates;-><init>(Ljava/lang/String;ILorg/apache/commons/text/CharacterPredicates$1;)V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .registers 3

    const/16 v0, 0x41

    if-lt p1, v0, :cond_a

    const/16 v0, 0x5a

    if-gt p1, v0, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method

###### Class org.apache.commons.text.CharacterPredicates.AnonymousClass6 (org.apache.commons.text.CharacterPredicates$6)
.class final enum Lorg/apache/commons/text/CharacterPredicates$6;
.super Lorg/apache/commons/text/CharacterPredicates;
.source "CharacterPredicates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/CharacterPredicates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 92
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/text/CharacterPredicates;-><init>(Ljava/lang/String;ILorg/apache/commons/text/CharacterPredicates$1;)V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .registers 3

    .line 95
    sget-object v0, Lorg/apache/commons/text/CharacterPredicates$6;->ASCII_LOWERCASE_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/CharacterPredicates;->test(I)Z

    move-result v0

    if-nez v0, :cond_13

    sget-object v0, Lorg/apache/commons/text/CharacterPredicates$6;->ASCII_UPPERCASE_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/CharacterPredicates;->test(I)Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_13

    :cond_11
    const/4 p1, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p1, 0x1

    :goto_14
    return p1
.end method

###### Class org.apache.commons.text.CharacterPredicates.AnonymousClass7 (org.apache.commons.text.CharacterPredicates$7)
.class final enum Lorg/apache/commons/text/CharacterPredicates$7;
.super Lorg/apache/commons/text/CharacterPredicates;
.source "CharacterPredicates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/CharacterPredicates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 104
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/text/CharacterPredicates;-><init>(Ljava/lang/String;ILorg/apache/commons/text/CharacterPredicates$1;)V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .registers 3

    .line 107
    sget-object v0, Lorg/apache/commons/text/CharacterPredicates$7;->ASCII_LOWERCASE_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/CharacterPredicates;->test(I)Z

    move-result v0

    if-nez v0, :cond_1b

    sget-object v0, Lorg/apache/commons/text/CharacterPredicates$7;->ASCII_UPPERCASE_LETTERS:Lorg/apache/commons/text/CharacterPredicates;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/CharacterPredicates;->test(I)Z

    move-result v0

    if-nez v0, :cond_1b

    sget-object v0, Lorg/apache/commons/text/CharacterPredicates$7;->ARABIC_NUMERALS:Lorg/apache/commons/text/CharacterPredicates;

    .line 108
    invoke-virtual {v0, p1}, Lorg/apache/commons/text/CharacterPredicates;->test(I)Z

    move-result p1

    if-eqz p1, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p1, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p1, 0x1

    :goto_1c
    return p1
.end method
