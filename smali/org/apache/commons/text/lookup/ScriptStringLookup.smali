###### Class org.apache.commons.text.lookup.ScriptStringLookup (org.apache.commons.text.lookup.ScriptStringLookup)
.class final Lorg/apache/commons/text/lookup/ScriptStringLookup;
.super Lorg/apache/commons/text/lookup/AbstractStringLookup;
.source "ScriptStringLookup.java"


# static fields
.field static final INSTANCE:Lorg/apache/commons/text/lookup/ScriptStringLookup;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 50
    new-instance v0, Lorg/apache/commons/text/lookup/ScriptStringLookup;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/ScriptStringLookup;-><init>()V

    sput-object v0, Lorg/apache/commons/text/lookup/ScriptStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/ScriptStringLookup;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Lorg/apache/commons/text/lookup/AbstractStringLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public lookup(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    const-string v0, "No script engine named "

    const/4 v1, 0x0

    if-nez p1, :cond_6

    return-object v1

    .line 73
    :cond_6
    sget-object v2, Lorg/apache/commons/text/lookup/ScriptStringLookup;->SPLIT_STR:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 74
    array-length v4, v2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v4, v3, :cond_4b

    .line 79
    aget-object p1, v2, v6

    .line 80
    aget-object v2, v2, v5

    .line 82
    :try_start_16
    new-instance v4, Ljavax/script/ScriptEngineManager;

    invoke-direct {v4}, Ljavax/script/ScriptEngineManager;-><init>()V

    invoke-virtual {v4, p1}, Ljavax/script/ScriptEngineManager;->getEngineByName(Ljava/lang/String;)Ljavax/script/ScriptEngine;

    move-result-object v4

    if-eqz v4, :cond_2a

    .line 86
    invoke-interface {v4, v2}, Ljavax/script/ScriptEngine;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 84
    :cond_2a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_3d} :catch_3d

    :catch_3d
    move-exception v0

    new-array v1, v3, [Ljava/lang/Object;

    aput-object p1, v1, v6

    aput-object v2, v1, v5

    const-string p1, "Error in script engine [%s] evaluating script [%s]."

    .line 88
    invoke-static {v0, p1, v1}, Lorg/apache/commons/text/lookup/IllegalArgumentExceptions;->format(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_4b
    new-array v0, v5, [Ljava/lang/Object;

    aput-object p1, v0, v6

    const-string p1, "Bad script key format [%s]; expected format is EngineName:Script."

    .line 76
    invoke-static {p1, v0}, Lorg/apache/commons/text/lookup/IllegalArgumentExceptions;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method
