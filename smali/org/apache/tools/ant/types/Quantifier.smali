###### Class org.apache.tools.ant.types.Quantifier (org.apache.tools.ant.types.Quantifier)
.class public Lorg/apache/tools/ant/types/Quantifier;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Quantifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/Quantifier$Predicate;
    }
.end annotation


# static fields
.field public static final ALL:Lorg/apache/tools/ant/types/Quantifier;

.field public static final ANY:Lorg/apache/tools/ant/types/Quantifier;

.field public static final MAJORITY:Lorg/apache/tools/ant/types/Quantifier;

.field public static final NONE:Lorg/apache/tools/ant/types/Quantifier;

.field public static final ONE:Lorg/apache/tools/ant/types/Quantifier;

.field private static final VALUES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 46
    invoke-static {}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->values()[Lorg/apache/tools/ant/types/Quantifier$Predicate;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/Quantifier$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Quantifier$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/Quantifier$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Quantifier$$ExternalSyntheticLambda1;-><init>()V

    .line 47
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/Quantifier$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/Quantifier$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->VALUES:[Ljava/lang/String;

    .line 50
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    sget-object v1, Lorg/apache/tools/ant/types/Quantifier$Predicate;->ALL:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Lorg/apache/tools/ant/types/Quantifier$Predicate;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->ALL:Lorg/apache/tools/ant/types/Quantifier;

    .line 53
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    sget-object v1, Lorg/apache/tools/ant/types/Quantifier$Predicate;->ANY:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Lorg/apache/tools/ant/types/Quantifier$Predicate;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->ANY:Lorg/apache/tools/ant/types/Quantifier;

    .line 56
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    sget-object v1, Lorg/apache/tools/ant/types/Quantifier$Predicate;->ONE:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Lorg/apache/tools/ant/types/Quantifier$Predicate;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->ONE:Lorg/apache/tools/ant/types/Quantifier;

    .line 59
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    sget-object v1, Lorg/apache/tools/ant/types/Quantifier$Predicate;->MAJORITY:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Lorg/apache/tools/ant/types/Quantifier$Predicate;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->MAJORITY:Lorg/apache/tools/ant/types/Quantifier;

    .line 63
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    sget-object v1, Lorg/apache/tools/ant/types/Quantifier$Predicate;->NONE:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Lorg/apache/tools/ant/types/Quantifier$Predicate;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->NONE:Lorg/apache/tools/ant/types/Quantifier;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 126
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 133
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    .line 134
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Quantifier;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Lorg/apache/tools/ant/types/Quantifier$Predicate;)V
    .registers 2

    .line 137
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    .line 138
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->getNames()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Quantifier;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$static$0(I)[Ljava/lang/String;
    .registers 1

    .line 47
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public evaluate(II)Z
    .registers 5

    .line 172
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Quantifier;->getIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_14

    .line 176
    sget-object v1, Lorg/apache/tools/ant/types/Quantifier;->VALUES:[Ljava/lang/String;

    aget-object v0, v1, v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->get(Ljava/lang/String;)Lorg/apache/tools/ant/types/Quantifier$Predicate;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->eval(II)Z

    move-result p1

    return p1

    .line 174
    :cond_14
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "Quantifier value not set."

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public evaluate([Z)Z
    .registers 6

    .line 157
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v1, v0, :cond_e

    aget-boolean v3, p1, v1

    if-eqz v3, :cond_b

    add-int/lit8 v2, v2, 0x1

    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 162
    :cond_e
    array-length p1, p1

    sub-int/2addr p1, v2

    invoke-virtual {p0, v2, p1}, Lorg/apache/tools/ant/types/Quantifier;->evaluate(II)Z

    move-result p1

    return p1
.end method

.method public getValues()[Ljava/lang/String;
    .registers 2

    .line 147
    sget-object v0, Lorg/apache/tools/ant/types/Quantifier;->VALUES:[Ljava/lang/String;

    return-object v0
.end method

###### Class org.apache.tools.ant.types.Quantifier.AnonymousClass1 (org.apache.tools.ant.types.Quantifier$1)
.class synthetic Lorg/apache/tools/ant/types/Quantifier$1;
.super Ljava/lang/Object;
.source "Quantifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Quantifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.tools.ant.types.Quantifier.Predicate (org.apache.tools.ant.types.Quantifier$Predicate)
.class abstract enum Lorg/apache/tools/ant/types/Quantifier$Predicate;
.super Ljava/lang/Enum;
.source "Quantifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Quantifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x440a
    name = "Predicate"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/tools/ant/types/Quantifier$Predicate;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field public static final enum ALL:Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field public static final enum ANY:Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field public static final enum MAJORITY:Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field public static final enum NONE:Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field public static final enum ONE:Lorg/apache/tools/ant/types/Quantifier$Predicate;


# instance fields
.field final names:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private static synthetic $values()[Lorg/apache/tools/ant/types/Quantifier$Predicate;
    .registers 3

    const/4 v0, 0x5

    new-array v0, v0, [Lorg/apache/tools/ant/types/Quantifier$Predicate;

    const/4 v1, 0x0

    .line 65
    sget-object v2, Lorg/apache/tools/ant/types/Quantifier$Predicate;->ALL:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/apache/tools/ant/types/Quantifier$Predicate;->ANY:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lorg/apache/tools/ant/types/Quantifier$Predicate;->ONE:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lorg/apache/tools/ant/types/Quantifier$Predicate;->MAJORITY:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lorg/apache/tools/ant/types/Quantifier$Predicate;->NONE:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 6

    .line 66
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$Predicate$1;

    const-string v1, "each"

    const-string v2, "every"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "ALL"

    const/4 v3, 0x0

    const-string v4, "all"

    invoke-direct {v0, v2, v3, v4, v1}, Lorg/apache/tools/ant/types/Quantifier$Predicate$1;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier$Predicate;->ALL:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 73
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$Predicate$2;

    const-string v1, "some"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "ANY"

    const/4 v4, 0x1

    const-string v5, "any"

    invoke-direct {v0, v2, v4, v5, v1}, Lorg/apache/tools/ant/types/Quantifier$Predicate$2;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier$Predicate;->ANY:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 80
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$Predicate$3;

    const-string v1, "one"

    new-array v2, v3, [Ljava/lang/String;

    const-string v4, "ONE"

    const/4 v5, 0x2

    invoke-direct {v0, v4, v5, v1, v2}, Lorg/apache/tools/ant/types/Quantifier$Predicate$3;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier$Predicate;->ONE:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 87
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$Predicate$4;

    const-string v1, "most"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "MAJORITY"

    const/4 v4, 0x3

    const-string v5, "majority"

    invoke-direct {v0, v2, v4, v5, v1}, Lorg/apache/tools/ant/types/Quantifier$Predicate$4;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier$Predicate;->MAJORITY:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 94
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$Predicate$5;

    const-string v1, "none"

    new-array v2, v3, [Ljava/lang/String;

    const-string v3, "NONE"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/apache/tools/ant/types/Quantifier$Predicate$5;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier$Predicate;->NONE:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 65
    invoke-static {}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->$values()[Lorg/apache/tools/ant/types/Quantifier$Predicate;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier$Predicate;->$VALUES:[Lorg/apache/tools/ant/types/Quantifier$Predicate;

    return-void
.end method

.method private varargs constructor <init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 109
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 110
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 111
    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 112
    invoke-static {p1, p4}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 113
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/types/Quantifier$Predicate;->names:Ljava/util/Set;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Lorg/apache/tools/ant/types/Quantifier$1;)V
    .registers 6

    .line 65
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/apache/tools/ant/types/Quantifier$Predicate;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method static get(Ljava/lang/String;)Lorg/apache/tools/ant/types/Quantifier$Predicate;
    .registers 3

    .line 102
    invoke-static {}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->values()[Lorg/apache/tools/ant/types/Quantifier$Predicate;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 103
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    .line 104
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/types/Quantifier$Predicate;

    return-object p0
.end method

.method static synthetic lambda$get$0(Ljava/lang/String;Lorg/apache/tools/ant/types/Quantifier$Predicate;)Z
    .registers 2

    .line 102
    iget-object p1, p1, Lorg/apache/tools/ant/types/Quantifier$Predicate;->names:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$get$1(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;
    .registers 2

    .line 104
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/tools/ant/types/Quantifier$Predicate;
    .registers 2

    .line 65
    const-class v0, Lorg/apache/tools/ant/types/Quantifier$Predicate;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/types/Quantifier$Predicate;

    return-object p0
.end method

.method public static values()[Lorg/apache/tools/ant/types/Quantifier$Predicate;
    .registers 1

    .line 65
    sget-object v0, Lorg/apache/tools/ant/types/Quantifier$Predicate;->$VALUES:[Lorg/apache/tools/ant/types/Quantifier$Predicate;

    invoke-virtual {v0}, [Lorg/apache/tools/ant/types/Quantifier$Predicate;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/tools/ant/types/Quantifier$Predicate;

    return-object v0
.end method


# virtual methods
.method abstract eval(II)Z
.end method

.method getNames()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lorg/apache/tools/ant/types/Quantifier$Predicate;->names:Ljava/util/Set;

    return-object v0
.end method

###### Class org.apache.tools.ant.types.Quantifier.Predicate.AnonymousClass1 (org.apache.tools.ant.types.Quantifier$Predicate$1)
.class final enum Lorg/apache/tools/ant/types/Quantifier$Predicate$1;
.super Lorg/apache/tools/ant/types/Quantifier$Predicate;
.source "Quantifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Quantifier$Predicate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4010
    name = null
.end annotation


# direct methods
.method varargs constructor <init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 66
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/types/Quantifier$Predicate;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Lorg/apache/tools/ant/types/Quantifier$1;)V

    return-void
.end method


# virtual methods
.method eval(II)Z
    .registers 3

    if-nez p2, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    return p1
.end method

###### Class org.apache.tools.ant.types.Quantifier.Predicate.AnonymousClass2 (org.apache.tools.ant.types.Quantifier$Predicate$2)
.class final enum Lorg/apache/tools/ant/types/Quantifier$Predicate$2;
.super Lorg/apache/tools/ant/types/Quantifier$Predicate;
.source "Quantifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Quantifier$Predicate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4010
    name = null
.end annotation


# direct methods
.method varargs constructor <init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 73
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/types/Quantifier$Predicate;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Lorg/apache/tools/ant/types/Quantifier$1;)V

    return-void
.end method


# virtual methods
.method eval(II)Z
    .registers 3

    if-lez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    return p1
.end method

###### Class org.apache.tools.ant.types.Quantifier.Predicate.AnonymousClass3 (org.apache.tools.ant.types.Quantifier$Predicate$3)
.class final enum Lorg/apache/tools/ant/types/Quantifier$Predicate$3;
.super Lorg/apache/tools/ant/types/Quantifier$Predicate;
.source "Quantifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Quantifier$Predicate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4010
    name = null
.end annotation


# direct methods
.method varargs constructor <init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 80
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/types/Quantifier$Predicate;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Lorg/apache/tools/ant/types/Quantifier$1;)V

    return-void
.end method


# virtual methods
.method eval(II)Z
    .registers 3

    const/4 p2, 0x1

    if-ne p1, p2, :cond_4

    goto :goto_5

    :cond_4
    const/4 p2, 0x0

    :goto_5
    return p2
.end method

###### Class org.apache.tools.ant.types.Quantifier.Predicate.AnonymousClass4 (org.apache.tools.ant.types.Quantifier$Predicate$4)
.class final enum Lorg/apache/tools/ant/types/Quantifier$Predicate$4;
.super Lorg/apache/tools/ant/types/Quantifier$Predicate;
.source "Quantifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Quantifier$Predicate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4010
    name = null
.end annotation


# direct methods
.method varargs constructor <init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 87
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/types/Quantifier$Predicate;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Lorg/apache/tools/ant/types/Quantifier$1;)V

    return-void
.end method


# virtual methods
.method eval(II)Z
    .registers 3

    if-le p1, p2, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    return p1
.end method

###### Class org.apache.tools.ant.types.Quantifier.Predicate.AnonymousClass5 (org.apache.tools.ant.types.Quantifier$Predicate$5)
.class final enum Lorg/apache/tools/ant/types/Quantifier$Predicate$5;
.super Lorg/apache/tools/ant/types/Quantifier$Predicate;
.source "Quantifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Quantifier$Predicate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4010
    name = null
.end annotation


# direct methods
.method varargs constructor <init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 94
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/types/Quantifier$Predicate;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Lorg/apache/tools/ant/types/Quantifier$1;)V

    return-void
.end method


# virtual methods
.method eval(II)Z
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    return p1
.end method

###### Class org.apache.tools.ant.types.Quantifier$Predicate$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.Quantifier$Predicate$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    check-cast p1, Lorg/apache/tools/ant/types/Quantifier$Predicate;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->lambda$get$0(Ljava/lang/String;Lorg/apache/tools/ant/types/Quantifier$Predicate;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.types.Quantifier$Predicate$$ExternalSyntheticLambda1 (org.apache.tools.ant.types.Quantifier$Predicate$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/apache/tools/ant/types/Quantifier$Predicate$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    invoke-static {v0}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->lambda$get$1(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.types.Quantifier$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.Quantifier$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/Quantifier$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/types/Quantifier$Predicate;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->getNames()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.Quantifier$$ExternalSyntheticLambda1 (org.apache.tools.ant.types.Quantifier$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/types/Quantifier$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.Quantifier$$ExternalSyntheticLambda2 (org.apache.tools.ant.types.Quantifier$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/types/Quantifier$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/types/Quantifier;->lambda$static$0(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
