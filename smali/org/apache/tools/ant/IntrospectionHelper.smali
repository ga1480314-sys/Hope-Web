###### Class org.apache.tools.ant.IntrospectionHelper (org.apache.tools.ant.IntrospectionHelper)
.class public final Lorg/apache/tools/ant/IntrospectionHelper;
.super Ljava/lang/Object;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;,
        Lorg/apache/tools/ant/IntrospectionHelper$CreateNestedCreator;,
        Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;,
        Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;,
        Lorg/apache/tools/ant/IntrospectionHelper$Creator;,
        Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;
    }
.end annotation


# static fields
.field private static final ELLIPSIS:Ljava/lang/String; = "..."

.field private static final HELPERS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/IntrospectionHelper;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_REPORT_NESTED_TEXT:I = 0x14

.field protected static final NOT_SUPPORTED_CHILD_POSTFIX:Ljava/lang/String; = "\" element."

.field protected static final NOT_SUPPORTED_CHILD_PREFIX:Ljava/lang/String; = " doesn\'t support the nested \""

.field private static final PRIMITIVE_TYPE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field


# instance fields
.field private final addText:Ljava/lang/reflect/Method;

.field private final addTypeMethods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private final attributeSetters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;",
            ">;"
        }
    .end annotation
.end field

.field private final attributeTypes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final bean:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final nestedCreators:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;",
            ">;"
        }
    .end annotation
.end field

.field private final nestedTypes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$4yQZHbrhl8yIF5ybT1K4kksnFcI()Ljava/util/Optional;
    .registers 1

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$K053k4pptvuCknsNmeoS63Q39so()Ljava/util/OptionalInt;
    .registers 1

    invoke-static {}, Ljava/util/OptionalInt;->empty()Ljava/util/OptionalInt;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$LegqZmzQhhH-cXPBYq3j-U41XmQ()Ljava/util/OptionalDouble;
    .registers 1

    invoke-static {}, Ljava/util/OptionalDouble;->empty()Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$Pm2OuTneGwX3VvSZp8zmmfQK2YY()Ljava/util/OptionalLong;
    .registers 1

    invoke-static {}, Ljava/util/OptionalLong;->empty()Ljava/util/OptionalLong;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 12

    .line 74
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/IntrospectionHelper;->HELPERS:Ljava/util/Map;

    .line 82
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lorg/apache/tools/ant/IntrospectionHelper;->PRIMITIVE_TYPE_MAP:Ljava/util/Map;

    new-array v0, v1, [Ljava/lang/Class;

    .line 86
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v0, v4

    sget-object v2, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x2

    aput-object v2, v0, v5

    sget-object v2, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x3

    aput-object v2, v0, v6

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x4

    aput-object v2, v0, v7

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x5

    aput-object v2, v0, v8

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x6

    aput-object v2, v0, v9

    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x7

    aput-object v2, v0, v10

    new-array v2, v1, [Ljava/lang/Class;

    .line 88
    const-class v11, Ljava/lang/Boolean;

    aput-object v11, v2, v3

    const-class v11, Ljava/lang/Byte;

    aput-object v11, v2, v4

    const-class v4, Ljava/lang/Character;

    aput-object v4, v2, v5

    const-class v4, Ljava/lang/Short;

    aput-object v4, v2, v6

    const-class v4, Ljava/lang/Integer;

    aput-object v4, v2, v7

    const-class v4, Ljava/lang/Long;

    aput-object v4, v2, v8

    const-class v4, Ljava/lang/Float;

    aput-object v4, v2, v9

    const-class v4, Ljava/lang/Double;

    aput-object v4, v2, v10

    :goto_5c
    if-ge v3, v1, :cond_6a

    .line 91
    sget-object v4, Lorg/apache/tools/ant/IntrospectionHelper;->PRIMITIVE_TYPE_MAP:Ljava/util/Map;

    aget-object v5, v0, v3

    aget-object v6, v2, v3

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_5c

    :cond_6a
    return-void
.end method

.method private constructor <init>(Ljava/lang/Class;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeTypes:Ljava/util/Map;

    .line 108
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeSetters:Ljava/util/Map;

    .line 114
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedTypes:Ljava/util/Map;

    .line 120
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedCreators:Ljava/util/Map;

    .line 125
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    .line 188
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    .line 190
    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_30
    if-ge v4, v1, :cond_20f

    aget-object v5, v0, v4

    .line 191
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    .line 192
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    .line 193
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 196
    array-length v9, v8

    const-string v10, "addConfigured"

    const-string v11, "add"

    const/4 v12, 0x1

    if-ne v9, v12, :cond_61

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_61

    .line 197
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5c

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_61

    .line 198
    :cond_5c
    invoke-direct {p0, v5}, Lorg/apache/tools/ant/IntrospectionHelper;->insertAddTypeMethod(Ljava/lang/reflect/Method;)V

    goto/16 :goto_20b

    .line 202
    :cond_61
    const-class v9, Lorg/apache/tools/ant/ProjectComponent;

    invoke-virtual {v9, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-eqz v9, :cond_76

    array-length v9, v8

    if-ne v9, v12, :cond_76

    aget-object v9, v8, v3

    .line 203
    invoke-direct {p0, v6, v9}, Lorg/apache/tools/ant/IntrospectionHelper;->isHiddenSetMethod(Ljava/lang/String;Ljava/lang/Class;)Z

    move-result v9

    if-eqz v9, :cond_76

    goto/16 :goto_20b

    .line 207
    :cond_76
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper;->isContainer()Z

    move-result v9

    if-eqz v9, :cond_93

    array-length v9, v8

    if-ne v9, v12, :cond_93

    const-string v9, "addTask"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_93

    const-class v9, Lorg/apache/tools/ant/Task;

    aget-object v13, v8, v3

    .line 208
    invoke-virtual {v9, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_93

    goto/16 :goto_20b

    :cond_93
    const-string v9, "addText"

    .line 211
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b3

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b3

    array-length v9, v8

    if-ne v9, v12, :cond_b3

    const-class v9, Ljava/lang/String;

    aget-object v13, v8, v3

    .line 212
    invoke-virtual {v9, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b3

    move-object v2, v5

    goto/16 :goto_20b

    :cond_b3
    const-string v9, "set"

    .line 214
    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_122

    sget-object v13, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {v13, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_122

    array-length v13, v8

    if-ne v13, v12, :cond_122

    aget-object v13, v8, v3

    .line 215
    invoke-virtual {v13}, Ljava/lang/Class;->isArray()Z

    move-result v13

    if-nez v13, :cond_122

    .line 216
    invoke-static {v6, v9}, Lorg/apache/tools/ant/IntrospectionHelper;->getPropertyName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 217
    iget-object v7, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeSetters:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    if-eqz v7, :cond_10c

    .line 219
    const-class v9, Ljava/lang/String;

    aget-object v10, v8, v3

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e8

    goto/16 :goto_20b

    .line 228
    :cond_e8
    const-class v9, Ljava/io/File;

    aget-object v10, v8, v3

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10c

    .line 230
    const-class v9, Lorg/apache/tools/ant/types/Resource;

    invoke-static {v7}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->access$000(Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_20b

    const-class v9, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-static {v7}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->access$000(Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10c

    goto/16 :goto_20b

    .line 244
    :cond_10c
    aget-object v7, v8, v3

    invoke-direct {p0, v5, v7, v6}, Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    move-result-object v5

    if-eqz v5, :cond_20b

    .line 246
    iget-object v7, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeTypes:Ljava/util/Map;

    aget-object v8, v8, v3

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    iget-object v7, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeSetters:Ljava/util/Map;

    invoke-interface {v7, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_20b

    :cond_122
    const-string v9, "create"

    .line 249
    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_156

    invoke-virtual {v7}, Ljava/lang/Class;->isArray()Z

    move-result v13

    if-nez v13, :cond_156

    .line 250
    invoke-virtual {v7}, Ljava/lang/Class;->isPrimitive()Z

    move-result v13

    if-nez v13, :cond_156

    array-length v13, v8

    if-nez v13, :cond_156

    .line 252
    invoke-static {v6, v9}, Lorg/apache/tools/ant/IntrospectionHelper;->getPropertyName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 255
    iget-object v8, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedCreators:Ljava/util/Map;

    invoke-interface {v8, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_20b

    .line 256
    iget-object v8, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedTypes:Ljava/util/Map;

    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    iget-object v7, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedCreators:Ljava/util/Map;

    new-instance v8, Lorg/apache/tools/ant/IntrospectionHelper$CreateNestedCreator;

    invoke-direct {v8, v5}, Lorg/apache/tools/ant/IntrospectionHelper$CreateNestedCreator;-><init>(Ljava/lang/reflect/Method;)V

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_20b

    .line 259
    :cond_156
    invoke-virtual {v6, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1ad

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    .line 260
    invoke-virtual {v9, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1ad

    array-length v9, v8

    if-ne v9, v12, :cond_1ad

    const-class v9, Ljava/lang/String;

    aget-object v13, v8, v3

    .line 261
    invoke-virtual {v9, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1ad

    aget-object v9, v8, v3

    .line 262
    invoke-virtual {v9}, Ljava/lang/Class;->isArray()Z

    move-result v9

    if-nez v9, :cond_1ad

    aget-object v9, v8, v3

    invoke-virtual {v9}, Ljava/lang/Class;->isPrimitive()Z

    move-result v9

    if-nez v9, :cond_1ad

    .line 266
    :try_start_181
    aget-object v7, v8, v3

    new-array v9, v3, [Ljava/lang/Class;

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7
    :try_end_189
    .catch Ljava/lang/NoSuchMethodException; {:try_start_181 .. :try_end_189} :catch_18a

    goto :goto_196

    .line 268
    :catch_18a
    :try_start_18a
    aget-object v7, v8, v3

    new-array v9, v12, [Ljava/lang/Class;

    const-class v11, Lorg/apache/tools/ant/Project;

    aput-object v11, v9, v3

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    .line 270
    :goto_196
    invoke-static {v6, v10}, Lorg/apache/tools/ant/IntrospectionHelper;->getPropertyName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 271
    iget-object v9, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedTypes:Ljava/util/Map;

    aget-object v8, v8, v3

    invoke-interface {v9, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget-object v8, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedCreators:Ljava/util/Map;

    new-instance v9, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;

    const/4 v10, 0x2

    invoke-direct {v9, v5, v7, v10}, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;-><init>(Ljava/lang/reflect/Method;Ljava/lang/reflect/Constructor;I)V

    invoke-interface {v8, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1ac
    .catch Ljava/lang/NoSuchMethodException; {:try_start_18a .. :try_end_1ac} :catch_20b

    goto :goto_20b

    .line 277
    :cond_1ad
    invoke-virtual {v6, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_20b

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    .line 278
    invoke-virtual {v9, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_20b

    array-length v7, v8

    if-ne v7, v12, :cond_20b

    const-class v7, Ljava/lang/String;

    aget-object v9, v8, v3

    .line 279
    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_20b

    aget-object v7, v8, v3

    .line 280
    invoke-virtual {v7}, Ljava/lang/Class;->isArray()Z

    move-result v7

    if-nez v7, :cond_20b

    aget-object v7, v8, v3

    invoke-virtual {v7}, Ljava/lang/Class;->isPrimitive()Z

    move-result v7

    if-nez v7, :cond_20b

    .line 284
    :try_start_1d8
    aget-object v7, v8, v3

    new-array v9, v3, [Ljava/lang/Class;

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7
    :try_end_1e0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1d8 .. :try_end_1e0} :catch_1e1

    goto :goto_1ed

    .line 286
    :catch_1e1
    :try_start_1e1
    aget-object v7, v8, v3

    new-array v9, v12, [Ljava/lang/Class;

    const-class v10, Lorg/apache/tools/ant/Project;

    aput-object v10, v9, v3

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    .line 288
    :goto_1ed
    invoke-static {v6, v11}, Lorg/apache/tools/ant/IntrospectionHelper;->getPropertyName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 289
    iget-object v9, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedTypes:Ljava/util/Map;

    invoke-interface {v9, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_1fa

    goto :goto_20b

    .line 297
    :cond_1fa
    iget-object v9, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedTypes:Ljava/util/Map;

    aget-object v8, v8, v3

    invoke-interface {v9, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    iget-object v8, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedCreators:Ljava/util/Map;

    new-instance v9, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;

    invoke-direct {v9, v5, v7, v12}, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;-><init>(Ljava/lang/reflect/Method;Ljava/lang/reflect/Constructor;I)V

    invoke-interface {v8, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_20b
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1e1 .. :try_end_20b} :catch_20b

    :catch_20b
    :cond_20b
    :goto_20b
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_30

    .line 305
    :cond_20f
    iput-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addText:Ljava/lang/reflect/Method;

    return-void
.end method

.method static synthetic access$400(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;
    .registers 1

    .line 69
    invoke-static {p0}, Lorg/apache/tools/ant/IntrospectionHelper;->extractBuildException(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 69
    invoke-static {p0, p1}, Lorg/apache/tools/ant/IntrospectionHelper;->getPropertyName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600()Ljava/util/Map;
    .registers 1

    .line 69
    sget-object v0, Lorg/apache/tools/ant/IntrospectionHelper;->PRIMITIVE_TYPE_MAP:Ljava/util/Map;

    return-object v0
.end method

.method public static clearCache()V
    .registers 1

    .line 1574
    sget-object v0, Lorg/apache/tools/ant/IntrospectionHelper;->HELPERS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private condenseText(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1698
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x14

    if-gt v0, v1, :cond_9

    return-object p1

    .line 1702
    :cond_9
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v1, 0x8

    sub-int/2addr p1, v1

    const-string v2, "..."

    invoke-virtual {v0, v1, p1, v2}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private createAddTypeCreator(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1588
    iget-object p2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_a

    return-object v0

    .line 1591
    :cond_a
    invoke-static {p1}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object p2

    .line 1593
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-direct {p0, p2, p3, v1}, Lorg/apache/tools/ant/IntrospectionHelper;->createRestricted(Lorg/apache/tools/ant/ComponentHelper;Ljava/lang/String;Ljava/util/List;)Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;

    move-result-object v1

    .line 1594
    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-direct {p0, p2, p3, v2}, Lorg/apache/tools/ant/IntrospectionHelper;->createTopLevel(Lorg/apache/tools/ant/ComponentHelper;Ljava/lang/String;Ljava/util/List;)Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;

    move-result-object p2

    if-nez v1, :cond_1f

    if-nez p2, :cond_1f

    return-object v0

    :cond_1f
    if-eqz v1, :cond_39

    if-nez p2, :cond_24

    goto :goto_39

    .line 1601
    :cond_24
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "ambiguous: type and component definitions for "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_39
    :goto_39
    if-nez v1, :cond_3c

    move-object v1, p2

    .line 1608
    :cond_3c
    invoke-static {v1}, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;->access$700(Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;)Ljava/lang/Object;

    move-result-object p2

    .line 1609
    invoke-static {v1}, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;->access$700(Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;)Ljava/lang/Object;

    move-result-object p3

    instance-of p3, p3, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    if-eqz p3, :cond_52

    .line 1610
    invoke-static {v1}, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;->access$700(Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    .line 1611
    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->createObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p2

    .line 1613
    :cond_52
    invoke-static {v1}, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;->access$700(Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;)Ljava/lang/Object;

    move-result-object p1

    .line 1616
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$18;

    invoke-static {v1}, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;->access$800(Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-direct {p3, p0, v0, p2, p1}, Lorg/apache/tools/ant/IntrospectionHelper$18;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p3
.end method

.method private createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Method;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;"
        }
    .end annotation

    .line 1041
    const-class v0, Ljava/util/Optional;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_45

    .line 1042
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object v0

    aget-object v0, v0, v1

    .line 1043
    const-class v2, Ljava/lang/Object;

    .line 1044
    instance-of v3, v0, Ljava/lang/reflect/ParameterizedType;

    if-eqz v3, :cond_32

    .line 1045
    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {v0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v0

    aget-object v0, v0, v1

    .line 1046
    instance-of v1, v0, Ljava/lang/Class;

    if-eqz v1, :cond_25

    .line 1047
    move-object v2, v0

    check-cast v2, Ljava/lang/Class;

    goto :goto_32

    .line 1048
    :cond_25
    instance-of v1, v0, Ljava/lang/reflect/ParameterizedType;

    if-eqz v1, :cond_32

    .line 1049
    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {v0}, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/Class;

    .line 1052
    :cond_32
    :goto_32
    invoke-direct {p0, p1, v2, p3}, Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    move-result-object v8

    .line 1053
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$2;

    new-instance v7, Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda0;-><init>()V

    move-object v3, p3

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lorg/apache/tools/ant/IntrospectionHelper$2;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)V

    return-object p3

    .line 1061
    :cond_45
    const-class v0, Ljava/util/OptionalInt;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 1062
    const-class v0, Ljava/lang/Integer;

    invoke-direct {p0, p1, v0, p3}, Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    move-result-object v6

    .line 1063
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$3;

    new-instance v5, Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda1;-><init>()V

    move-object v1, p3

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lorg/apache/tools/ant/IntrospectionHelper$3;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)V

    return-object p3

    .line 1072
    :cond_62
    const-class v0, Ljava/util/OptionalLong;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7f

    .line 1073
    const-class v0, Ljava/lang/Long;

    invoke-direct {p0, p1, v0, p3}, Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    move-result-object v6

    .line 1074
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$4;

    new-instance v5, Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda2;

    invoke-direct {v5}, Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda2;-><init>()V

    move-object v1, p3

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lorg/apache/tools/ant/IntrospectionHelper$4;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)V

    return-object p3

    .line 1083
    :cond_7f
    const-class v0, Ljava/util/OptionalDouble;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 1084
    const-class v0, Ljava/lang/Double;

    invoke-direct {p0, p1, v0, p3}, Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    move-result-object v6

    .line 1085
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$5;

    new-instance v5, Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda3;

    invoke-direct {v5}, Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda3;-><init>()V

    move-object v1, p3

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lorg/apache/tools/ant/IntrospectionHelper$5;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)V

    return-object p3

    .line 1096
    :cond_9c
    sget-object v0, Lorg/apache/tools/ant/IntrospectionHelper;->PRIMITIVE_TYPE_MAP:Ljava/util/Map;

    invoke-interface {v0, p2, p2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/Class;

    .line 1099
    const-class v0, Ljava/lang/Object;

    if-ne v0, v8, :cond_af

    .line 1100
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$6;

    invoke-direct {p3, p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$6;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-object p3

    .line 1110
    :cond_af
    const-class v0, Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bd

    .line 1111
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$7;

    invoke-direct {p3, p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$7;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-object p3

    .line 1119
    :cond_bd
    const-class v0, Ljava/lang/Character;

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cb

    .line 1120
    new-instance v0, Lorg/apache/tools/ant/IntrospectionHelper$8;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$8;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)V

    return-object v0

    .line 1132
    :cond_cb
    const-class v0, Ljava/lang/Boolean;

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d9

    .line 1133
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$9;

    invoke-direct {p3, p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$9;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-object p3

    .line 1141
    :cond_d9
    const-class v0, Ljava/lang/Class;

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e7

    .line 1142
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$10;

    invoke-direct {p3, p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$10;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-object p3

    .line 1154
    :cond_e7
    const-class v0, Ljava/io/File;

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f5

    .line 1155
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$11;

    invoke-direct {p3, p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$11;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-object p3

    .line 1164
    :cond_f5
    const-class v0, Ljava/nio/file/Path;

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_103

    .line 1165
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$12;

    invoke-direct {p3, p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$12;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-object p3

    .line 1174
    :cond_103
    const-class v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_162

    const-class v0, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_114

    goto :goto_162

    .line 1184
    :cond_114
    const-class v0, Lorg/apache/tools/ant/types/EnumeratedAttribute;

    invoke-virtual {v0, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_122

    .line 1185
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$14;

    invoke-direct {p3, p0, p1, p2, v8}, Lorg/apache/tools/ant/IntrospectionHelper$14;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/Class;)V

    return-object p3

    .line 1201
    :cond_122
    invoke-direct {p0, v8, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper;->getEnumSetter(Ljava/lang/Class;Ljava/lang/reflect/Method;Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    move-result-object v0

    if-eqz v0, :cond_129

    return-object v0

    .line 1205
    :cond_129
    const-class v0, Ljava/lang/Long;

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_137

    .line 1206
    new-instance v0, Lorg/apache/tools/ant/IntrospectionHelper$15;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$15;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)V

    return-object v0

    :cond_137
    const/4 p3, 0x2

    const/4 v0, 0x1

    :try_start_139
    new-array p3, p3, [Ljava/lang/Class;

    .line 1229
    const-class v2, Lorg/apache/tools/ant/Project;

    aput-object v2, p3, v1

    const-class v2, Ljava/lang/String;

    aput-object v2, p3, v0

    invoke-virtual {v8, p3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p3
    :try_end_147
    .catch Ljava/lang/NoSuchMethodException; {:try_start_139 .. :try_end_147} :catch_14a

    move-object v7, p3

    move v6, v0

    goto :goto_156

    :catch_14a
    :try_start_14a
    new-array p3, v0, [Ljava/lang/Class;

    .line 1234
    const-class v0, Ljava/lang/String;

    aput-object v0, p3, v1

    invoke-virtual {v8, p3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p3
    :try_end_154
    .catch Ljava/lang/NoSuchMethodException; {:try_start_14a .. :try_end_154} :catch_160

    move-object v7, p3

    move v6, v1

    .line 1244
    :goto_156
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$16;

    move-object v2, p3

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v2 .. v8}, Lorg/apache/tools/ant/IntrospectionHelper$16;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;ZLjava/lang/reflect/Constructor;Ljava/lang/Class;)V

    return-object p3

    :catch_160
    const/4 p1, 0x0

    return-object p1

    .line 1175
    :cond_162
    :goto_162
    new-instance p3, Lorg/apache/tools/ant/IntrospectionHelper$13;

    invoke-direct {p3, p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$13;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-object p3
.end method

.method private createDynamicElement(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 587
    instance-of v0, p1, Lorg/apache/tools/ant/DynamicElementNS;

    if-eqz v0, :cond_c

    .line 588
    move-object v0, p1

    check-cast v0, Lorg/apache/tools/ant/DynamicElementNS;

    .line 589
    invoke-interface {v0, p2, p3, p4}, Lorg/apache/tools/ant/DynamicElementNS;->createDynamicElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    goto :goto_d

    :cond_c
    const/4 p2, 0x0

    :goto_d
    if-nez p2, :cond_1f

    .line 591
    instance-of p4, p1, Lorg/apache/tools/ant/DynamicElement;

    if-eqz p4, :cond_1f

    .line 592
    check-cast p1, Lorg/apache/tools/ant/DynamicElement;

    .line 593
    sget-object p2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 594
    invoke-virtual {p3, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/apache/tools/ant/DynamicElement;->createDynamicElement(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    :cond_1f
    return-object p2
.end method

.method private createRestricted(Lorg/apache/tools/ant/ComponentHelper;Ljava/lang/String;Ljava/util/List;)Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/ComponentHelper;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/reflect/Method;",
            ">;)",
            "Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;"
        }
    .end annotation

    .line 1753
    invoke-virtual {p1}, Lorg/apache/tools/ant/ComponentHelper;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    .line 1756
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper;->findRestrictedDefinition(Lorg/apache/tools/ant/ComponentHelper;Ljava/lang/String;Ljava/util/List;)Lorg/apache/tools/ant/AntTypeDefinition;

    move-result-object p1

    if-nez p1, :cond_c

    const/4 p1, 0x0

    return-object p1

    .line 1763
    :cond_c
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->getExposedClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object v1

    .line 1762
    invoke-direct {p0, v1, p3}, Lorg/apache/tools/ant/IntrospectionHelper;->findMatchingMethod(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Method;

    move-result-object p3

    if-eqz p3, :cond_45

    .line 1768
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->create(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_22

    .line 1774
    new-instance p1, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;

    invoke-direct {p1, p3, v1}, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    return-object p1

    .line 1770
    :cond_22
    new-instance p3, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to create object "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " of type "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 1772
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/AntTypeDefinition;->getTypeClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 1765
    :cond_45
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Ant Internal Error - contract mismatch for "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private createTopLevel(Lorg/apache/tools/ant/ComponentHelper;Ljava/lang/String;Ljava/util/List;)Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/ComponentHelper;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/reflect/Method;",
            ">;)",
            "Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;"
        }
    .end annotation

    .line 1779
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/ComponentHelper;->getComponentClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p3

    const/4 v0, 0x0

    if-nez p3, :cond_8

    return-object v0

    .line 1783
    :cond_8
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-direct {p0, p3, v1}, Lorg/apache/tools/ant/IntrospectionHelper;->findMatchingMethod(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Method;

    move-result-object p3

    if-nez p3, :cond_11

    return-object v0

    .line 1787
    :cond_11
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/ComponentHelper;->createComponent(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1788
    new-instance p2, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;

    invoke-direct {p2, p3, p1}, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    return-object p2
.end method

.method private static extractBuildException(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;
    .registers 2

    .line 815
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p0

    .line 816
    instance-of v0, p0, Lorg/apache/tools/ant/BuildException;

    if-eqz v0, :cond_b

    .line 817
    check-cast p0, Lorg/apache/tools/ant/BuildException;

    return-object p0

    .line 819
    :cond_b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private findMatchingMethod(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Method;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/List<",
            "Ljava/lang/reflect/Method;",
            ">;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 1682
    :cond_4
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move-object v1, v0

    :cond_9
    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_63

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Method;

    .line 1683
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x0

    aget-object v3, v3, v4

    .line 1684
    invoke-virtual {v3, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_9

    if-nez v1, :cond_27

    move-object v0, v2

    move-object v1, v3

    goto :goto_9

    .line 1688
    :cond_27
    invoke-virtual {v3, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_2e

    goto :goto_9

    .line 1689
    :cond_2e
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ambiguous: types "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " and "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1690
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " match "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_63
    return-object v0
.end method

.method private findRestrictedDefinition(Lorg/apache/tools/ant/ComponentHelper;Ljava/lang/String;Ljava/util/List;)Lorg/apache/tools/ant/AntTypeDefinition;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/ComponentHelper;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/reflect/Method;",
            ">;)",
            "Lorg/apache/tools/ant/AntTypeDefinition;"
        }
    .end annotation

    .line 1723
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/ComponentHelper;->getRestrictedDefinitions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 1727
    :cond_8
    monitor-enter v0

    .line 1728
    :try_start_9
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v3, v1

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/AntTypeDefinition;

    .line 1729
    invoke-virtual {p1}, Lorg/apache/tools/ant/ComponentHelper;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/AntTypeDefinition;->getExposedClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object v5

    if-nez v5, :cond_25

    goto :goto_e

    .line 1733
    :cond_25
    invoke-direct {p0, v5, p3}, Lorg/apache/tools/ant/IntrospectionHelper;->findMatchingMethod(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Method;

    move-result-object v6

    if-nez v6, :cond_2c

    goto :goto_e

    :cond_2c
    if-nez v3, :cond_31

    move-object v1, v4

    move-object v3, v5

    goto :goto_e

    .line 1738
    :cond_31
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ambiguous: restricted definitions for "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " and "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1746
    :cond_5e
    monitor-exit v0

    return-object v1

    :catchall_60
    move-exception p1

    monitor-exit v0
    :try_end_62
    .catchall {:try_start_9 .. :try_end_62} :catchall_60

    throw p1
.end method

.method private getElementName(Lorg/apache/tools/ant/Project;Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 1312
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->getElementName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getEnumSetter(Ljava/lang/Class;Ljava/lang/reflect/Method;Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/reflect/Method;",
            "Ljava/lang/Class<",
            "*>;)",
            "Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;"
        }
    .end annotation

    .line 1279
    invoke-virtual {p1}, Ljava/lang/Class;->isEnum()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1280
    new-instance v0, Lorg/apache/tools/ant/IntrospectionHelper$17;

    invoke-direct {v0, p0, p2, p3, p1}, Lorg/apache/tools/ant/IntrospectionHelper$17;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/Class;)V

    return-object v0

    :cond_c
    const/4 p1, 0x0

    return-object p1
.end method

.method public static getHelper(Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lorg/apache/tools/ant/IntrospectionHelper;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 331
    invoke-static {v0, p0}, Lorg/apache/tools/ant/IntrospectionHelper;->getHelper(Lorg/apache/tools/ant/Project;Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper;

    move-result-object p0

    return-object p0
.end method

.method public static getHelper(Lorg/apache/tools/ant/Project;Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/Project;",
            "Ljava/lang/Class<",
            "*>;)",
            "Lorg/apache/tools/ant/IntrospectionHelper;"
        }
    .end annotation

    if-nez p0, :cond_8

    .line 351
    new-instance p0, Lorg/apache/tools/ant/IntrospectionHelper;

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/IntrospectionHelper;-><init>(Ljava/lang/Class;)V

    return-object p0

    .line 353
    :cond_8
    sget-object p0, Lorg/apache/tools/ant/IntrospectionHelper;->HELPERS:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/IntrospectionHelper;

    if-eqz v0, :cond_1b

    .line 354
    iget-object v1, v0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    if-ne v1, p1, :cond_1b

    return-object v0

    .line 362
    :cond_1b
    new-instance v0, Lorg/apache/tools/ant/IntrospectionHelper;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/IntrospectionHelper;-><init>(Ljava/lang/Class;)V

    .line 363
    monitor-enter p0

    .line 364
    :try_start_21
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/IntrospectionHelper;

    if-eqz v1, :cond_33

    .line 365
    iget-object v2, v1, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    if-ne v2, p1, :cond_33

    .line 366
    monitor-exit p0

    return-object v1

    .line 369
    :cond_33
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    monitor-exit p0

    return-object v0

    :catchall_3c
    move-exception p1

    .line 371
    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_21 .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method private getNestedCreator(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Lorg/apache/tools/ant/UnknownElement;)Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 542
    invoke-static {p4}, Lorg/apache/tools/ant/ProjectHelper;->extractUriFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 543
    invoke-static {p4}, Lorg/apache/tools/ant/ProjectHelper;->extractNameFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "antlib:org.apache.tools.ant"

    .line 545
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, ""

    if-eqz v3, :cond_13

    move-object v0, v4

    .line 548
    :cond_13
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    move-object p2, v4

    .line 552
    :cond_1a
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v2, 0x0

    if-nez p2, :cond_2a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_28

    goto :goto_2a

    :cond_28
    move-object p2, v2

    goto :goto_38

    .line 553
    :cond_2a
    :goto_2a
    iget-object p2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedCreators:Ljava/util/Map;

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    :goto_38
    if-nez p2, :cond_3e

    .line 556
    invoke-direct {p0, p1, p3, p4}, Lorg/apache/tools/ant/IntrospectionHelper;->createAddTypeCreator(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    move-result-object p2

    :cond_3e
    if-nez p2, :cond_62

    .line 558
    instance-of v0, p3, Lorg/apache/tools/ant/DynamicElementNS;

    if-nez v0, :cond_48

    instance-of v0, p3, Lorg/apache/tools/ant/DynamicElement;

    if-eqz v0, :cond_62

    :cond_48
    if-nez p5, :cond_4c

    move-object v0, v1

    goto :goto_50

    .line 560
    :cond_4c
    invoke-virtual {p5}, Lorg/apache/tools/ant/UnknownElement;->getQName()Ljava/lang/String;

    move-result-object v0

    :goto_50
    if-nez p5, :cond_53

    goto :goto_57

    .line 562
    :cond_53
    invoke-virtual {p5}, Lorg/apache/tools/ant/UnknownElement;->getNamespace()Ljava/lang/String;

    move-result-object v4

    .line 561
    :goto_57
    invoke-direct {p0, p3, v4, v1, v0}, Lorg/apache/tools/ant/IntrospectionHelper;->createDynamicElement(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p5

    if-eqz p5, :cond_62

    .line 564
    new-instance p2, Lorg/apache/tools/ant/IntrospectionHelper$1;

    invoke-direct {p2, p0, v2, p5}, Lorg/apache/tools/ant/IntrospectionHelper$1;-><init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    :cond_62
    if-nez p2, :cond_67

    .line 573
    invoke-virtual {p0, p1, p3, p4}, Lorg/apache/tools/ant/IntrospectionHelper;->throwNotSupported(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)V

    :cond_67
    return-object p2
.end method

.method private static getPropertyName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 1327
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private insertAddTypeMethod(Ljava/lang/reflect/Method;)V
    .registers 8

    .line 1649
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 1650
    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    move v3, v1

    :goto_e
    if-ge v3, v2, :cond_4b

    .line 1652
    iget-object v4, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/reflect/Method;

    .line 1653
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    aget-object v5, v5, v1

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_36

    const-string v0, "addConfigured"

    .line 1654
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 1656
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-interface {v0, v3, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_35
    return-void

    .line 1660
    :cond_36
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    aget-object v4, v4, v1

    invoke-virtual {v4, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_48

    .line 1661
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-interface {v0, v3, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void

    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 1665
    :cond_4b
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private isHiddenSetMethod(Ljava/lang/String;Ljava/lang/Class;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    const-string v0, "setLocation"

    .line 317
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-class v0, Lorg/apache/tools/ant/Location;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    :cond_10
    const-string v0, "setTaskType"

    .line 318
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    const-class p1, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    :cond_20
    const/4 p1, 0x1

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    :goto_23
    return p1
.end method


# virtual methods
.method public addText(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 477
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addText:Ljava/lang/reflect/Method;

    if-nez v0, :cond_3a

    .line 478
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 480
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    .line 485
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->getElementName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " doesn\'t support nested text data (\""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 486
    invoke-direct {p0, p3}, Lorg/apache/tools/ant/IntrospectionHelper;->condenseText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\")."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3a
    const/4 p1, 0x1

    :try_start_3b
    new-array p1, p1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, p1, v1

    .line 489
    invoke-virtual {v0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_43
    .catch Ljava/lang/IllegalAccessException; {:try_start_3b .. :try_end_43} :catch_4a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_3b .. :try_end_43} :catch_44

    return-void

    :catch_44
    move-exception p1

    .line 494
    invoke-static {p1}, Lorg/apache/tools/ant/IntrospectionHelper;->extractBuildException(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1

    :catch_4a
    move-exception p1

    .line 492
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public createElement(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v2, ""

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    .line 624
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/IntrospectionHelper;->getNestedCreator(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Lorg/apache/tools/ant/UnknownElement;)Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    move-result-object p3

    const/4 v0, 0x0

    .line 626
    :try_start_c
    invoke-virtual {p3, p1, p2, v0}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->create(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_15

    .line 628
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->setProjectReference(Ljava/lang/Object;)V
    :try_end_15
    .catch Ljava/lang/IllegalAccessException; {:try_start_c .. :try_end_15} :catch_1e
    .catch Ljava/lang/InstantiationException; {:try_start_c .. :try_end_15} :catch_1c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_c .. :try_end_15} :catch_16

    :cond_15
    return-object p2

    :catch_16
    move-exception p1

    .line 635
    invoke-static {p1}, Lorg/apache/tools/ant/IntrospectionHelper;->extractBuildException(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1

    :catch_1c
    move-exception p1

    goto :goto_1f

    :catch_1e
    move-exception p1

    .line 633
    :goto_1f
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public getAddTextMethod()Ljava/lang/reflect/Method;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 877
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper;->supportsCharacters()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 881
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addText:Ljava/lang/reflect/Method;

    return-object v0

    .line 878
    :cond_9
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Class "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " doesn\'t support nested text data."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAttributeMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 954
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeTypes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 955
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    goto :goto_13

    :cond_d
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeTypes:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method public getAttributeMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 918
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeSetters:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    if-eqz v0, :cond_f

    .line 924
    invoke-static {v0}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->access$300(Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)Ljava/lang/reflect/Method;

    move-result-object p1

    return-object p1

    .line 920
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/UnsupportedAttributeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Class "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    .line 921
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " doesn\'t support the \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" attribute."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/UnsupportedAttributeException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method public getAttributeType(Ljava/lang/String;)Ljava/lang/Class;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 857
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeTypes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    if-eqz v0, :cond_b

    return-object v0

    .line 859
    :cond_b
    new-instance v0, Lorg/apache/tools/ant/UnsupportedAttributeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Class "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    .line 860
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " doesn\'t support the \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" attribute."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/UnsupportedAttributeException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method public getAttributes()Ljava/util/Enumeration;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 943
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeSetters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->enumeration(Ljava/util/Collection;)Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public getElementCreator(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Lorg/apache/tools/ant/UnknownElement;)Lorg/apache/tools/ant/IntrospectionHelper$Creator;
    .registers 6

    .line 653
    invoke-direct/range {p0 .. p5}, Lorg/apache/tools/ant/IntrospectionHelper;->getNestedCreator(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Lorg/apache/tools/ant/UnknownElement;)Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    move-result-object p2

    .line 654
    new-instance p4, Lorg/apache/tools/ant/IntrospectionHelper$Creator;

    const/4 p5, 0x0

    invoke-direct {p4, p1, p3, p2, p5}, Lorg/apache/tools/ant/IntrospectionHelper$Creator;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;Lorg/apache/tools/ant/IntrospectionHelper$1;)V

    return-object p4
.end method

.method public getElementMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 897
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedCreators:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    if-eqz v0, :cond_f

    .line 903
    invoke-static {v0}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->access$200(Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;)Ljava/lang/reflect/Method;

    move-result-object p1

    return-object p1

    .line 899
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/UnsupportedElementException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Class "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    .line 900
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " doesn\'t support the nested \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" element."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/UnsupportedElementException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method public getElementType(Ljava/lang/String;)Ljava/lang/Class;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 835
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedTypes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    if-eqz v0, :cond_b

    return-object v0

    .line 837
    :cond_b
    new-instance v0, Lorg/apache/tools/ant/UnsupportedElementException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Class "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    .line 838
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " doesn\'t support the nested \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" element."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/UnsupportedElementException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method public getExtensionPoints()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation

    .line 1001
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1002
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_13

    :cond_d
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method public getNestedElementMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 979
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedTypes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 980
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    goto :goto_13

    :cond_d
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedTypes:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method public getNestedElements()Ljava/util/Enumeration;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 967
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedTypes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->enumeration(Ljava/util/Collection;)Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public isContainer()Z
    .registers 3

    .line 684
    const-class v0, Lorg/apache/tools/ant/TaskContainer;

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    return v0
.end method

.method public isDynamic()Z
    .registers 3

    .line 669
    const-class v0, Lorg/apache/tools/ant/DynamicElement;

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_17

    const-class v0, Lorg/apache/tools/ant/DynamicElementNS;

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper;->bean:Ljava/lang/Class;

    .line 670
    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    return v0
.end method

.method public setAttribute(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 394
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->attributeSetters:Ljava/util/Map;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 395
    invoke-virtual {p3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 394
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    if-nez v0, :cond_9d

    if-eqz p4, :cond_9d

    .line 397
    instance-of v0, p2, Lorg/apache/tools/ant/DynamicAttributeNS;

    const-string v1, ":"

    if-eqz v0, :cond_4b

    .line 398
    check-cast p2, Lorg/apache/tools/ant/DynamicAttributeNS;

    .line 399
    invoke-static {p3}, Lorg/apache/tools/ant/ProjectHelper;->extractUriFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 400
    invoke-static {p1}, Lorg/apache/tools/ant/ProjectHelper;->extractUriFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 401
    invoke-static {p3}, Lorg/apache/tools/ant/ProjectHelper;->extractNameFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 402
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2e

    move-object v0, p3

    goto :goto_43

    :cond_2e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 403
    :goto_43
    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p2, p1, p3, v0, p4}, Lorg/apache/tools/ant/DynamicAttributeNS;->setDynamicAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 406
    :cond_4b
    instance-of v0, p2, Lorg/apache/tools/ant/DynamicObjectAttribute;

    if-eqz v0, :cond_5b

    .line 407
    check-cast p2, Lorg/apache/tools/ant/DynamicObjectAttribute;

    .line 408
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p3, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, p4}, Lorg/apache/tools/ant/DynamicObjectAttribute;->setDynamicAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 411
    :cond_5b
    instance-of v0, p2, Lorg/apache/tools/ant/DynamicAttribute;

    if-eqz v0, :cond_6f

    .line 412
    check-cast p2, Lorg/apache/tools/ant/DynamicAttribute;

    .line 413
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p3, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p1, p3}, Lorg/apache/tools/ant/DynamicAttribute;->setDynamicAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 416
    :cond_6f
    invoke-virtual {p3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_76

    return-void

    .line 419
    :cond_76
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper;->getElementName(Lorg/apache/tools/ant/Project;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " doesn\'t support the \""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\" attribute."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 421
    new-instance p2, Lorg/apache/tools/ant/UnsupportedAttributeException;

    invoke-direct {p2, p1, p3}, Lorg/apache/tools/ant/UnsupportedAttributeException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p2

    :cond_9d
    if-eqz v0, :cond_b0

    .line 425
    :try_start_9f
    invoke-virtual {v0, p1, p2, p4}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->setObject(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_a2
    .catch Ljava/lang/IllegalAccessException; {:try_start_9f .. :try_end_a2} :catch_a9
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_9f .. :try_end_a2} :catch_a3

    goto :goto_b0

    :catch_a3
    move-exception p1

    .line 430
    invoke-static {p1}, Lorg/apache/tools/ant/IntrospectionHelper;->extractBuildException(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1

    :catch_a9
    move-exception p1

    .line 428
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_b0
    :goto_b0
    return-void
.end method

.method public setAttribute(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 455
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/apache/tools/ant/IntrospectionHelper;->setAttribute(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public storeElement(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    if-nez p4, :cond_3

    return-void

    .line 793
    :cond_3
    iget-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedCreators:Ljava/util/Map;

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p1, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    if-nez p1, :cond_14

    return-void

    .line 798
    :cond_14
    :try_start_14
    invoke-virtual {p1, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->store(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_17
    .catch Ljava/lang/IllegalAccessException; {:try_start_14 .. :try_end_17} :catch_20
    .catch Ljava/lang/InstantiationException; {:try_start_14 .. :try_end_17} :catch_1e
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_14 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p1

    .line 803
    invoke-static {p1}, Lorg/apache/tools/ant/IntrospectionHelper;->extractBuildException(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1

    :catch_1e
    move-exception p1

    goto :goto_21

    :catch_20
    move-exception p1

    .line 801
    :goto_21
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public supportsCharacters()Z
    .registers 2

    .line 933
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addText:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public supportsNestedElement(Ljava/lang/String;)Z
    .registers 3

    const-string v0, ""

    .line 696
    invoke-virtual {p0, v0, p1}, Lorg/apache/tools/ant/IntrospectionHelper;->supportsNestedElement(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public supportsNestedElement(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 715
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper;->isDynamic()Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 716
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper;->supportsReflectElement(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_15

    goto :goto_17

    :cond_15
    const/4 p1, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p1, 0x1

    :goto_18
    return p1
.end method

.method public supportsNestedElement(Ljava/lang/String;Ljava/lang/String;Lorg/apache/tools/ant/Project;Ljava/lang/Object;)Z
    .registers 6

    .line 738
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper;->addTypeMethods:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    .line 739
    invoke-direct {p0, p3, p4, p2}, Lorg/apache/tools/ant/IntrospectionHelper;->createAddTypeCreator(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    move-result-object p3

    if-nez p3, :cond_1d

    .line 740
    :cond_e
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper;->isDynamic()Z

    move-result p3

    if-nez p3, :cond_1d

    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper;->supportsReflectElement(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 p1, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 p1, 0x1

    :goto_1e
    return p1
.end method

.method public supportsReflectElement(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 754
    invoke-static {p2}, Lorg/apache/tools/ant/ProjectHelper;->extractNameFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 755
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper;->nestedCreators:Ljava/util/Map;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    const/4 p1, 0x0

    return p1

    .line 758
    :cond_14
    invoke-static {p2}, Lorg/apache/tools/ant/ProjectHelper;->extractUriFromComponentName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "antlib:org.apache.tools.ant"

    .line 759
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_27

    goto :goto_34

    .line 762
    :cond_27
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    const-string p1, ""

    .line 765
    :cond_2f
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_34
    :goto_34
    const/4 p1, 0x1

    return p1
.end method

.method public throwNotSupported(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 5

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->getElementName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " doesn\'t support the nested \""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\" element."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 524
    new-instance p2, Lorg/apache/tools/ant/UnsupportedElementException;

    invoke-direct {p2, p1, p3}, Lorg/apache/tools/ant/UnsupportedElementException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p2
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass1 (org.apache.tools.ant.IntrospectionHelper$1)
.class Lorg/apache/tools/ant/IntrospectionHelper$1;
.super Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->getNestedCreator(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Lorg/apache/tools/ant/UnknownElement;)Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$nestedElement:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    .registers 4

    .line 564
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$1;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$1;->val$nestedElement:Ljava/lang/Object;

    invoke-direct {p0, p2}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;-><init>(Ljava/lang/reflect/Method;)V

    return-void
.end method


# virtual methods
.method create(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 567
    iget-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$1;->val$nestedElement:Ljava/lang/Object;

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass10 (org.apache.tools.ant.IntrospectionHelper$10)
.class Lorg/apache/tools/ant/IntrospectionHelper$10;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V
    .registers 4

    .line 1142
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$10;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/Project;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 1146
    :try_start_0
    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p1

    :catch_5
    move-exception p1

    .line 1148
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1142
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$10;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass11 (org.apache.tools.ant.IntrospectionHelper$11)
.class Lorg/apache/tools/ant/IntrospectionHelper$11;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V
    .registers 4

    .line 1155
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$11;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1159
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->resolveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass12 (org.apache.tools.ant.IntrospectionHelper$12)
.class Lorg/apache/tools/ant/IntrospectionHelper$12;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V
    .registers 4

    .line 1165
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$12;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1169
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->resolveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass13 (org.apache.tools.ant.IntrospectionHelper$13)
.class Lorg/apache/tools/ant/IntrospectionHelper$13;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V
    .registers 4

    .line 1175
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$13;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1179
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->resolveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;)V

    return-object v0
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass14 (org.apache.tools.ant.IntrospectionHelper$14)
.class Lorg/apache/tools/ant/IntrospectionHelper$14;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$reflectedArg:Ljava/lang/Class;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/Class;)V
    .registers 5

    .line 1185
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$14;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p4, p0, Lorg/apache/tools/ant/IntrospectionHelper$14;->val$reflectedArg:Ljava/lang/Class;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1185
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$14;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Lorg/apache/tools/ant/types/EnumeratedAttribute;

    move-result-object p1

    return-object p1
.end method

.method public toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Lorg/apache/tools/ant/types/EnumeratedAttribute;
    .registers 5

    .line 1190
    :try_start_0
    iget-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$14;->val$reflectedArg:Ljava/lang/Class;

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/types/EnumeratedAttribute;
    :try_end_11
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_11} :catch_1f
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_11} :catch_1d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_11} :catch_1b
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_11} :catch_19
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_11} :catch_17
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_11} :catch_15

    .line 1196
    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/types/EnumeratedAttribute;->setValue(Ljava/lang/String;)V

    return-object p1

    :catch_15
    move-exception p1

    goto :goto_20

    :catch_17
    move-exception p1

    goto :goto_20

    :catch_19
    move-exception p1

    goto :goto_20

    :catch_1b
    move-exception p1

    goto :goto_20

    :catch_1d
    move-exception p1

    goto :goto_20

    :catch_1f
    move-exception p1

    .line 1194
    :goto_20
    invoke-static {p1}, Lorg/apache/tools/ant/BuildException;->of(Ljava/lang/Throwable;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass15 (org.apache.tools.ant.IntrospectionHelper$15)
.class Lorg/apache/tools/ant/IntrospectionHelper$15;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$attrName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)V
    .registers 5

    .line 1206
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$15;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p4, p0, Lorg/apache/tools/ant/IntrospectionHelper$15;->val$attrName:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Long;
    .registers 5

    .line 1210
    :try_start_0
    invoke-static {p2}, Lorg/apache/tools/ant/util/StringUtils;->parseHumanSizes(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_8} :catch_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    .line 1216
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 1212
    :catch_10
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$15;->val$attrName:Ljava/lang/String;

    aput-object v1, v0, p2

    const-string p2, "Can\'t assign non-numeric value \'%s\' to attribute %s"

    .line 1213
    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1206
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$15;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass16 (org.apache.tools.ant.IntrospectionHelper$16)
.class Lorg/apache/tools/ant/IntrospectionHelper$16;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$finalConstructor:Ljava/lang/reflect/Constructor;

.field final synthetic val$finalIncludeProject:Z

.field final synthetic val$reflectedArg:Ljava/lang/Class;


# direct methods
.method public static synthetic $r8$lambda$z43y5TFLKSM34HoeX5O_uVqVhkc(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .registers 1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;ZLjava/lang/reflect/Constructor;Ljava/lang/Class;)V
    .registers 7

    .line 1244
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$16;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-boolean p4, p0, Lorg/apache/tools/ant/IntrospectionHelper$16;->val$finalIncludeProject:Z

    iput-object p5, p0, Lorg/apache/tools/ant/IntrospectionHelper$16;->val$finalConstructor:Ljava/lang/reflect/Constructor;

    iput-object p6, p0, Lorg/apache/tools/ant/IntrospectionHelper$16;->val$reflectedArg:Ljava/lang/Class;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method

.method static synthetic lambda$toTargetType$0(Ljava/lang/Throwable;Ljava/lang/Throwable;)Z
    .registers 2

    if-eq p1, p0, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method


# virtual methods
.method public toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 9

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1248
    :try_start_3
    iget-boolean v3, p0, Lorg/apache/tools/ant/IntrospectionHelper$16;->val$finalIncludeProject:Z

    if-eqz v3, :cond_e

    new-array v3, v0, [Ljava/lang/Object;

    aput-object p1, v3, v1

    aput-object p2, v3, v2

    goto :goto_12

    :cond_e
    new-array v3, v2, [Ljava/lang/Object;

    aput-object p2, v3, v1

    .line 1251
    :goto_12
    iget-object v4, p0, Lorg/apache/tools/ant/IntrospectionHelper$16;->val$finalConstructor:Ljava/lang/reflect/Constructor;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz p1, :cond_1d

    .line 1253
    invoke-virtual {p1, v3}, Lorg/apache/tools/ant/Project;->setProjectReference(Ljava/lang/Object;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1d} :catch_1e

    :cond_1d
    return-object v3

    :catch_1e
    move-exception p1

    move-object v3, p1

    .line 1259
    :goto_20
    instance-of v4, v3, Ljava/lang/IllegalArgumentException;

    if-nez v4, :cond_4c

    .line 1265
    invoke-static {v3}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v4

    new-instance v5, Lorg/apache/tools/ant/IntrospectionHelper$16$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lorg/apache/tools/ant/IntrospectionHelper$16$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v4, v5}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v4

    new-instance v5, Lorg/apache/tools/ant/IntrospectionHelper$16$$ExternalSyntheticLambda1;

    invoke-direct {v5, v3}, Lorg/apache/tools/ant/IntrospectionHelper$16$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v4, v5}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object v3

    .line 1266
    invoke-virtual {v3}, Ljava/util/Optional;->isPresent()Z

    move-result v4

    if-eqz v4, :cond_47

    .line 1269
    invoke-virtual {v3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Throwable;

    goto :goto_20

    .line 1271
    :cond_47
    invoke-static {p1}, Lorg/apache/tools/ant/BuildException;->of(Ljava/lang/Throwable;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1

    .line 1260
    :cond_4c
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p2, v4, v1

    iget-object p2, p0, Lorg/apache/tools/ant/IntrospectionHelper$16;->val$reflectedArg:Ljava/lang/Class;

    aput-object p2, v4, v2

    .line 1262
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    aput-object p2, v4, v0

    const/4 p2, 0x3

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, p2

    const-string p2, "Can\'t convert value \'%s\' to type %s, reason: %s with message \'%s\'"

    .line 1260
    invoke-static {p2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$16$$ExternalSyntheticLambda0 (org.apache.tools.ant.IntrospectionHelper$16$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$16$$ExternalSyntheticLambda0;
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

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p1}, Lorg/apache/tools/ant/IntrospectionHelper$16;->$r8$lambda$z43y5TFLKSM34HoeX5O_uVqVhkc(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$16$$ExternalSyntheticLambda1 (org.apache.tools.ant.IntrospectionHelper$16$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$16$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Throwable;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$16$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$16$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Throwable;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/IntrospectionHelper$16;->lambda$toTargetType$0(Ljava/lang/Throwable;Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass17 (org.apache.tools.ant.IntrospectionHelper$17)
.class Lorg/apache/tools/ant/IntrospectionHelper$17;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->getEnumSetter(Ljava/lang/Class;Ljava/lang/reflect/Method;Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$reflectedArg:Ljava/lang/Class;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/Class;)V
    .registers 5

    .line 1280
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$17;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p4, p0, Lorg/apache/tools/ant/IntrospectionHelper$17;->val$reflectedArg:Ljava/lang/Class;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Enum;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/Project;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Enum<",
            "*>;"
        }
    .end annotation

    .line 1285
    :try_start_0
    iget-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$17;->val$reflectedArg:Ljava/lang/Class;

    .line 1286
    invoke-static {p1, p2}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p1
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p1

    .line 1291
    :catch_7
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\' is not a permitted value for "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$17;->val$reflectedArg:Ljava/lang/Class;

    .line 1292
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1280
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$17;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass18 (org.apache.tools.ant.IntrospectionHelper$18)
.class Lorg/apache/tools/ant/IntrospectionHelper$18;
.super Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAddTypeCreator(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$nestedObject:Ljava/lang/Object;

.field final synthetic val$realObject:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1616
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$18;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$18;->val$realObject:Ljava/lang/Object;

    iput-object p4, p0, Lorg/apache/tools/ant/IntrospectionHelper$18;->val$nestedObject:Ljava/lang/Object;

    invoke-direct {p0, p2}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;-><init>(Ljava/lang/reflect/Method;)V

    return-void
.end method


# virtual methods
.method create(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 1620
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper$18;->getMethod()Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "Configured"

    invoke-virtual {p1, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1f

    .line 1621
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper$18;->getMethod()Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$18;->val$realObject:Ljava/lang/Object;

    aput-object v1, p3, v0

    invoke-virtual {p1, p2, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1623
    :cond_1f
    iget-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$18;->val$nestedObject:Ljava/lang/Object;

    return-object p1
.end method

.method getRealObject()Ljava/lang/Object;
    .registers 2

    .line 1628
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$18;->val$realObject:Ljava/lang/Object;

    return-object v0
.end method

.method store(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation

    .line 1634
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper$18;->getMethod()Ljava/lang/reflect/Method;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Configured"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1f

    .line 1635
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper$18;->getMethod()Ljava/lang/reflect/Method;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$18;->val$realObject:Ljava/lang/Object;

    aput-object v2, v0, v1

    invoke-virtual {p2, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f
    return-void
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass2 (org.apache.tools.ant.IntrospectionHelper$2)
.class Lorg/apache/tools/ant/IntrospectionHelper$2;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)V
    .registers 6

    .line 1053
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$2;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p5, p0, Lorg/apache/tools/ant/IntrospectionHelper$2;->val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    invoke-direct {p0, p2, p3, p4}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;)V

    return-void
.end method


# virtual methods
.method bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1053
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$2;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/util/Optional;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/Project;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1057
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$2;->val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass3 (org.apache.tools.ant.IntrospectionHelper$3)
.class Lorg/apache/tools/ant/IntrospectionHelper$3;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;


# direct methods
.method public static synthetic $r8$lambda$3xarQn9-01mX0ryMDVLUOUVo4mo(I)Ljava/util/OptionalInt;
    .registers 1

    invoke-static {p0}, Ljava/util/OptionalInt;->of(I)Ljava/util/OptionalInt;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8ztn_HnA7Cd3jVD8V42p8P2lXeo()Ljava/util/OptionalInt;
    .registers 1

    invoke-static {}, Ljava/util/OptionalInt;->empty()Ljava/util/OptionalInt;

    move-result-object v0

    return-object v0
.end method

.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)V
    .registers 6

    .line 1063
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$3;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p5, p0, Lorg/apache/tools/ant/IntrospectionHelper$3;->val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    invoke-direct {p0, p2, p3, p4}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;)V

    return-void
.end method


# virtual methods
.method bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1063
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$3;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/util/OptionalInt;

    move-result-object p1

    return-object p1
.end method

.method toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/util/OptionalInt;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1067
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$3;->val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/IntrospectionHelper$3$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/apache/tools/ant/IntrospectionHelper$3$$ExternalSyntheticLambda0;-><init>()V

    .line 1068
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/IntrospectionHelper$3$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/apache/tools/ant/IntrospectionHelper$3$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/OptionalInt;

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$3$$ExternalSyntheticLambda0 (org.apache.tools.ant.IntrospectionHelper$3$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$3$$ExternalSyntheticLambda0;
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

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lorg/apache/tools/ant/IntrospectionHelper$3;->$r8$lambda$3xarQn9-01mX0ryMDVLUOUVo4mo(I)Ljava/util/OptionalInt;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$3$$ExternalSyntheticLambda1 (org.apache.tools.ant.IntrospectionHelper$3$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$3$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/IntrospectionHelper$3;->$r8$lambda$8ztn_HnA7Cd3jVD8V42p8P2lXeo()Ljava/util/OptionalInt;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass4 (org.apache.tools.ant.IntrospectionHelper$4)
.class Lorg/apache/tools/ant/IntrospectionHelper$4;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;


# direct methods
.method public static synthetic $r8$lambda$BCNZXEX26QKXfYQO9PRp7ynYlY4(J)Ljava/util/OptionalLong;
    .registers 2

    invoke-static {p0, p1}, Ljava/util/OptionalLong;->of(J)Ljava/util/OptionalLong;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CCBlbDhMal_Qn-vd1qnjtKuWRW4()Ljava/util/OptionalLong;
    .registers 1

    invoke-static {}, Ljava/util/OptionalLong;->empty()Ljava/util/OptionalLong;

    move-result-object v0

    return-object v0
.end method

.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)V
    .registers 6

    .line 1074
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$4;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p5, p0, Lorg/apache/tools/ant/IntrospectionHelper$4;->val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    invoke-direct {p0, p2, p3, p4}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;)V

    return-void
.end method


# virtual methods
.method bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1074
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$4;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/util/OptionalLong;

    move-result-object p1

    return-object p1
.end method

.method toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/util/OptionalLong;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1078
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$4;->val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/IntrospectionHelper$4$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/apache/tools/ant/IntrospectionHelper$4$$ExternalSyntheticLambda0;-><init>()V

    .line 1079
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/IntrospectionHelper$4$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/apache/tools/ant/IntrospectionHelper$4$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/OptionalLong;

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$4$$ExternalSyntheticLambda0 (org.apache.tools.ant.IntrospectionHelper$4$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$4$$ExternalSyntheticLambda0;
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
    .registers 4

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/apache/tools/ant/IntrospectionHelper$4;->$r8$lambda$BCNZXEX26QKXfYQO9PRp7ynYlY4(J)Ljava/util/OptionalLong;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$4$$ExternalSyntheticLambda1 (org.apache.tools.ant.IntrospectionHelper$4$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$4$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/IntrospectionHelper$4;->$r8$lambda$CCBlbDhMal_Qn-vd1qnjtKuWRW4()Ljava/util/OptionalLong;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass5 (org.apache.tools.ant.IntrospectionHelper$5)
.class Lorg/apache/tools/ant/IntrospectionHelper$5;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;


# direct methods
.method public static synthetic $r8$lambda$4mced6z7jB3cby1ZmxvwCq4gyhg(D)Ljava/util/OptionalDouble;
    .registers 2

    invoke-static {p0, p1}, Ljava/util/OptionalDouble;->of(D)Ljava/util/OptionalDouble;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ysWjTWCgmTcuXM_G-7hjYksywHE()Ljava/util/OptionalDouble;
    .registers 1

    invoke-static {}, Ljava/util/OptionalDouble;->empty()Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method

.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)V
    .registers 6

    .line 1085
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$5;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p5, p0, Lorg/apache/tools/ant/IntrospectionHelper$5;->val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    invoke-direct {p0, p2, p3, p4}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;)V

    return-void
.end method


# virtual methods
.method toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1089
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$5;->val$wrapped:Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/IntrospectionHelper$5$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/apache/tools/ant/IntrospectionHelper$5$$ExternalSyntheticLambda0;-><init>()V

    .line 1090
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lorg/apache/tools/ant/IntrospectionHelper$5$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/apache/tools/ant/IntrospectionHelper$5$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$5$$ExternalSyntheticLambda0 (org.apache.tools.ant.IntrospectionHelper$5$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$5$$ExternalSyntheticLambda0;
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
    .registers 4

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/apache/tools/ant/IntrospectionHelper$5;->$r8$lambda$4mced6z7jB3cby1ZmxvwCq4gyhg(D)Ljava/util/OptionalDouble;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$5$$ExternalSyntheticLambda1 (org.apache.tools.ant.IntrospectionHelper$5$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$5$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/IntrospectionHelper$5;->$r8$lambda$ysWjTWCgmTcuXM_G-7hjYksywHE()Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass6 (org.apache.tools.ant.IntrospectionHelper$6)
.class Lorg/apache/tools/ant/IntrospectionHelper$6;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V
    .registers 4

    .line 1100
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$6;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1104
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "Internal ant problem - this should not get called"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass7 (org.apache.tools.ant.IntrospectionHelper$7)
.class Lorg/apache/tools/ant/IntrospectionHelper$7;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V
    .registers 4

    .line 1111
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$7;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1111
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$7;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    return-object p2
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass8 (org.apache.tools.ant.IntrospectionHelper$8)
.class Lorg/apache/tools/ant/IntrospectionHelper$8;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field final synthetic val$attrName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)V
    .registers 5

    .line 1120
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$8;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p4, p0, Lorg/apache/tools/ant/IntrospectionHelper$8;->val$attrName:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Character;
    .registers 4

    .line 1123
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_10

    const/4 p1, 0x0

    .line 1127
    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    return-object p1

    .line 1124
    :cond_10
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "The value \"\" is not a legal value for attribute \""

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$8;->val$attrName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1120
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$8;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Character;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AnonymousClass9 (org.apache.tools.ant.IntrospectionHelper$9)
.class Lorg/apache/tools/ant/IntrospectionHelper$9;
.super Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/IntrospectionHelper;->createAttributeSetter(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/lang/String;)Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Class;)V
    .registers 4

    .line 1133
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$9;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 1136
    invoke-static {p2}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1133
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$9;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AddNestedCreator (org.apache.tools.ant.IntrospectionHelper$AddNestedCreator)
.class Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;
.super Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/IntrospectionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AddNestedCreator"
.end annotation


# static fields
.field static final ADD:I = 0x1

.field static final ADD_CONFIGURED:I = 0x2


# instance fields
.field private final behavior:I

.field private final constructor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/reflect/Constructor;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Method;",
            "Ljava/lang/reflect/Constructor<",
            "*>;I)V"
        }
    .end annotation

    .line 1482
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;-><init>(Ljava/lang/reflect/Method;)V

    .line 1483
    iput-object p2, p0, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;->constructor:Ljava/lang/reflect/Constructor;

    .line 1484
    iput p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;->behavior:I

    return-void
.end method

.method private istore(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 1519
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;->getMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method create(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation

    const/4 v0, 0x1

    if-nez p3, :cond_18

    .line 1496
    iget-object p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;->constructor:Ljava/lang/reflect/Constructor;

    .line 1497
    invoke-virtual {p3}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    array-length v1, v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    new-array v1, v2, [Ljava/lang/Object;

    goto :goto_14

    :cond_10
    new-array v1, v0, [Ljava/lang/Object;

    aput-object p1, v1, v2

    .line 1496
    :goto_14
    invoke-virtual {p3, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 1500
    :cond_18
    instance-of v1, p3, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    if-eqz v1, :cond_22

    .line 1501
    check-cast p3, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    invoke-virtual {p3, p1}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->createObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p3

    .line 1503
    :cond_22
    iget p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;->behavior:I

    if-ne p1, v0, :cond_29

    .line 1504
    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;->istore(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_29
    return-object p3
.end method

.method isPolyMorphic()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method store(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation

    .line 1512
    iget v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;->behavior:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_8

    .line 1513
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/IntrospectionHelper$AddNestedCreator;->istore(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_8
    return-void
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.AttributeSetter (org.apache.tools.ant.IntrospectionHelper$AttributeSetter)
.class abstract Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;
.super Ljava/lang/Object;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/IntrospectionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "AttributeSetter"
.end annotation


# instance fields
.field private final method:Ljava/lang/reflect/Method;

.field private final supplyWhenNull:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "*>;"
        }
    .end annotation
.end field

.field private final type:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/Class;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Method;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 1533
    new-instance v0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/Class;Ljava/util/function/Supplier;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Method;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/function/Supplier<",
            "*>;)V"
        }
    .end annotation

    .line 1537
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1538
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->method:Ljava/lang/reflect/Method;

    .line 1539
    iput-object p2, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->type:Ljava/lang/Class;

    .line 1540
    iput-object p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->supplyWhenNull:Ljava/util/function/Supplier;

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)Ljava/lang/Class;
    .registers 1

    .line 1527
    iget-object p0, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->type:Ljava/lang/Class;

    return-object p0
.end method

.method static synthetic access$300(Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;)Ljava/lang/reflect/Method;
    .registers 1

    .line 1527
    iget-object p0, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->method:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic lambda$new$0()Ljava/lang/Object;
    .registers 1

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method final setObject(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 1545
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->type:Ljava/lang/Class;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_50

    .line 1547
    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v3

    if-eqz v3, :cond_36

    if-eqz p3, :cond_1b

    .line 1552
    invoke-static {}, Lorg/apache/tools/ant/IntrospectionHelper;->access$600()Ljava/util/Map;

    move-result-object v0

    iget-object v3, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->type:Ljava/lang/Class;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    goto :goto_36

    .line 1549
    :cond_1b
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->method:Ljava/lang/reflect/Method;

    .line 1550
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "set"

    invoke-static {v0, v3}, Lorg/apache/tools/ant/IntrospectionHelper;->access$500(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p3, v1

    aput-object p2, p3, v2

    const-string p2, "Attempt to set primitive %s to null on %s"

    invoke-direct {p1, p2, p3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_36
    :goto_36
    if-nez p3, :cond_3e

    .line 1555
    iget-object p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->supplyWhenNull:Ljava/util/function/Supplier;

    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p3

    :cond_3e
    if-eqz p3, :cond_46

    .line 1557
    invoke-virtual {v0, p3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    .line 1558
    :cond_46
    iget-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->method:Ljava/lang/reflect/Method;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p3, v0, v1

    invoke-virtual {p1, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1562
    :cond_50
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->method:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    aput-object p1, v2, v1

    invoke-virtual {v0, p2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method toTargetType(Lorg/apache/tools/ant/Project;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1566
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$AttributeSetter$$ExternalSyntheticLambda0 (org.apache.tools.ant.IntrospectionHelper$AttributeSetter$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/IntrospectionHelper$AttributeSetter;->lambda$new$0()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.CreateNestedCreator (org.apache.tools.ant.IntrospectionHelper$CreateNestedCreator)
.class Lorg/apache/tools/ant/IntrospectionHelper$CreateNestedCreator;
.super Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/IntrospectionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CreateNestedCreator"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/reflect/Method;)V
    .registers 2

    .line 1462
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;-><init>(Ljava/lang/reflect/Method;)V

    return-void
.end method


# virtual methods
.method create(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 1468
    invoke-virtual {p0}, Lorg/apache/tools/ant/IntrospectionHelper$CreateNestedCreator;->getMethod()Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p3, 0x0

    new-array p3, p3, [Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.Creator (org.apache.tools.ant.IntrospectionHelper$Creator)
.class public final Lorg/apache/tools/ant/IntrospectionHelper$Creator;
.super Ljava/lang/Object;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/IntrospectionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Creator"
.end annotation


# instance fields
.field private final nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

.field private nestedObject:Ljava/lang/Object;

.field private final parent:Ljava/lang/Object;

.field private polyType:Ljava/lang/String;

.field private final project:Lorg/apache/tools/ant/Project;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;)V
    .registers 4

    .line 1355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1356
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->project:Lorg/apache/tools/ant/Project;

    .line 1357
    iput-object p2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->parent:Ljava/lang/Object;

    .line 1358
    iput-object p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;Lorg/apache/tools/ant/IntrospectionHelper$1;)V
    .registers 5

    .line 1335
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/tools/ant/IntrospectionHelper$Creator;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;)V

    return-void
.end method


# virtual methods
.method public create()Ljava/lang/Object;
    .registers 5

    .line 1376
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    if-eqz v0, :cond_3c

    .line 1377
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    invoke-virtual {v0}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->isPolyMorphic()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1381
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->project:Lorg/apache/tools/ant/Project;

    invoke-static {v0}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v0

    .line 1382
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/ComponentHelper;->createComponent(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    if-eqz v0, :cond_1d

    goto :goto_3c

    .line 1384
    :cond_1d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to create object of type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1378
    :cond_34
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Not allowed to use the polymorphic form for this element"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1388
    :cond_3c
    :goto_3c
    :try_start_3c
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->project:Lorg/apache/tools/ant/Project;

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->parent:Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2, v3}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->create(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    .line 1389
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->project:Lorg/apache/tools/ant/Project;

    if-eqz v1, :cond_51

    .line 1390
    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/Project;->setProjectReference(Ljava/lang/Object;)V

    .line 1392
    :cond_51
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;
    :try_end_53
    .catch Ljava/lang/IllegalAccessException; {:try_start_3c .. :try_end_53} :catch_79
    .catch Ljava/lang/InstantiationException; {:try_start_3c .. :try_end_53} :catch_77
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3c .. :try_end_53} :catch_5a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_3c .. :try_end_53} :catch_54

    return-object v0

    :catch_54
    move-exception v0

    .line 1401
    invoke-static {v0}, Lorg/apache/tools/ant/IntrospectionHelper;->access$400(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0

    :catch_5a
    move-exception v0

    .line 1396
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    if-nez v1, :cond_60

    .line 1397
    throw v0

    .line 1399
    :cond_60
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid type used "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_77
    move-exception v0

    goto :goto_7a

    :catch_79
    move-exception v0

    .line 1394
    :goto_7a
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getRealObject()Ljava/lang/Object;
    .registers 2

    .line 1409
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    invoke-virtual {v0}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->getRealObject()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public setPolyType(Ljava/lang/String;)V
    .registers 2

    .line 1367
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    return-void
.end method

.method public store()V
    .registers 4

    .line 1418
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedCreator:Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;

    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->parent:Ljava/lang/Object;

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->nestedObject:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->store(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_9
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_9} :catch_2f
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_9} :catch_2d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_9} :catch_10
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    .line 1427
    invoke-static {v0}, Lorg/apache/tools/ant/IntrospectionHelper;->access$400(Ljava/lang/reflect/InvocationTargetException;)Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0

    :catch_10
    move-exception v0

    .line 1422
    iget-object v1, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    if-nez v1, :cond_16

    .line 1423
    throw v0

    .line 1425
    :cond_16
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid type used "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/IntrospectionHelper$Creator;->polyType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_2d
    move-exception v0

    goto :goto_30

    :catch_2f
    move-exception v0

    .line 1420
    :goto_30
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.MethodAndObject (org.apache.tools.ant.IntrospectionHelper$MethodAndObject)
.class Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;
.super Ljava/lang/Object;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/IntrospectionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MethodAndObject"
.end annotation


# instance fields
.field private final method:Ljava/lang/reflect/Method;

.field private final object:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    .registers 3

    .line 1709
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1710
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;->method:Ljava/lang/reflect/Method;

    .line 1711
    iput-object p2, p0, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;->object:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$700(Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;)Ljava/lang/Object;
    .registers 1

    .line 1706
    iget-object p0, p0, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;->object:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$800(Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;)Ljava/lang/reflect/Method;
    .registers 1

    .line 1706
    iget-object p0, p0, Lorg/apache/tools/ant/IntrospectionHelper$MethodAndObject;->method:Ljava/lang/reflect/Method;

    return-object p0
.end method

###### Class org.apache.tools.ant.IntrospectionHelper.NestedCreator (org.apache.tools.ant.IntrospectionHelper$NestedCreator)
.class abstract Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
.super Ljava/lang/Object;
.source "IntrospectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/IntrospectionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "NestedCreator"
.end annotation


# instance fields
.field private final method:Ljava/lang/reflect/Method;


# direct methods
.method protected constructor <init>(Ljava/lang/reflect/Method;)V
    .registers 2

    .line 1439
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1440
    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->method:Ljava/lang/reflect/Method;

    return-void
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;)Ljava/lang/reflect/Method;
    .registers 1

    .line 1436
    iget-object p0, p0, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->method:Ljava/lang/reflect/Method;

    return-object p0
.end method


# virtual methods
.method abstract create(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation
.end method

.method getMethod()Ljava/lang/reflect/Method;
    .registers 2

    .line 1443
    iget-object v0, p0, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;->method:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method getRealObject()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method isPolyMorphic()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method store(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation

    return-void
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda0 (org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/IntrospectionHelper;->$r8$lambda$4yQZHbrhl8yIF5ybT1K4kksnFcI()Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda1 (org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/IntrospectionHelper;->$r8$lambda$K053k4pptvuCknsNmeoS63Q39so()Ljava/util/OptionalInt;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda2 (org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/IntrospectionHelper;->$r8$lambda$Pm2OuTneGwX3VvSZp8zmmfQK2YY()Ljava/util/OptionalLong;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda3 (org.apache.tools.ant.IntrospectionHelper$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/IntrospectionHelper$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/IntrospectionHelper;->$r8$lambda$LegqZmzQhhH-cXPBYq3j-U41XmQ()Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method
