###### Class cn.leancloud.Transformer (cn.leancloud.Transformer)
.class public Lcn/leancloud/Transformer;
.super Ljava/lang/Object;
.source "Transformer.java"


# static fields
.field private static classnamePattern:Ljava/util/regex/Pattern;

.field private static logger:Lcn/leancloud/LCLogger;

.field private static final subClassesMAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final subClassesReverseMAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    const-class v0, Lcn/leancloud/Transformer;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/Transformer;->logger:Lcn/leancloud/LCLogger;

    const-string v0, "^[a-zA-Z_][a-zA-Z_0-9]*$"

    .line 14
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/leancloud/Transformer;->classnamePattern:Ljava/util/regex/Pattern;

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/leancloud/Transformer;->subClassesMAP:Ljava/util/Map;

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/leancloud/Transformer;->subClassesReverseMAP:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkClassName(Ljava/lang/String;)V
    .registers 2

    .line 98
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 100
    sget-object v0, Lcn/leancloud/Transformer;->classnamePattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_13

    return-void

    .line 101
    :cond_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid class name"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 99
    :cond_1b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Blank class name"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static getSubClass(Ljava/lang/String;)Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 21
    sget-object v0, Lcn/leancloud/Transformer;->subClassesMAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Class;

    return-object p0
.end method

.method public static getSubClassName(Ljava/lang/Class;)Ljava/lang/String;
    .registers 2

    .line 25
    const-class v0, Lcn/leancloud/LCUser;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "_User"

    return-object p0

    .line 27
    :cond_b
    const-class v0, Lcn/leancloud/LCRole;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "_Role"

    return-object p0

    .line 29
    :cond_16
    const-class v0, Lcn/leancloud/LCStatus;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "_Status"

    return-object p0

    .line 31
    :cond_21
    const-class v0, Lcn/leancloud/LCFile;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string p0, "_File"

    return-object p0

    .line 33
    :cond_2c
    const-class v0, Lcn/leancloud/LCFriendship;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string p0, "_Followee"

    return-object p0

    .line 35
    :cond_37
    const-class v0, Lcn/leancloud/LCBlockRelation;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_42

    const-string p0, "_Blocklist"

    return-object p0

    .line 37
    :cond_42
    const-class v0, Lcn/leancloud/LCFriendshipRequest;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string p0, "_FriendshipRequest"

    return-object p0

    .line 40
    :cond_4d
    sget-object v0, Lcn/leancloud/Transformer;->subClassesReverseMAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static objectFromClassName(Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 5

    const-string v0, "_User"

    .line 106
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 107
    new-instance p0, Lcn/leancloud/LCUser;

    invoke-direct {p0}, Lcn/leancloud/LCUser;-><init>()V

    goto/16 :goto_aa

    :cond_f
    const-string v0, "_Status"

    .line 108
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 109
    new-instance p0, Lcn/leancloud/LCStatus;

    invoke-direct {p0}, Lcn/leancloud/LCStatus;-><init>()V

    goto/16 :goto_aa

    :cond_1e
    const-string v0, "_Role"

    .line 110
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 111
    new-instance p0, Lcn/leancloud/LCRole;

    invoke-direct {p0}, Lcn/leancloud/LCRole;-><init>()V

    goto/16 :goto_aa

    :cond_2d
    const-string v0, "_File"

    .line 112
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 113
    new-instance p0, Lcn/leancloud/LCFile;

    invoke-direct {p0}, Lcn/leancloud/LCFile;-><init>()V

    goto/16 :goto_aa

    :cond_3c
    const-string v0, "_Installation"

    .line 114
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 115
    new-instance p0, Lcn/leancloud/LCInstallation;

    invoke-direct {p0}, Lcn/leancloud/LCInstallation;-><init>()V

    goto :goto_aa

    :cond_4a
    const-string v0, "_FriendshipRequest"

    .line 116
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 117
    new-instance p0, Lcn/leancloud/LCFriendshipRequest;

    invoke-direct {p0}, Lcn/leancloud/LCFriendshipRequest;-><init>()V

    goto :goto_aa

    :cond_58
    const-string v0, "_Followee"

    .line 118
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_66

    .line 119
    new-instance p0, Lcn/leancloud/LCFriendship;

    invoke-direct {p0}, Lcn/leancloud/LCFriendship;-><init>()V

    goto :goto_aa

    :cond_66
    const-string v0, "_Blocklist"

    .line 120
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 121
    new-instance p0, Lcn/leancloud/LCBlockRelation;

    invoke-direct {p0}, Lcn/leancloud/LCBlockRelation;-><init>()V

    goto :goto_aa

    .line 122
    :cond_74
    sget-object v0, Lcn/leancloud/Transformer;->subClassesMAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a4

    .line 124
    :try_start_7c
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCObject;
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_88} :catch_89

    goto :goto_a9

    :catch_89
    move-exception v0

    .line 126
    sget-object v1, Lcn/leancloud/Transformer;->logger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed to create subClass: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 127
    new-instance v0, Lcn/leancloud/LCObject;

    invoke-direct {v0, p0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    goto :goto_a9

    .line 130
    :cond_a4
    new-instance v0, Lcn/leancloud/LCObject;

    invoke-direct {v0, p0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    :goto_a9
    move-object p0, v0

    :goto_aa
    return-object p0
.end method

.method public static registerClass(Ljava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 45
    const-class v0, Lcn/leancloud/annotation/LCClassName;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcn/leancloud/annotation/LCClassName;

    if-eqz v0, :cond_1c

    .line 49
    invoke-interface {v0}, Lcn/leancloud/annotation/LCClassName;->value()Ljava/lang/String;

    move-result-object v0

    .line 50
    invoke-static {v0}, Lcn/leancloud/Transformer;->checkClassName(Ljava/lang/String;)V

    .line 51
    sget-object v1, Lcn/leancloud/Transformer;->subClassesMAP:Ljava/util/Map;

    invoke-interface {v1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v1, Lcn/leancloud/Transformer;->subClassesReverseMAP:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 47
    :cond_1c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The class is not annotated by @AVClassName"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/LCObject;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 69
    :cond_4
    sget-object v0, Lcn/leancloud/Transformer;->subClassesReverseMAP:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 71
    :try_start_c
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCObject;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_12} :catch_14

    goto/16 :goto_a3

    :catch_14
    move-exception v0

    .line 73
    sget-object v1, Lcn/leancloud/Transformer;->logger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "newInstance failed. cause: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 74
    new-instance v0, Lcn/leancloud/LCObject;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    goto/16 :goto_a3

    .line 76
    :cond_38
    const-class v0, Lcn/leancloud/LCUser;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 77
    new-instance v0, Lcn/leancloud/LCUser;

    invoke-direct {v0}, Lcn/leancloud/LCUser;-><init>()V

    goto :goto_a3

    .line 78
    :cond_46
    const-class v0, Lcn/leancloud/LCRole;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 79
    new-instance v0, Lcn/leancloud/LCRole;

    invoke-direct {v0}, Lcn/leancloud/LCRole;-><init>()V

    goto :goto_a3

    .line 80
    :cond_54
    const-class v0, Lcn/leancloud/LCStatus;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 81
    new-instance v0, Lcn/leancloud/LCStatus;

    invoke-direct {v0}, Lcn/leancloud/LCStatus;-><init>()V

    goto :goto_a3

    .line 82
    :cond_62
    const-class v0, Lcn/leancloud/LCFile;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 83
    new-instance v0, Lcn/leancloud/LCFile;

    invoke-direct {v0}, Lcn/leancloud/LCFile;-><init>()V

    goto :goto_a3

    .line 84
    :cond_70
    const-class v0, Lcn/leancloud/LCFriendshipRequest;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 85
    new-instance v0, Lcn/leancloud/LCFriendshipRequest;

    invoke-direct {v0}, Lcn/leancloud/LCFriendshipRequest;-><init>()V

    goto :goto_a3

    .line 86
    :cond_7e
    const-class v0, Lcn/leancloud/LCFriendship;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_8c

    .line 87
    new-instance v0, Lcn/leancloud/LCFriendship;

    invoke-direct {v0}, Lcn/leancloud/LCFriendship;-><init>()V

    goto :goto_a3

    .line 88
    :cond_8c
    const-class v0, Lcn/leancloud/LCBlockRelation;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_9a

    .line 89
    new-instance v0, Lcn/leancloud/LCBlockRelation;

    invoke-direct {v0}, Lcn/leancloud/LCBlockRelation;-><init>()V

    goto :goto_a3

    .line 91
    :cond_9a
    new-instance v0, Lcn/leancloud/LCObject;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    .line 93
    :goto_a3
    invoke-virtual {v0, p0}, Lcn/leancloud/LCObject;->resetByRawData(Lcn/leancloud/LCObject;)V

    return-object v0
.end method

.method public static transform(Lcn/leancloud/LCObject;Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/LCObject;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 59
    :cond_4
    invoke-static {p1}, Lcn/leancloud/Transformer;->objectFromClassName(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p1

    .line 60
    invoke-virtual {p1, p0}, Lcn/leancloud/LCObject;->resetByRawData(Lcn/leancloud/LCObject;)V

    return-object p1
.end method
