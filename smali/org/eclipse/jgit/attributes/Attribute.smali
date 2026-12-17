###### Class org.eclipse.jgit.attributes.Attribute (org.eclipse.jgit.attributes.Attribute)
.class public final Lorg/eclipse/jgit/attributes/Attribute;
.super Ljava/lang/Object;
.source "Attribute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/attributes/Attribute$State;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State:[I


# instance fields
.field private final key:Ljava/lang/String;

.field private final state:Lorg/eclipse/jgit/attributes/Attribute$State;

.field private final value:Ljava/lang/String;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State()[I
    .registers 3

    .line 31
    sget-object v0, Lorg/eclipse/jgit/attributes/Attribute;->$SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/attributes/Attribute$State;->values()[Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/attributes/Attribute$State;->CUSTOM:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/attributes/Attribute$State;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/attributes/Attribute$State;->SET:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/attributes/Attribute$State;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSET:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/attributes/Attribute$State;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSPECIFIED:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/attributes/Attribute$State;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/attributes/Attribute;->$SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State:[I

    return-object v0
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 97
    sget-object v0, Lorg/eclipse/jgit/attributes/Attribute$State;->CUSTOM:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-direct {p0, p1, v0, p2}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;)V
    .registers 4

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;Ljava/lang/String;)V
    .registers 4

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_16

    if-eqz p2, :cond_e

    .line 83
    iput-object p1, p0, Lorg/eclipse/jgit/attributes/Attribute;->key:Ljava/lang/String;

    .line 84
    iput-object p2, p0, Lorg/eclipse/jgit/attributes/Attribute;->state:Lorg/eclipse/jgit/attributes/Attribute$State;

    .line 85
    iput-object p3, p0, Lorg/eclipse/jgit/attributes/Attribute;->value:Ljava/lang/String;

    return-void

    .line 80
    :cond_e
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "The state of an attribute should not be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 77
    :cond_16
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "The key of an attribute should not be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 105
    :cond_4
    instance-of v1, p1, Lorg/eclipse/jgit/attributes/Attribute;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 107
    :cond_a
    check-cast p1, Lorg/eclipse/jgit/attributes/Attribute;

    .line 108
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attribute;->key:Ljava/lang/String;

    iget-object v3, p1, Lorg/eclipse/jgit/attributes/Attribute;->key:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    .line 110
    :cond_17
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attribute;->state:Lorg/eclipse/jgit/attributes/Attribute$State;

    iget-object v3, p1, Lorg/eclipse/jgit/attributes/Attribute;->state:Lorg/eclipse/jgit/attributes/Attribute$State;

    if-eq v1, v3, :cond_1e

    return v2

    .line 112
    :cond_1e
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attribute;->value:Ljava/lang/String;

    if-nez v1, :cond_27

    .line 113
    iget-object p1, p1, Lorg/eclipse/jgit/attributes/Attribute;->value:Ljava/lang/String;

    if-eqz p1, :cond_30

    return v2

    .line 115
    :cond_27
    iget-object p1, p1, Lorg/eclipse/jgit/attributes/Attribute;->value:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_30

    return v2

    :cond_30
    return v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 2

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attribute;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getState()Lorg/eclipse/jgit/attributes/Attribute$State;
    .registers 2

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attribute;->state:Lorg/eclipse/jgit/attributes/Attribute$State;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .registers 2

    .line 144
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attribute;->value:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    .line 152
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attribute;->key:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 153
    iget-object v2, p0, Lorg/eclipse/jgit/attributes/Attribute;->state:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-virtual {v2}, Lorg/eclipse/jgit/attributes/Attribute$State;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 154
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attribute;->value:Ljava/lang/String;

    if-nez v1, :cond_18

    const/4 v1, 0x0

    goto :goto_1c

    :cond_18
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1c
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 161
    invoke-static {}, Lorg/eclipse/jgit/attributes/Attribute;->$SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State()[I

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attribute;->state:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/attributes/Attribute$State;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_55

    const/4 v1, 0x2

    if-eq v0, v1, :cond_43

    const/4 v1, 0x3

    if-eq v0, v1, :cond_31

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attribute;->key:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attribute;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 167
    :cond_31
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "!"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attribute;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 165
    :cond_43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attribute;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 163
    :cond_55
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attribute;->key:Ljava/lang/String;

    return-object v0
.end method

###### Class org.eclipse.jgit.attributes.Attribute.State (org.eclipse.jgit.attributes.Attribute$State)
.class public final enum Lorg/eclipse/jgit/attributes/Attribute$State;
.super Ljava/lang/Enum;
.source "Attribute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/attributes/Attribute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/attributes/Attribute$State;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CUSTOM:Lorg/eclipse/jgit/attributes/Attribute$State;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/attributes/Attribute$State;

.field public static final enum SET:Lorg/eclipse/jgit/attributes/Attribute$State;

.field public static final enum UNSET:Lorg/eclipse/jgit/attributes/Attribute$State;

.field public static final enum UNSPECIFIED:Lorg/eclipse/jgit/attributes/Attribute$State;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 38
    new-instance v0, Lorg/eclipse/jgit/attributes/Attribute$State;

    const-string v1, "SET"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/attributes/Attribute$State;-><init>(Ljava/lang/String;I)V

    .line 39
    sput-object v0, Lorg/eclipse/jgit/attributes/Attribute$State;->SET:Lorg/eclipse/jgit/attributes/Attribute$State;

    .line 41
    new-instance v1, Lorg/eclipse/jgit/attributes/Attribute$State;

    const-string v3, "UNSET"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/attributes/Attribute$State;-><init>(Ljava/lang/String;I)V

    .line 42
    sput-object v1, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSET:Lorg/eclipse/jgit/attributes/Attribute$State;

    .line 44
    new-instance v3, Lorg/eclipse/jgit/attributes/Attribute$State;

    const-string v5, "UNSPECIFIED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/attributes/Attribute$State;-><init>(Ljava/lang/String;I)V

    .line 49
    sput-object v3, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSPECIFIED:Lorg/eclipse/jgit/attributes/Attribute$State;

    .line 51
    new-instance v5, Lorg/eclipse/jgit/attributes/Attribute$State;

    const-string v7, "CUSTOM"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/attributes/Attribute$State;-><init>(Ljava/lang/String;I)V

    .line 52
    sput-object v5, Lorg/eclipse/jgit/attributes/Attribute$State;->CUSTOM:Lorg/eclipse/jgit/attributes/Attribute$State;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/attributes/Attribute$State;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 37
    sput-object v7, Lorg/eclipse/jgit/attributes/Attribute$State;->ENUM$VALUES:[Lorg/eclipse/jgit/attributes/Attribute$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute$State;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/attributes/Attribute$State;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/attributes/Attribute$State;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/attributes/Attribute$State;->ENUM$VALUES:[Lorg/eclipse/jgit/attributes/Attribute$State;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/attributes/Attribute$State;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
