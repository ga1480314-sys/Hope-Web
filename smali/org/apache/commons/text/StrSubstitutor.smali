###### Class org.apache.commons.text.StrSubstitutor (org.apache.commons.text.StrSubstitutor)
.class public Lorg/apache/commons/text/StrSubstitutor;
.super Ljava/lang/Object;
.source "StrSubstitutor.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final DEFAULT_ESCAPE:C = '$'

.field public static final DEFAULT_PREFIX:Lorg/apache/commons/text/StrMatcher;

.field public static final DEFAULT_SUFFIX:Lorg/apache/commons/text/StrMatcher;

.field public static final DEFAULT_VALUE_DELIMITER:Lorg/apache/commons/text/StrMatcher;


# instance fields
.field private disableSubstitutionInValues:Z

.field private enableSubstitutionInVariables:Z

.field private escapeChar:C

.field private prefixMatcher:Lorg/apache/commons/text/StrMatcher;

.field private preserveEscapes:Z

.field private suffixMatcher:Lorg/apache/commons/text/StrMatcher;

.field private valueDelimiterMatcher:Lorg/apache/commons/text/StrMatcher;

.field private variableResolver:Lorg/apache/commons/text/StrLookup;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/text/StrLookup<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "${"

    .line 137
    invoke-static {v0}, Lorg/apache/commons/text/StrMatcher;->stringMatcher(Ljava/lang/String;)Lorg/apache/commons/text/StrMatcher;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_PREFIX:Lorg/apache/commons/text/StrMatcher;

    const-string/jumbo v0, "}"

    .line 142
    invoke-static {v0}, Lorg/apache/commons/text/StrMatcher;->stringMatcher(Ljava/lang/String;)Lorg/apache/commons/text/StrMatcher;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_SUFFIX:Lorg/apache/commons/text/StrMatcher;

    const-string v0, ":-"

    .line 147
    invoke-static {v0}, Lorg/apache/commons/text/StrMatcher;->stringMatcher(Ljava/lang/String;)Lorg/apache/commons/text/StrMatcher;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_VALUE_DELIMITER:Lorg/apache/commons/text/StrMatcher;

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    const/4 v0, 0x0

    .line 260
    move-object v1, v0

    check-cast v1, Lorg/apache/commons/text/StrLookup;

    sget-object v1, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_PREFIX:Lorg/apache/commons/text/StrMatcher;

    sget-object v2, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_SUFFIX:Lorg/apache/commons/text/StrMatcher;

    const/16 v3, 0x24

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Lorg/apache/commons/text/StrLookup;Lorg/apache/commons/text/StrMatcher;Lorg/apache/commons/text/StrMatcher;C)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;)V"
        }
    .end annotation

    .line 271
    invoke-static {p1}, Lorg/apache/commons/text/StrLookup;->mapLookup(Ljava/util/Map;)Lorg/apache/commons/text/StrLookup;

    move-result-object p1

    sget-object v0, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_PREFIX:Lorg/apache/commons/text/StrMatcher;

    sget-object v1, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_SUFFIX:Lorg/apache/commons/text/StrMatcher;

    const/16 v2, 0x24

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Lorg/apache/commons/text/StrLookup;Lorg/apache/commons/text/StrMatcher;Lorg/apache/commons/text/StrMatcher;C)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 284
    invoke-static {p1}, Lorg/apache/commons/text/StrLookup;->mapLookup(Ljava/util/Map;)Lorg/apache/commons/text/StrLookup;

    move-result-object p1

    const/16 v0, 0x24

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Lorg/apache/commons/text/StrLookup;Ljava/lang/String;Ljava/lang/String;C)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;C)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "C)V"
        }
    .end annotation

    .line 299
    invoke-static {p1}, Lorg/apache/commons/text/StrLookup;->mapLookup(Ljava/util/Map;)Lorg/apache/commons/text/StrLookup;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Lorg/apache/commons/text/StrLookup;Ljava/lang/String;Ljava/lang/String;C)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;CLjava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "C",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 315
    invoke-static {p1}, Lorg/apache/commons/text/StrLookup;->mapLookup(Ljava/util/Map;)Lorg/apache/commons/text/StrLookup;

    move-result-object v1

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Lorg/apache/commons/text/StrLookup;Ljava/lang/String;Ljava/lang/String;CLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/text/StrLookup;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/StrLookup<",
            "*>;)V"
        }
    .end annotation

    .line 324
    sget-object v0, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_PREFIX:Lorg/apache/commons/text/StrMatcher;

    sget-object v1, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_SUFFIX:Lorg/apache/commons/text/StrMatcher;

    const/16 v2, 0x24

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Lorg/apache/commons/text/StrLookup;Lorg/apache/commons/text/StrMatcher;Lorg/apache/commons/text/StrMatcher;C)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/text/StrLookup;Ljava/lang/String;Ljava/lang/String;C)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/StrLookup<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "C)V"
        }
    .end annotation

    .line 337
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 338
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setVariableResolver(Lorg/apache/commons/text/StrLookup;)V

    .line 339
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/StrSubstitutor;->setVariablePrefix(Ljava/lang/String;)Lorg/apache/commons/text/StrSubstitutor;

    .line 340
    invoke-virtual {p0, p3}, Lorg/apache/commons/text/StrSubstitutor;->setVariableSuffix(Ljava/lang/String;)Lorg/apache/commons/text/StrSubstitutor;

    .line 341
    invoke-virtual {p0, p4}, Lorg/apache/commons/text/StrSubstitutor;->setEscapeChar(C)V

    .line 342
    sget-object p1, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_VALUE_DELIMITER:Lorg/apache/commons/text/StrMatcher;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setValueDelimiterMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/text/StrLookup;Ljava/lang/String;Ljava/lang/String;CLjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/StrLookup<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "C",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 356
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 357
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setVariableResolver(Lorg/apache/commons/text/StrLookup;)V

    .line 358
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/StrSubstitutor;->setVariablePrefix(Ljava/lang/String;)Lorg/apache/commons/text/StrSubstitutor;

    .line 359
    invoke-virtual {p0, p3}, Lorg/apache/commons/text/StrSubstitutor;->setVariableSuffix(Ljava/lang/String;)Lorg/apache/commons/text/StrSubstitutor;

    .line 360
    invoke-virtual {p0, p4}, Lorg/apache/commons/text/StrSubstitutor;->setEscapeChar(C)V

    .line 361
    invoke-virtual {p0, p5}, Lorg/apache/commons/text/StrSubstitutor;->setValueDelimiter(Ljava/lang/String;)Lorg/apache/commons/text/StrSubstitutor;

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/text/StrLookup;Lorg/apache/commons/text/StrMatcher;Lorg/apache/commons/text/StrMatcher;C)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/StrLookup<",
            "*>;",
            "Lorg/apache/commons/text/StrMatcher;",
            "Lorg/apache/commons/text/StrMatcher;",
            "C)V"
        }
    .end annotation

    .line 376
    sget-object v5, Lorg/apache/commons/text/StrSubstitutor;->DEFAULT_VALUE_DELIMITER:Lorg/apache/commons/text/StrMatcher;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Lorg/apache/commons/text/StrLookup;Lorg/apache/commons/text/StrMatcher;Lorg/apache/commons/text/StrMatcher;CLorg/apache/commons/text/StrMatcher;)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/text/StrLookup;Lorg/apache/commons/text/StrMatcher;Lorg/apache/commons/text/StrMatcher;CLorg/apache/commons/text/StrMatcher;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/StrLookup<",
            "*>;",
            "Lorg/apache/commons/text/StrMatcher;",
            "Lorg/apache/commons/text/StrMatcher;",
            "C",
            "Lorg/apache/commons/text/StrMatcher;",
            ")V"
        }
    .end annotation

    .line 391
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 392
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setVariableResolver(Lorg/apache/commons/text/StrLookup;)V

    .line 393
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/StrSubstitutor;->setVariablePrefixMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    .line 394
    invoke-virtual {p0, p3}, Lorg/apache/commons/text/StrSubstitutor;->setVariableSuffixMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    .line 395
    invoke-virtual {p0, p4}, Lorg/apache/commons/text/StrSubstitutor;->setEscapeChar(C)V

    .line 396
    invoke-virtual {p0, p5}, Lorg/apache/commons/text/StrSubstitutor;->setValueDelimiterMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    return-void
.end method

.method private checkCyclicSubstitution(Ljava/lang/String;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 406
    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    .line 409
    :cond_7
    new-instance p1, Lorg/apache/commons/text/StrBuilder;

    const/16 v0, 0x100

    invoke-direct {p1, v0}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    const-string v0, "Infinite loop in property interpolation of "

    .line 410
    invoke-virtual {p1, v0}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/StrBuilder;

    const/4 v0, 0x0

    .line 411
    invoke-interface {p2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/StrBuilder;

    const-string v0, ": "

    .line 412
    invoke-virtual {p1, v0}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/StrBuilder;

    const-string v0, "->"

    .line 413
    invoke-virtual {p1, p2, v0}, Lorg/apache/commons/text/StrBuilder;->appendWithSeparators(Ljava/lang/Iterable;Ljava/lang/String;)Lorg/apache/commons/text/StrBuilder;

    .line 414
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static replace(Ljava/lang/Object;Ljava/util/Map;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 159
    new-instance v0, Lorg/apache/commons/text/StrSubstitutor;

    invoke-direct {v0, p1}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0, p0}, Lorg/apache/commons/text/StrSubstitutor;->replace(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static replace(Ljava/lang/Object;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 179
    new-instance v0, Lorg/apache/commons/text/StrSubstitutor;

    invoke-direct {v0, p1, p2, p3}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lorg/apache/commons/text/StrSubstitutor;->replace(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static replace(Ljava/lang/Object;Ljava/util/Properties;)Ljava/lang/String;
    .registers 6

    if-nez p1, :cond_7

    .line 192
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 194
    :cond_7
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 195
    invoke-virtual {p1}, Ljava/util/Properties;->propertyNames()Ljava/util/Enumeration;

    move-result-object v1

    .line 196
    :goto_10
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 197
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 198
    invoke-virtual {p1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 199
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 201
    :cond_26
    invoke-static {p0, v0}, Lorg/apache/commons/text/StrSubstitutor;->replace(Ljava/lang/Object;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static replaceSystemProperties(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 212
    new-instance v0, Lorg/apache/commons/text/StrSubstitutor;

    invoke-static {}, Lorg/apache/commons/text/StrLookup;->systemPropertiesLookup()Lorg/apache/commons/text/StrLookup;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrSubstitutor;-><init>(Lorg/apache/commons/text/StrLookup;)V

    invoke-virtual {v0, p0}, Lorg/apache/commons/text/StrSubstitutor;->replace(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private substitute(Lorg/apache/commons/text/StrBuilder;IILjava/util/List;)I
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/StrBuilder;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 1135
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/text/StrSubstitutor;->getVariablePrefixMatcher()Lorg/apache/commons/text/StrMatcher;

    move-result-object v4

    .line 1136
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/text/StrSubstitutor;->getVariableSuffixMatcher()Lorg/apache/commons/text/StrMatcher;

    move-result-object v5

    .line 1137
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/text/StrSubstitutor;->getEscapeChar()C

    move-result v6

    .line 1138
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/text/StrSubstitutor;->getValueDelimiterMatcher()Lorg/apache/commons/text/StrMatcher;

    move-result-object v7

    .line 1139
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/text/StrSubstitutor;->isEnableSubstitutionInVariables()Z

    move-result v8

    .line 1140
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/text/StrSubstitutor;->isDisableSubstitutionInValues()Z

    move-result v9

    if-nez p4, :cond_24

    const/4 v12, 0x1

    goto :goto_25

    :cond_24
    const/4 v12, 0x0

    .line 1145
    :goto_25
    iget-object v13, v1, Lorg/apache/commons/text/StrBuilder;->buffer:[C

    add-int v14, v2, v3

    move v11, v2

    move v15, v14

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v14, v13

    move-object/from16 v13, p4

    :goto_32
    if-ge v11, v15, :cond_160

    .line 1149
    invoke-virtual {v4, v14, v11, v2, v15}, Lorg/apache/commons/text/StrMatcher;->isMatch([CIII)I

    move-result v19

    if-nez v19, :cond_48

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v23, v5

    move/from16 v24, v6

    move/from16 v20, v12

    move v5, v15

    const/4 v15, 0x0

    const/16 v16, 0x1

    goto/16 :goto_157

    :cond_48
    if-le v11, v2, :cond_71

    add-int/lit8 v10, v11, -0x1

    move/from16 v20, v12

    .line 1155
    aget-char v12, v14, v10

    if-ne v12, v6, :cond_73

    .line 1157
    iget-boolean v12, v0, Lorg/apache/commons/text/StrSubstitutor;->preserveEscapes:Z

    if-eqz v12, :cond_5b

    add-int/lit8 v11, v11, 0x1

    move/from16 v12, v20

    goto :goto_32

    .line 1161
    :cond_5b
    invoke-virtual {v1, v10}, Lorg/apache/commons/text/StrBuilder;->deleteCharAt(I)Lorg/apache/commons/text/StrBuilder;

    .line 1162
    iget-object v10, v1, Lorg/apache/commons/text/StrBuilder;->buffer:[C

    add-int/lit8 v17, v17, -0x1

    add-int/lit8 v15, v15, -0x1

    move-object/from16 v23, v5

    move/from16 v24, v6

    move-object v14, v10

    move v5, v15

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v18, 0x1

    goto/16 :goto_157

    :cond_71
    move/from16 v20, v12

    :cond_73
    add-int v10, v11, v19

    move v12, v10

    const/16 v21, 0x0

    :goto_78
    if-ge v12, v15, :cond_14b

    if-eqz v8, :cond_8b

    .line 1174
    invoke-virtual {v4, v14, v12, v2, v15}, Lorg/apache/commons/text/StrMatcher;->isMatch([CIII)I

    move-result v22

    if-eqz v22, :cond_8b

    .line 1177
    invoke-virtual {v4, v14, v12, v2, v15}, Lorg/apache/commons/text/StrMatcher;->isMatch([CIII)I

    move-result v22

    add-int/lit8 v21, v21, 0x1

    add-int v12, v12, v22

    goto :goto_78

    .line 1184
    :cond_8b
    invoke-virtual {v5, v14, v12, v2, v15}, Lorg/apache/commons/text/StrMatcher;->isMatch([CIII)I

    move-result v22

    if-nez v22, :cond_94

    add-int/lit8 v12, v12, 0x1

    goto :goto_78

    :cond_94
    if-nez v21, :cond_13a

    move-object/from16 v23, v5

    .line 1191
    new-instance v5, Ljava/lang/String;

    sub-int v21, v12, v11

    move/from16 v24, v6

    sub-int v6, v21, v19

    invoke-direct {v5, v14, v10, v6}, Ljava/lang/String;-><init>([CII)V

    if-eqz v8, :cond_b6

    .line 1195
    new-instance v6, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v6, v5}, Lorg/apache/commons/text/StrBuilder;-><init>(Ljava/lang/String;)V

    .line 1196
    invoke-virtual {v6}, Lorg/apache/commons/text/StrBuilder;->length()I

    move-result v5

    const/4 v10, 0x0

    invoke-virtual {v0, v6, v10, v5}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    .line 1197
    invoke-virtual {v6}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_b6
    add-int v12, v12, v22

    if-eqz v7, :cond_ea

    .line 1206
    invoke-virtual {v5}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    move/from16 p4, v15

    const/4 v10, 0x0

    .line 1208
    :goto_c1
    array-length v15, v6

    if-ge v10, v15, :cond_ec

    if-nez v8, :cond_ce

    .line 1211
    array-length v15, v6

    .line 1212
    invoke-virtual {v4, v6, v10, v10, v15}, Lorg/apache/commons/text/StrMatcher;->isMatch([CIII)I

    move-result v15

    if-eqz v15, :cond_ce

    goto :goto_ec

    .line 1218
    :cond_ce
    invoke-virtual {v7, v6, v10}, Lorg/apache/commons/text/StrMatcher;->isMatch([CI)I

    move-result v15

    if-eqz v15, :cond_e6

    .line 1219
    invoke-virtual {v7, v6, v10}, Lorg/apache/commons/text/StrMatcher;->isMatch([CI)I

    move-result v6

    const/4 v15, 0x0

    .line 1220
    invoke-virtual {v5, v15, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v19

    add-int/2addr v10, v6

    .line 1221
    invoke-virtual {v5, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    move-object/from16 v5, v19

    goto :goto_ee

    :cond_e6
    const/4 v15, 0x0

    add-int/lit8 v10, v10, 0x1

    goto :goto_c1

    :cond_ea
    move/from16 p4, v15

    :cond_ec
    :goto_ec
    const/4 v15, 0x0

    const/4 v6, 0x0

    :goto_ee
    if-nez v13, :cond_fd

    .line 1229
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 1230
    new-instance v10, Ljava/lang/String;

    invoke-direct {v10, v14, v2, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-interface {v13, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1235
    :cond_fd
    invoke-direct {v0, v5, v13}, Lorg/apache/commons/text/StrSubstitutor;->checkCyclicSubstitution(Ljava/lang/String;Ljava/util/List;)V

    .line 1236
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1239
    invoke-virtual {v0, v5, v1, v11, v12}, Lorg/apache/commons/text/StrSubstitutor;->resolveVariable(Ljava/lang/String;Lorg/apache/commons/text/StrBuilder;II)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_10a

    goto :goto_10b

    :cond_10a
    move-object v6, v5

    :goto_10b
    if-eqz v6, :cond_12b

    .line 1245
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    .line 1246
    invoke-virtual {v1, v11, v12, v6}, Lorg/apache/commons/text/StrBuilder;->replace(IILjava/lang/String;)Lorg/apache/commons/text/StrBuilder;

    if-nez v9, :cond_11b

    .line 1250
    invoke-direct {v0, v1, v11, v5, v13}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;IILjava/util/List;)I

    move-result v10

    goto :goto_11c

    :cond_11b
    move v10, v15

    :goto_11c
    add-int/2addr v10, v5

    sub-int v5, v12, v11

    sub-int/2addr v10, v5

    add-int/2addr v12, v10

    add-int v5, p4, v10

    add-int v17, v17, v10

    .line 1258
    iget-object v14, v1, Lorg/apache/commons/text/StrBuilder;->buffer:[C

    move v11, v12

    const/16 v18, 0x1

    goto :goto_12e

    :cond_12b
    move/from16 v5, p4

    move v11, v12

    .line 1264
    :goto_12e
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v6

    const/16 v16, 0x1

    add-int/lit8 v6, v6, -0x1

    invoke-interface {v13, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_157

    :cond_13a
    move-object/from16 v23, v5

    move/from16 v24, v6

    move/from16 p4, v15

    const/4 v15, 0x0

    const/16 v16, 0x1

    add-int/lit8 v21, v21, -0x1

    add-int v12, v12, v22

    move/from16 v15, p4

    goto/16 :goto_78

    :cond_14b
    move-object/from16 v23, v5

    move/from16 v24, v6

    move/from16 p4, v15

    const/4 v15, 0x0

    const/16 v16, 0x1

    move/from16 v5, p4

    move v11, v12

    :goto_157
    move v15, v5

    move/from16 v12, v20

    move-object/from16 v5, v23

    move/from16 v6, v24

    goto/16 :goto_32

    :cond_160
    move/from16 v20, v12

    if-eqz v20, :cond_165

    return v18

    :cond_165
    return v17
.end method


# virtual methods
.method public getEscapeChar()C
    .registers 2

    .line 423
    iget-char v0, p0, Lorg/apache/commons/text/StrSubstitutor;->escapeChar:C

    return v0
.end method

.method public getValueDelimiterMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 2

    .line 440
    iget-object v0, p0, Lorg/apache/commons/text/StrSubstitutor;->valueDelimiterMatcher:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public getVariablePrefixMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 2

    .line 454
    iget-object v0, p0, Lorg/apache/commons/text/StrSubstitutor;->prefixMatcher:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public getVariableResolver()Lorg/apache/commons/text/StrLookup;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/text/StrLookup<",
            "*>;"
        }
    .end annotation

    .line 463
    iget-object v0, p0, Lorg/apache/commons/text/StrSubstitutor;->variableResolver:Lorg/apache/commons/text/StrLookup;

    return-object v0
.end method

.method public getVariableSuffixMatcher()Lorg/apache/commons/text/StrMatcher;
    .registers 2

    .line 477
    iget-object v0, p0, Lorg/apache/commons/text/StrSubstitutor;->suffixMatcher:Lorg/apache/commons/text/StrMatcher;

    return-object v0
.end method

.method public isDisableSubstitutionInValues()Z
    .registers 2

    .line 502
    iget-boolean v0, p0, Lorg/apache/commons/text/StrSubstitutor;->disableSubstitutionInValues:Z

    return v0
.end method

.method public isEnableSubstitutionInVariables()Z
    .registers 2

    .line 511
    iget-boolean v0, p0, Lorg/apache/commons/text/StrSubstitutor;->enableSubstitutionInVariables:Z

    return v0
.end method

.method public isPreserveEscapes()Z
    .registers 2

    .line 521
    iget-boolean v0, p0, Lorg/apache/commons/text/StrSubstitutor;->preserveEscapes:Z

    return v0
.end method

.method public replace(Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const/4 v0, 0x0

    .line 576
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/StrSubstitutor;->replace(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace(Ljava/lang/CharSequence;II)Ljava/lang/String;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 597
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v0, p3}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/CharSequence;II)Lorg/apache/commons/text/StrBuilder;

    move-result-object p1

    const/4 p2, 0x0

    .line 598
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    .line 599
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace(Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 614
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v0}, Lorg/apache/commons/text/StrBuilder;-><init>()V

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/text/StrBuilder;

    move-result-object p1

    const/4 v0, 0x0

    .line 615
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    .line 616
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 670
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v0, p1}, Lorg/apache/commons/text/StrBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 671
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    move-result v1

    if-nez v1, :cond_15

    return-object p1

    .line 674
    :cond_15
    invoke-virtual {v0}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace(Ljava/lang/String;II)Ljava/lang/String;
    .registers 6

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 694
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v0, p3}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/String;II)Lorg/apache/commons/text/StrBuilder;

    move-result-object v0

    const/4 v1, 0x0

    .line 695
    invoke-virtual {p0, v0, v1, p3}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    move-result v1

    if-nez v1, :cond_1a

    add-int/2addr p3, p2

    .line 696
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 698
    :cond_1a
    invoke-virtual {v0}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace(Ljava/lang/StringBuffer;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 713
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/StringBuffer;)Lorg/apache/commons/text/StrBuilder;

    move-result-object p1

    const/4 v0, 0x0

    .line 714
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    .line 715
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace(Ljava/lang/StringBuffer;II)Ljava/lang/String;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 736
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v0, p3}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/StringBuffer;II)Lorg/apache/commons/text/StrBuilder;

    move-result-object p1

    const/4 p2, 0x0

    .line 737
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    .line 738
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace(Lorg/apache/commons/text/StrBuilder;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 631
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->length()I

    move-result v1

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/StrBuilder;->append(Lorg/apache/commons/text/StrBuilder;)Lorg/apache/commons/text/StrBuilder;

    move-result-object p1

    const/4 v0, 0x0

    .line 632
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    .line 633
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace(Lorg/apache/commons/text/StrBuilder;II)Ljava/lang/String;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 654
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v0, p3}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/commons/text/StrBuilder;->append(Lorg/apache/commons/text/StrBuilder;II)Lorg/apache/commons/text/StrBuilder;

    move-result-object p1

    const/4 p2, 0x0

    .line 655
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    .line 656
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace([C)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 536
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    array-length v1, p1

    invoke-direct {v0, v1}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/StrBuilder;->append([C)Lorg/apache/commons/text/StrBuilder;

    move-result-object v0

    const/4 v1, 0x0

    .line 537
    array-length p1, p1

    invoke-virtual {p0, v0, v1, p1}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    .line 538
    invoke-virtual {v0}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replace([CII)Ljava/lang/String;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 559
    :cond_4
    new-instance v0, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v0, p3}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/commons/text/StrBuilder;->append([CII)Lorg/apache/commons/text/StrBuilder;

    move-result-object p1

    const/4 p2, 0x0

    .line 560
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    .line 561
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public replaceIn(Ljava/lang/StringBuffer;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 787
    :cond_4
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/StrSubstitutor;->replaceIn(Ljava/lang/StringBuffer;II)Z

    move-result p1

    return p1
.end method

.method public replaceIn(Ljava/lang/StringBuffer;II)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 808
    :cond_4
    new-instance v1, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v1, p3}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v1, p1, p2, p3}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/StringBuffer;II)Lorg/apache/commons/text/StrBuilder;

    move-result-object v1

    .line 809
    invoke-virtual {p0, v1, v0, p3}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    move-result v2

    if-nez v2, :cond_14

    return v0

    :cond_14
    add-int/2addr p3, p2

    .line 812
    invoke-virtual {v1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, p3, v0}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    return p1
.end method

.method public replaceIn(Ljava/lang/StringBuilder;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 828
    :cond_4
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/StrSubstitutor;->replaceIn(Ljava/lang/StringBuilder;II)Z

    move-result p1

    return p1
.end method

.method public replaceIn(Ljava/lang/StringBuilder;II)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 849
    :cond_4
    new-instance v1, Lorg/apache/commons/text/StrBuilder;

    invoke-direct {v1, p3}, Lorg/apache/commons/text/StrBuilder;-><init>(I)V

    invoke-virtual {v1, p1, p2, p3}, Lorg/apache/commons/text/StrBuilder;->append(Ljava/lang/StringBuilder;II)Lorg/apache/commons/text/StrBuilder;

    move-result-object v1

    .line 850
    invoke-virtual {p0, v1, v0, p3}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    move-result v2

    if-nez v2, :cond_14

    return v0

    :cond_14
    add-int/2addr p3, p2

    .line 853
    invoke-virtual {v1}, Lorg/apache/commons/text/StrBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, p3, v0}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    return p1
.end method

.method public replaceIn(Lorg/apache/commons/text/StrBuilder;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 752
    :cond_4
    invoke-virtual {p1}, Lorg/apache/commons/text/StrBuilder;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    move-result p1

    return p1
.end method

.method public replaceIn(Lorg/apache/commons/text/StrBuilder;II)Z
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    .line 772
    :cond_4
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;II)Z

    move-result p1

    return p1
.end method

.method protected resolveVariable(Ljava/lang/String;Lorg/apache/commons/text/StrBuilder;II)Ljava/lang/String;
    .registers 5

    .line 880
    invoke-virtual {p0}, Lorg/apache/commons/text/StrSubstitutor;->getVariableResolver()Lorg/apache/commons/text/StrLookup;

    move-result-object p2

    if-nez p2, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 884
    :cond_8
    invoke-virtual {p2, p1}, Lorg/apache/commons/text/StrLookup;->lookup(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setDisableSubstitutionInValues(Z)V
    .registers 2

    .line 895
    iput-boolean p1, p0, Lorg/apache/commons/text/StrSubstitutor;->disableSubstitutionInValues:Z

    return-void
.end method

.method public setEnableSubstitutionInVariables(Z)V
    .registers 2

    .line 908
    iput-boolean p1, p0, Lorg/apache/commons/text/StrSubstitutor;->enableSubstitutionInVariables:Z

    return-void
.end method

.method public setEscapeChar(C)V
    .registers 2

    .line 919
    iput-char p1, p0, Lorg/apache/commons/text/StrSubstitutor;->escapeChar:C

    return-void
.end method

.method public setPreserveEscapes(Z)V
    .registers 2

    .line 934
    iput-boolean p1, p0, Lorg/apache/commons/text/StrSubstitutor;->preserveEscapes:Z

    return-void
.end method

.method public setValueDelimiter(C)Lorg/apache/commons/text/StrSubstitutor;
    .registers 2

    .line 949
    invoke-static {p1}, Lorg/apache/commons/text/StrMatcher;->charMatcher(C)Lorg/apache/commons/text/StrMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setValueDelimiterMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    move-result-object p1

    return-object p1
.end method

.method public setValueDelimiter(Ljava/lang/String;)Lorg/apache/commons/text/StrSubstitutor;
    .registers 3

    if-eqz p1, :cond_12

    .line 968
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_12

    .line 972
    :cond_9
    invoke-static {p1}, Lorg/apache/commons/text/StrMatcher;->stringMatcher(Ljava/lang/String;)Lorg/apache/commons/text/StrMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setValueDelimiterMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    move-result-object p1

    return-object p1

    :cond_12
    :goto_12
    const/4 p1, 0x0

    .line 969
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setValueDelimiterMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    return-object p0
.end method

.method public setValueDelimiterMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;
    .registers 2

    .line 991
    iput-object p1, p0, Lorg/apache/commons/text/StrSubstitutor;->valueDelimiterMatcher:Lorg/apache/commons/text/StrMatcher;

    return-object p0
.end method

.method public setVariablePrefix(C)Lorg/apache/commons/text/StrSubstitutor;
    .registers 2

    .line 1007
    invoke-static {p1}, Lorg/apache/commons/text/StrMatcher;->charMatcher(C)Lorg/apache/commons/text/StrMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setVariablePrefixMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    move-result-object p1

    return-object p1
.end method

.method public setVariablePrefix(Ljava/lang/String;)Lorg/apache/commons/text/StrSubstitutor;
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    goto :goto_6

    :cond_5
    move v1, v0

    :goto_6
    const-string v2, "Variable prefix must not be null!"

    new-array v0, v0, [Ljava/lang/Object;

    .line 1022
    invoke-static {v1, v2, v0}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 1023
    invoke-static {p1}, Lorg/apache/commons/text/StrMatcher;->stringMatcher(Ljava/lang/String;)Lorg/apache/commons/text/StrMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setVariablePrefixMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    move-result-object p1

    return-object p1
.end method

.method public setVariablePrefixMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    goto :goto_6

    :cond_5
    move v1, v0

    :goto_6
    const-string v2, "Variable prefix matcher must not be null!"

    new-array v0, v0, [Ljava/lang/Object;

    .line 1039
    invoke-static {v1, v2, v0}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 1040
    iput-object p1, p0, Lorg/apache/commons/text/StrSubstitutor;->prefixMatcher:Lorg/apache/commons/text/StrMatcher;

    return-object p0
.end method

.method public setVariableResolver(Lorg/apache/commons/text/StrLookup;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/StrLookup<",
            "*>;)V"
        }
    .end annotation

    .line 1050
    iput-object p1, p0, Lorg/apache/commons/text/StrSubstitutor;->variableResolver:Lorg/apache/commons/text/StrLookup;

    return-void
.end method

.method public setVariableSuffix(C)Lorg/apache/commons/text/StrSubstitutor;
    .registers 2

    .line 1065
    invoke-static {p1}, Lorg/apache/commons/text/StrMatcher;->charMatcher(C)Lorg/apache/commons/text/StrMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setVariableSuffixMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    move-result-object p1

    return-object p1
.end method

.method public setVariableSuffix(Ljava/lang/String;)Lorg/apache/commons/text/StrSubstitutor;
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    goto :goto_6

    :cond_5
    move v1, v0

    :goto_6
    const-string v2, "Variable suffix must not be null!"

    new-array v0, v0, [Ljava/lang/Object;

    .line 1080
    invoke-static {v1, v2, v0}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 1081
    invoke-static {p1}, Lorg/apache/commons/text/StrMatcher;->stringMatcher(Ljava/lang/String;)Lorg/apache/commons/text/StrMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StrSubstitutor;->setVariableSuffixMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;

    move-result-object p1

    return-object p1
.end method

.method public setVariableSuffixMatcher(Lorg/apache/commons/text/StrMatcher;)Lorg/apache/commons/text/StrSubstitutor;
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    goto :goto_6

    :cond_5
    move v1, v0

    :goto_6
    const-string v2, "Variable suffix matcher must not be null!"

    new-array v0, v0, [Ljava/lang/Object;

    .line 1097
    invoke-static {v1, v2, v0}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 1098
    iput-object p1, p0, Lorg/apache/commons/text/StrSubstitutor;->suffixMatcher:Lorg/apache/commons/text/StrMatcher;

    return-object p0
.end method

.method protected substitute(Lorg/apache/commons/text/StrBuilder;II)Z
    .registers 5

    const/4 v0, 0x0

    .line 1119
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/apache/commons/text/StrSubstitutor;->substitute(Lorg/apache/commons/text/StrBuilder;IILjava/util/List;)I

    move-result p1

    if-lez p1, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    return p1
.end method
