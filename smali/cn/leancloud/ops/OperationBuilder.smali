###### Class cn.leancloud.ops.OperationBuilder (cn.leancloud.ops.OperationBuilder)
.class public Lcn/leancloud/ops/OperationBuilder;
.super Ljava/lang/Object;
.source "OperationBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/ops/OperationBuilder$OperationType;
    }
.end annotation


# static fields
.field public static final gBuilder:Lcn/leancloud/ops/OperationBuilder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 19
    new-instance v0, Lcn/leancloud/ops/OperationBuilder;

    invoke-direct {v0}, Lcn/leancloud/ops/OperationBuilder;-><init>()V

    sput-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;
    .registers 5

    .line 25
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    invoke-virtual {p1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_60

    .line 66
    new-instance p1, Lcn/leancloud/ops/NullOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/NullOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 63
    :pswitch_11
    new-instance p1, Lcn/leancloud/ops/CompoundOperation;

    invoke-direct {p1, p2}, Lcn/leancloud/ops/CompoundOperation;-><init>(Ljava/lang/String;)V

    goto :goto_5e

    .line 60
    :pswitch_17
    new-instance p1, Lcn/leancloud/ops/BitXOROperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/BitXOROperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 57
    :pswitch_1d
    new-instance p1, Lcn/leancloud/ops/BitOrOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/BitOrOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 54
    :pswitch_23
    new-instance p1, Lcn/leancloud/ops/BitAndOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/BitAndOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 51
    :pswitch_29
    new-instance p1, Lcn/leancloud/ops/DecrementOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/DecrementOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 48
    :pswitch_2f
    new-instance p1, Lcn/leancloud/ops/IncrementOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/IncrementOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 45
    :pswitch_35
    new-instance p1, Lcn/leancloud/ops/RemoveRelationOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/RemoveRelationOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 42
    :pswitch_3b
    new-instance p1, Lcn/leancloud/ops/RemoveOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/RemoveOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 39
    :pswitch_41
    new-instance p1, Lcn/leancloud/ops/AddUniqueOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/AddUniqueOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 36
    :pswitch_47
    new-instance p1, Lcn/leancloud/ops/AddRelationOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/AddRelationOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 33
    :pswitch_4d
    new-instance p1, Lcn/leancloud/ops/DeleteOperation;

    invoke-direct {p1, p2}, Lcn/leancloud/ops/DeleteOperation;-><init>(Ljava/lang/String;)V

    goto :goto_5e

    .line 30
    :pswitch_53
    new-instance p1, Lcn/leancloud/ops/SetOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/SetOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5e

    .line 27
    :pswitch_59
    new-instance p1, Lcn/leancloud/ops/AddOperation;

    invoke-direct {p1, p2, p3}, Lcn/leancloud/ops/AddOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_5e
    return-object p1

    nop

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_59
        :pswitch_53
        :pswitch_4d
        :pswitch_47
        :pswitch_41
        :pswitch_3b
        :pswitch_35
        :pswitch_2f
        :pswitch_29
        :pswitch_23
        :pswitch_1d
        :pswitch_17
        :pswitch_11
    .end packed-switch
.end method

###### Class cn.leancloud.ops.OperationBuilder.AnonymousClass1 (cn.leancloud.ops.OperationBuilder$1)
.class synthetic Lcn/leancloud/ops/OperationBuilder$1;
.super Ljava/lang/Object;
.source "OperationBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/ops/OperationBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 25
    invoke-static {}, Lcn/leancloud/ops/OperationBuilder$OperationType;->values()[Lcn/leancloud/ops/OperationBuilder$OperationType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    :try_start_9
    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Add:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Set:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Delete:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->AddRelation:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->AddUnique:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Remove:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    :try_start_49
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->RemoveRelation:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_54} :catch_54

    :catch_54
    :try_start_54
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Increment:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_54 .. :try_end_60} :catch_60

    :catch_60
    :try_start_60
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Decrement:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_6c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_6c} :catch_6c

    :catch_6c
    :try_start_6c
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->BitAnd:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_78
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6c .. :try_end_78} :catch_78

    :catch_78
    :try_start_78
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->BitOr:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_84
    .catch Ljava/lang/NoSuchFieldError; {:try_start_78 .. :try_end_84} :catch_84

    :catch_84
    :try_start_84
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->BitXor:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_90
    .catch Ljava/lang/NoSuchFieldError; {:try_start_84 .. :try_end_90} :catch_90

    :catch_90
    :try_start_90
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$1;->$SwitchMap$cn$leancloud$ops$OperationBuilder$OperationType:[I

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Compound:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v1}, Lcn/leancloud/ops/OperationBuilder$OperationType;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_9c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_90 .. :try_end_9c} :catch_9c

    :catch_9c
    return-void
.end method

###### Class cn.leancloud.ops.OperationBuilder.OperationType (cn.leancloud.ops.OperationBuilder$OperationType)
.class public final enum Lcn/leancloud/ops/OperationBuilder$OperationType;
.super Ljava/lang/Enum;
.source "OperationBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/ops/OperationBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OperationType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/ops/OperationBuilder$OperationType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum Add:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum AddRelation:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum AddUnique:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum BitAnd:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum BitOr:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum BitXor:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum Compound:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum Decrement:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum Delete:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum Increment:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum Remove:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum RemoveRelation:Lcn/leancloud/ops/OperationBuilder$OperationType;

.field public static final enum Set:Lcn/leancloud/ops/OperationBuilder$OperationType;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 5
    new-instance v0, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v1, "Set"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/ops/OperationBuilder$OperationType;->Set:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 6
    new-instance v1, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v3, "Delete"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Delete:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 7
    new-instance v3, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v5, "Add"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/leancloud/ops/OperationBuilder$OperationType;->Add:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 8
    new-instance v5, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v7, "AddUnique"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcn/leancloud/ops/OperationBuilder$OperationType;->AddUnique:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 9
    new-instance v7, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v9, "Remove"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcn/leancloud/ops/OperationBuilder$OperationType;->Remove:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 10
    new-instance v9, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v11, "AddRelation"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcn/leancloud/ops/OperationBuilder$OperationType;->AddRelation:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 11
    new-instance v11, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v13, "RemoveRelation"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcn/leancloud/ops/OperationBuilder$OperationType;->RemoveRelation:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 12
    new-instance v13, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v15, "Increment"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcn/leancloud/ops/OperationBuilder$OperationType;->Increment:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 13
    new-instance v15, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v14, "Decrement"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcn/leancloud/ops/OperationBuilder$OperationType;->Decrement:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 14
    new-instance v14, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v12, "BitAnd"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcn/leancloud/ops/OperationBuilder$OperationType;->BitAnd:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 15
    new-instance v12, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v10, "BitOr"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcn/leancloud/ops/OperationBuilder$OperationType;->BitOr:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 16
    new-instance v10, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v8, "BitXor"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcn/leancloud/ops/OperationBuilder$OperationType;->BitXor:Lcn/leancloud/ops/OperationBuilder$OperationType;

    .line 17
    new-instance v8, Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v6, "Compound"

    const/16 v4, 0xc

    invoke-direct {v8, v6, v4}, Lcn/leancloud/ops/OperationBuilder$OperationType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcn/leancloud/ops/OperationBuilder$OperationType;->Compound:Lcn/leancloud/ops/OperationBuilder$OperationType;

    const/16 v6, 0xd

    new-array v6, v6, [Lcn/leancloud/ops/OperationBuilder$OperationType;

    aput-object v0, v6, v2

    const/4 v0, 0x1

    aput-object v1, v6, v0

    const/4 v0, 0x2

    aput-object v3, v6, v0

    const/4 v0, 0x3

    aput-object v5, v6, v0

    const/4 v0, 0x4

    aput-object v7, v6, v0

    const/4 v0, 0x5

    aput-object v9, v6, v0

    const/4 v0, 0x6

    aput-object v11, v6, v0

    const/4 v0, 0x7

    aput-object v13, v6, v0

    const/16 v0, 0x8

    aput-object v15, v6, v0

    const/16 v0, 0x9

    aput-object v14, v6, v0

    const/16 v0, 0xa

    aput-object v12, v6, v0

    const/16 v0, 0xb

    aput-object v10, v6, v0

    aput-object v8, v6, v4

    .line 4
    sput-object v6, Lcn/leancloud/ops/OperationBuilder$OperationType;->$VALUES:[Lcn/leancloud/ops/OperationBuilder$OperationType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/ops/OperationBuilder$OperationType;
    .registers 2

    .line 4
    const-class v0, Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/ops/OperationBuilder$OperationType;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/ops/OperationBuilder$OperationType;
    .registers 1

    .line 4
    sget-object v0, Lcn/leancloud/ops/OperationBuilder$OperationType;->$VALUES:[Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0}, [Lcn/leancloud/ops/OperationBuilder$OperationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/ops/OperationBuilder$OperationType;

    return-object v0
.end method
