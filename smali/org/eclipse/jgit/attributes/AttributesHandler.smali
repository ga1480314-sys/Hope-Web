###### Class org.eclipse.jgit.attributes.AttributesHandler (org.eclipse.jgit.attributes.AttributesHandler)
.class public Lorg/eclipse/jgit/attributes/AttributesHandler;
.super Ljava/lang/Object;
.source "AttributesHandler.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State:[I = null

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType:[I = null

.field private static final BINARY_RULE_ATTRIBUTES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/attributes/Attribute;",
            ">;"
        }
    .end annotation
.end field

.field private static final BINARY_RULE_KEY:Ljava/lang/String; = "binary"

.field private static final MACRO_PREFIX:Ljava/lang/String; = "[attr]"


# instance fields
.field private final expansions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/attributes/Attribute;",
            ">;>;"
        }
    .end annotation
.end field

.field private final globalNode:Lorg/eclipse/jgit/attributes/AttributesNode;

.field private final infoNode:Lorg/eclipse/jgit/attributes/AttributesNode;

.field private final treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State()[I
    .registers 3

    .line 72
    sget-object v0, Lorg/eclipse/jgit/attributes/AttributesHandler;->$SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State:[I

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
    sput-object v0, Lorg/eclipse/jgit/attributes/AttributesHandler;->$SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType()[I
    .registers 3

    .line 72
    sget-object v0, Lorg/eclipse/jgit/attributes/AttributesHandler;->$SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->values()[Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    sput-object v0, Lorg/eclipse/jgit/attributes/AttributesHandler;->$SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 81
    new-instance v0, Lorg/eclipse/jgit/attributes/AttributesRule;

    const-string v1, "[attr]binary"

    const-string v2, "-diff -merge -text"

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/attributes/AttributesRule;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/AttributesRule;->getAttributes()Ljava/util/List;

    move-result-object v0

    .line 81
    sput-object v0, Lorg/eclipse/jgit/attributes/AttributesHandler;->BINARY_RULE_ATTRIBUTES:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/treewalk/TreeWalk;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->expansions:Ljava/util/Map;

    .line 103
    iput-object p1, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    .line 104
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getAttributesNodeProvider()Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_18

    .line 106
    invoke-interface {v1}, Lorg/eclipse/jgit/attributes/AttributesNodeProvider;->getGlobalAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v3

    goto :goto_19

    :cond_18
    move-object v3, v2

    .line 105
    :goto_19
    iput-object v3, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->globalNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    if-eqz v1, :cond_21

    .line 108
    invoke-interface {v1}, Lorg/eclipse/jgit/attributes/AttributesNodeProvider;->getInfoAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v2

    .line 107
    :cond_21
    iput-object v2, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->infoNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    .line 112
    const-class v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(Ljava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 111
    invoke-static {v1}, Lorg/eclipse/jgit/attributes/AttributesHandler;->rootOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 114
    const-class v4, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(Ljava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 113
    invoke-static {v4}, Lorg/eclipse/jgit/attributes/AttributesHandler;->rootOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 116
    const-class v5, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {p1, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(Ljava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    .line 115
    invoke-static {v5}, Lorg/eclipse/jgit/attributes/AttributesHandler;->rootOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    .line 110
    invoke-static {p1, v1, v4, v5}, Lorg/eclipse/jgit/attributes/AttributesHandler;->attributesNode(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheIterator;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object p1

    const-string v1, "binary"

    .line 118
    sget-object v4, Lorg/eclipse/jgit/attributes/AttributesHandler;->BINARY_RULE_ATTRIBUTES:Ljava/util/List;

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x3

    new-array v1, v0, [Lorg/eclipse/jgit/attributes/AttributesNode;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 p1, 0x2

    aput-object v2, v1, p1

    :goto_64
    if-lt v4, v0, :cond_67

    return-void

    .line 120
    :cond_67
    aget-object p1, v1, v4

    if-nez p1, :cond_6c

    goto :goto_7a

    .line 124
    :cond_6c
    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/AttributesNode;->getRules()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_74
    :goto_74
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_7d

    :goto_7a
    add-int/lit8 v4, v4, 0x1

    goto :goto_64

    :cond_7d
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/attributes/AttributesRule;

    .line 125
    invoke-virtual {v2}, Lorg/eclipse/jgit/attributes/AttributesRule;->getPattern()Ljava/lang/String;

    move-result-object v3

    const-string v5, "[attr]"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_74

    .line 126
    iget-object v3, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->expansions:Ljava/util/Map;

    invoke-virtual {v2}, Lorg/eclipse/jgit/attributes/AttributesRule;->getPattern()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x6

    .line 127
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 128
    invoke-virtual {v2}, Lorg/eclipse/jgit/attributes/AttributesRule;->getAttributes()Ljava/util/List;

    move-result-object v2

    .line 126
    invoke-interface {v3, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_74
.end method

.method private static attributesNode(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheIterator;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 7
    .param p1    # Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .param p2    # Lorg/eclipse/jgit/dircache/DirCacheIterator;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .param p3    # Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 384
    invoke-static {}, Lorg/eclipse/jgit/attributes/AttributesHandler;->$SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType()[I

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getOperationType()Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_57

    const/4 v1, 0x2

    if-ne v0, v1, :cond_34

    if-eqz p1, :cond_1b

    .line 387
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v2

    :cond_1b
    if-nez v2, :cond_27

    if-eqz p2, :cond_27

    .line 391
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getEntryAttributesNode(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v2

    :cond_27
    if-nez v2, :cond_76

    if-eqz p3, :cond_76

    .line 395
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p0

    invoke-virtual {p3, p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryAttributesNode(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v2

    goto :goto_76

    .line 412
    :cond_34
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 413
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "The only supported operation types are:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 414
    sget-object p2, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 415
    sget-object p2, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 413
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 412
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_57
    if-eqz p3, :cond_61

    .line 401
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryAttributesNode(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v2

    :cond_61
    if-nez v2, :cond_6e

    if-eqz p2, :cond_6e

    .line 405
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p0

    invoke-virtual {p2, p0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getEntryAttributesNode(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object p0

    move-object v2, p0

    :cond_6e
    if-nez v2, :cond_76

    if-eqz p1, :cond_76

    .line 408
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v2

    :cond_76
    :goto_76
    return-object v2
.end method

.method private mergeGlobalAttributes(Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V
    .registers 5

    .line 186
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->globalNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/eclipse/jgit/attributes/AttributesHandler;->mergeAttributes(Lorg/eclipse/jgit/attributes/AttributesNode;Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V

    return-void
.end method

.method private mergeInfoAttributes(Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V
    .registers 5

    .line 204
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->infoNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/eclipse/jgit/attributes/AttributesHandler;->mergeAttributes(Lorg/eclipse/jgit/attributes/AttributesNode;Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V

    return-void
.end method

.method private mergePerDirectoryEntryAttributes(Ljava/lang/String;IZLorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheIterator;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/attributes/Attributes;)V
    .registers 19
    .param p4    # Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .param p5    # Lorg/eclipse/jgit/dircache/DirCacheIterator;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .param p6    # Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v8, p0

    move-object v1, p1

    move-object v0, p4

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    if-nez v0, :cond_d

    if-nez v2, :cond_d

    if-eqz v3, :cond_4e

    .line 236
    :cond_d
    iget-object v4, v8, Lorg/eclipse/jgit/attributes/AttributesHandler;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    .line 235
    invoke-static {v4, p4, v2, v3}, Lorg/eclipse/jgit/attributes/AttributesHandler;->attributesNode(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheIterator;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v4

    if-eqz v4, :cond_22

    add-int/lit8 v5, p2, 0x1

    .line 239
    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    move v6, p3

    move-object/from16 v7, p7

    .line 238
    invoke-virtual {p0, v4, v5, p3, v7}, Lorg/eclipse/jgit/attributes/AttributesHandler;->mergeAttributes(Lorg/eclipse/jgit/attributes/AttributesNode;Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_25

    :cond_22
    move v6, p3

    move-object/from16 v7, p7

    :goto_25
    const/16 v4, 0x2f

    add-int/lit8 v5, p2, -0x1

    .line 243
    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v4

    .line 244
    invoke-static {p4}, Lorg/eclipse/jgit/attributes/AttributesHandler;->parentOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-static/range {p5 .. p5}, Lorg/eclipse/jgit/attributes/AttributesHandler;->parentOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 245
    invoke-static/range {p6 .. p6}, Lorg/eclipse/jgit/attributes/AttributesHandler;->parentOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-object v0, p0

    move-object v1, p1

    move v2, v4

    move v3, p3

    move-object v4, v5

    move-object v5, v9

    move-object v6, v10

    move-object/from16 v7, p7

    .line 242
    invoke-direct/range {v0 .. v7}, Lorg/eclipse/jgit/attributes/AttributesHandler;->mergePerDirectoryEntryAttributes(Ljava/lang/String;IZLorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheIterator;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/attributes/Attributes;)V

    :cond_4e
    return-void
.end method

.method private static parentOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 4
    .param p0    # Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;",
            ">(TT;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 424
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 425
    iget-object p0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 426
    invoke-virtual {v1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 427
    invoke-virtual {v1, p0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    return-object p0

    :cond_17
    return-object v0
.end method

.method private static rootOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 4
    .param p0    # Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;",
            ">(TT;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    move-object v1, p0

    :goto_5
    if-eqz v1, :cond_f

    .line 436
    iget-object v2, v1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v2, :cond_c

    goto :goto_f

    .line 437
    :cond_c
    iget-object v1, v1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    goto :goto_5

    .line 440
    :cond_f
    :goto_f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 441
    invoke-virtual {p0, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 442
    invoke-virtual {p0, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    return-object p0

    :cond_20
    return-object v0
.end method


# virtual methods
.method protected expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V
    .registers 10

    .line 299
    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/attributes/Attributes;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 303
    :cond_b
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/attributes/Attributes;->put(Lorg/eclipse/jgit/attributes/Attribute;)V

    .line 305
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->expansions:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1d

    return-void

    .line 309
    :cond_1d
    invoke-static {}, Lorg/eclipse/jgit/attributes/AttributesHandler;->$SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State()[I

    move-result-object v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/Attribute;->getState()Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/attributes/Attribute$State;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x3

    const/4 v4, 0x2

    if-eq v1, v4, :cond_a5

    if-eq v1, v3, :cond_85

    const/4 v5, 0x4

    if-eq v1, v5, :cond_4b

    .line 355
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_39
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_41

    goto/16 :goto_af

    :cond_41
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/attributes/Attribute;

    .line 356
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/attributes/AttributesHandler;->expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_39

    .line 331
    :cond_4b
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_56

    goto :goto_af

    :cond_56
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/attributes/Attribute;

    .line 332
    invoke-static {}, Lorg/eclipse/jgit/attributes/AttributesHandler;->$SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State()[I

    move-result-object v5

    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/Attribute;->getState()Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/attributes/Attribute$State;->ordinal()I

    move-result v6

    aget v5, v5, v6

    if-eq v5, v2, :cond_81

    if-eq v5, v4, :cond_81

    if-eq v5, v3, :cond_81

    .line 340
    new-instance v5, Lorg/eclipse/jgit/attributes/Attribute;

    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/Attribute;->getValue()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v0, v6}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v5, p2}, Lorg/eclipse/jgit/attributes/AttributesHandler;->expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_4f

    .line 336
    :cond_81
    invoke-virtual {p0, v0, p2}, Lorg/eclipse/jgit/attributes/AttributesHandler;->expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_4f

    .line 347
    :cond_85
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_89
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_90

    goto :goto_af

    :cond_90
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/attributes/Attribute;

    .line 348
    new-instance v1, Lorg/eclipse/jgit/attributes/Attribute;

    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSPECIFIED:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;)V

    invoke-virtual {p0, v1, p2}, Lorg/eclipse/jgit/attributes/AttributesHandler;->expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_89

    .line 311
    :cond_a5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b0

    :goto_af
    return-void

    :cond_b0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/attributes/Attribute;

    .line 312
    invoke-static {}, Lorg/eclipse/jgit/attributes/AttributesHandler;->$SWITCH_TABLE$org$eclipse$jgit$attributes$Attribute$State()[I

    move-result-object v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/Attribute;->getState()Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/attributes/Attribute$State;->ordinal()I

    move-result v5

    aget v1, v1, v5

    if-eq v1, v2, :cond_ec

    if-eq v1, v4, :cond_dd

    if-eq v1, v3, :cond_ce

    .line 325
    invoke-virtual {p0, v0, p2}, Lorg/eclipse/jgit/attributes/AttributesHandler;->expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_a9

    .line 320
    :cond_ce
    new-instance v1, Lorg/eclipse/jgit/attributes/Attribute;

    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v0

    sget-object v5, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSPECIFIED:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-direct {v1, v0, v5}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;)V

    invoke-virtual {p0, v1, p2}, Lorg/eclipse/jgit/attributes/AttributesHandler;->expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_a9

    .line 317
    :cond_dd
    new-instance v1, Lorg/eclipse/jgit/attributes/Attribute;

    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v0

    sget-object v5, Lorg/eclipse/jgit/attributes/Attribute$State;->SET:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-direct {v1, v0, v5}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;)V

    invoke-virtual {p0, v1, p2}, Lorg/eclipse/jgit/attributes/AttributesHandler;->expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_a9

    .line 314
    :cond_ec
    new-instance v1, Lorg/eclipse/jgit/attributes/Attribute;

    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v0

    sget-object v5, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSET:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-direct {v1, v0, v5}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;)V

    invoke-virtual {p0, v1, p2}, Lorg/eclipse/jgit/attributes/AttributesHandler;->expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_a9
.end method

.method public getAttributes()Lorg/eclipse/jgit/attributes/Attributes;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v0

    .line 144
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_14

    const/4 v1, 0x1

    move v9, v1

    goto :goto_15

    :cond_14
    move v9, v3

    .line 145
    :goto_15
    new-instance v10, Lorg/eclipse/jgit/attributes/Attributes;

    new-array v1, v3, [Lorg/eclipse/jgit/attributes/Attribute;

    invoke-direct {v10, v1}, Lorg/eclipse/jgit/attributes/Attributes;-><init>([Lorg/eclipse/jgit/attributes/Attribute;)V

    .line 148
    invoke-direct {p0, v0, v9, v10}, Lorg/eclipse/jgit/attributes/AttributesHandler;->mergeInfoAttributes(Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V

    const/16 v1, 0x2f

    .line 151
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 153
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const-class v2, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(Ljava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 154
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const-class v2, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(Ljava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 155
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/AttributesHandler;->treeWalk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const-class v2, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(Ljava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-object v1, p0

    move-object v2, v0

    move v4, v9

    move-object v8, v10

    .line 151
    invoke-direct/range {v1 .. v8}, Lorg/eclipse/jgit/attributes/AttributesHandler;->mergePerDirectoryEntryAttributes(Ljava/lang/String;IZLorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheIterator;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/attributes/Attributes;)V

    .line 159
    invoke-direct {p0, v0, v9, v10}, Lorg/eclipse/jgit/attributes/AttributesHandler;->mergeGlobalAttributes(Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V

    .line 163
    invoke-virtual {v10}, Lorg/eclipse/jgit/attributes/Attributes;->getAll()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_58
    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_5f

    return-object v10

    :cond_5f
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/attributes/Attribute;

    .line 164
    invoke-virtual {v1}, Lorg/eclipse/jgit/attributes/Attribute;->getState()Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSPECIFIED:Lorg/eclipse/jgit/attributes/Attribute$State;

    if-ne v2, v3, :cond_58

    .line 165
    invoke-virtual {v1}, Lorg/eclipse/jgit/attributes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Lorg/eclipse/jgit/attributes/Attributes;->remove(Ljava/lang/String;)V

    goto :goto_58
.end method

.method protected mergeAttributes(Lorg/eclipse/jgit/attributes/AttributesNode;Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V
    .registers 7
    .param p1    # Lorg/eclipse/jgit/attributes/AttributesNode;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-nez p1, :cond_3

    return-void

    .line 269
    :cond_3
    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/AttributesNode;->getRules()Ljava/util/List;

    move-result-object p1

    .line 273
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p1

    .line 274
    :cond_f
    :goto_f
    invoke-interface {p1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-nez v0, :cond_16

    return-void

    .line 275
    :cond_16
    invoke-interface {p1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/attributes/AttributesRule;

    .line 276
    invoke-virtual {v0, p2, p3}, Lorg/eclipse/jgit/attributes/AttributesRule;->isMatch(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 277
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/AttributesRule;->getAttributes()Ljava/util/List;

    move-result-object v1

    .line 278
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/AttributesRule;->getAttributes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v1, v0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 281
    :goto_32
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v1

    if-nez v1, :cond_39

    goto :goto_f

    .line 282
    :cond_39
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/attributes/Attribute;

    invoke-virtual {p0, v1, p4}, Lorg/eclipse/jgit/attributes/AttributesHandler;->expandMacro(Lorg/eclipse/jgit/attributes/Attribute;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_32
.end method
