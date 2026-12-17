###### Class org.eclipse.jgit.lib.Config (org.eclipse.jgit.lib.Config)
.class public Lorg/eclipse/jgit/lib/Config;
.super Ljava/lang/Object;
.source "Config.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/Config$ConfigEnum;,
        Lorg/eclipse/jgit/lib/Config$SectionParser;,
        Lorg/eclipse/jgit/lib/Config$StringReader;
    }
.end annotation


# static fields
.field private static final DEFAULT_GETTER:Lorg/eclipse/jgit/lib/TypedConfigGetter;

.field private static final EMPTY_STRING_ARRAY:[Ljava/lang/String;

.field static final GiB:J = 0x40000000L

.field static final KiB:J = 0x400L

.field private static final MAX_DEPTH:I = 0xa

.field private static final MISSING_ENTRY:Ljava/lang/String;

.field static final MiB:J = 0x100000L

.field private static typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;


# instance fields
.field private final baseConfig:Lorg/eclipse/jgit/lib/Config;

.field private final listeners:Lorg/eclipse/jgit/events/ListenerList;

.field private final state:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/eclipse/jgit/lib/ConfigSnapshot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 51
    sput-object v0, Lorg/eclipse/jgit/lib/Config;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 58
    new-instance v0, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/lib/Config;->DEFAULT_GETTER:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    .line 60
    sput-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    .line 82
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/lib/Config;->MISSING_ENTRY:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/Config;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 3

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Lorg/eclipse/jgit/events/ListenerList;

    invoke-direct {v0}, Lorg/eclipse/jgit/events/ListenerList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/Config;->listeners:Lorg/eclipse/jgit/events/ListenerList;

    .line 99
    iput-object p1, p0, Lorg/eclipse/jgit/lib/Config;->baseConfig:Lorg/eclipse/jgit/lib/Config;

    .line 100
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->newState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method private addIncludedConfig(Ljava/util/List;Lorg/eclipse/jgit/lib/ConfigLine;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 1194
    iget-object v0, p2, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    const-string v1, "path"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_58

    .line 1195
    iget-object v0, p2, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    if-eqz v0, :cond_58

    iget-object v0, p2, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    sget-object v3, Lorg/eclipse/jgit/lib/Config;->MISSING_ENTRY:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_58

    .line 1199
    iget-object v0, p2, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/Config;->readIncludedConfig(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_23

    return-void

    .line 1205
    :cond_23
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/Config;->isUtf8([B)Z

    move-result v3

    if-eqz v3, :cond_32

    .line 1206
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v4, 0x3

    array-length v5, v0

    invoke-static {v3, v0, v4, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    goto :goto_36

    .line 1208
    :cond_32
    invoke-static {v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object v0

    :goto_36
    add-int/2addr p3, v2

    .line 1211
    :try_start_37
    iget-object v3, p2, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    invoke-direct {p0, v0, p3, v3}, Lorg/eclipse/jgit/lib/Config;->fromTextRecurse(Ljava/lang/String;ILjava/lang/String;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_40
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_37 .. :try_end_40} :catch_41

    return-void

    :catch_41
    move-exception p1

    .line 1213
    new-instance p3, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    .line 1214
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cannotReadFile:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object p2, p2, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    aput-object p2, v2, v1

    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 1213
    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    .line 1196
    :cond_58
    new-instance p1, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    .line 1197
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->invalidLineInConfigFileWithParam:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p2, v0, v1

    .line 1196
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static allValuesOf(Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)[TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 376
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "values"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_16} :catch_17

    return-object v1

    :catch_17
    move-exception v1

    .line 378
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    .line 380
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->enumValuesNotAvailable:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v0

    .line 379
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 381
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static copy(Lorg/eclipse/jgit/lib/ConfigSnapshot;Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ConfigSnapshot;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;"
        }
    .end annotation

    .line 1009
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->entryList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x1

    .line 1010
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 1011
    iget-object p0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->entryList:Ljava/util/List;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object p1
.end method

.method static escapeSubsection(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 214
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "\"\""

    return-object p0

    .line 218
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x0

    .line 219
    :goto_1b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_2a

    .line 244
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 220
    :cond_2a
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eqz v3, :cond_54

    const/16 v4, 0xa

    if-eq v3, v4, :cond_48

    const/16 v4, 0x5c

    if-eq v3, v1, :cond_3e

    if-eq v3, v4, :cond_3e

    .line 239
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_45

    .line 235
    :cond_3e
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 230
    :cond_48
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 231
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->configSubsectionContainsNewline:Ljava/lang/String;

    .line 230
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 226
    :cond_54
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 227
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->configSubsectionContainsNullByte:Ljava/lang/String;

    .line 226
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static escapeValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 147
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, ""

    return-object p0

    :cond_9
    const/4 v0, 0x0

    .line 151
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x20

    const/4 v3, 0x1

    if-eq v1, v2, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, v2, :cond_20

    move v1, v0

    goto :goto_21

    :cond_20
    move v1, v3

    .line 152
    :goto_21
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 153
    :goto_2a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x22

    if-lt v0, v4, :cond_53

    if-eqz v1, :cond_4e

    .line 210
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_52

    :cond_4e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_52
    return-object p0

    .line 154
    :cond_53
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eqz v4, :cond_93

    const/16 v6, 0x3b

    if-eq v4, v6, :cond_8c

    const/16 v6, 0x5c

    if-eq v4, v6, :cond_86

    if-eq v4, v5, :cond_80

    const/16 v5, 0x23

    if-eq v4, v5, :cond_8c

    packed-switch v4, :pswitch_data_a0

    .line 205
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_90

    :pswitch_6e
    const-string v4, "\\n"

    .line 176
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_90

    :pswitch_74
    const-string v4, "\\t"

    .line 180
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_90

    :pswitch_7a
    const-string v4, "\\b"

    .line 187
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_90

    :cond_80
    const-string v4, "\\\""

    .line 195
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_90

    :cond_86
    const-string v4, "\\\\"

    .line 191
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_90

    .line 201
    :cond_8c
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v1, v3

    :goto_90
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 172
    :cond_93
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 173
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->configValueContainsNullByte:Ljava/lang/String;

    .line 172
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_a0
    .packed-switch 0x8
        :pswitch_7a
        :pswitch_74
        :pswitch_6e
    .end packed-switch
.end method

.method private static findSectionEnd(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Z)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1018
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_9

    const/4 p0, -0x1

    return p0

    .line 1019
    :cond_9
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 1020
    iget-object v2, v1, Lorg/eclipse/jgit/lib/ConfigLine;->includedFrom:Ljava/lang/String;

    if-eqz v2, :cond_16

    if-eqz p3, :cond_16

    goto :goto_36

    :cond_16
    const/4 v2, 0x0

    .line 1024
    invoke-virtual {v1, p1, p2, v2}, Lorg/eclipse/jgit/lib/ConfigLine;->match(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_36

    :goto_1d
    add-int/lit8 v0, v0, 0x1

    .line 1026
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p3

    if-lt v0, p3, :cond_26

    goto :goto_35

    .line 1027
    :cond_26
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 1028
    iget-object v1, p3, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    invoke-virtual {p3, p1, p2, v1}, Lorg/eclipse/jgit/lib/ConfigLine;->match(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_35

    goto :goto_1d

    :cond_35
    :goto_35
    return v0

    :cond_36
    :goto_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private fromTextRecurse(Ljava/lang/String;ILjava/lang/String;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    const/16 v0, 0xa

    if-gt p2, v0, :cond_110

    .line 1107
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1108
    new-instance v2, Lorg/eclipse/jgit/lib/Config$StringReader;

    invoke-direct {v2, p1}, Lorg/eclipse/jgit/lib/Config$StringReader;-><init>(Ljava/lang/String;)V

    .line 1110
    new-instance p1, Lorg/eclipse/jgit/lib/ConfigLine;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ConfigLine;-><init>()V

    .line 1111
    iput-object p3, p1, Lorg/eclipse/jgit/lib/ConfigLine;->includedFrom:Ljava/lang/String;

    const/4 v3, 0x0

    .line 1113
    :cond_16
    :goto_16
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v4

    const/4 v5, -0x1

    if-ne v5, v4, :cond_25

    .line 1115
    iget-object p2, p1, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    if-eqz p2, :cond_24

    .line 1116
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_24
    return-object v1

    :cond_25
    int-to-char v4, v4

    if-ne v0, v4, :cond_38

    .line 1123
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1124
    iget-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    if-eqz v4, :cond_30

    move-object v3, p1

    .line 1126
    :cond_30
    new-instance p1, Lorg/eclipse/jgit/lib/ConfigLine;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ConfigLine;-><init>()V

    .line 1127
    iput-object p3, p1, Lorg/eclipse/jgit/lib/ConfigLine;->includedFrom:Ljava/lang/String;

    goto :goto_16

    .line 1128
    :cond_38
    iget-object v5, p1, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    if-eqz v5, :cond_52

    .line 1130
    iget-object v5, p1, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    goto :goto_16

    :cond_52
    const/16 v5, 0x3b

    if-eq v5, v4, :cond_108

    const/16 v5, 0x23

    if-ne v5, v4, :cond_5c

    goto/16 :goto_108

    .line 1136
    :cond_5c
    iget-object v5, p1, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    const-string v6, ""

    if-nez v5, :cond_84

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v5

    if-eqz v5, :cond_84

    .line 1138
    iget-object v5, p1, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    if-nez v5, :cond_6e

    .line 1139
    iput-object v6, p1, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    .line 1140
    :cond_6e
    iget-object v5, p1, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    goto :goto_16

    :cond_84
    const/16 v5, 0x5b

    if-ne v5, v4, :cond_b4

    .line 1144
    invoke-static {v2}, Lorg/eclipse/jgit/lib/Config;->readSectionName(Lorg/eclipse/jgit/lib/Config$StringReader;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    .line 1145
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v4

    const/16 v5, 0x22

    if-ne v5, v4, :cond_a0

    .line 1147
    invoke-static {v2}, Lorg/eclipse/jgit/lib/Config;->readSubsectionName(Lorg/eclipse/jgit/lib/Config$StringReader;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    .line 1148
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v4

    :cond_a0
    const/16 v5, 0x5d

    if-ne v5, v4, :cond_a8

    .line 1152
    iput-object v6, p1, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    goto/16 :goto_16

    .line 1151
    :cond_a8
    new-instance p1, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->badGroupHeader:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b4
    if-eqz v3, :cond_fc

    .line 1156
    iget-object v4, v3, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    .line 1157
    iget-object v4, v3, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    .line 1158
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Config$StringReader;->reset()V

    .line 1159
    invoke-static {v2}, Lorg/eclipse/jgit/lib/Config;->readKeyName(Lorg/eclipse/jgit/lib/Config$StringReader;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    .line 1160
    iget-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e7

    .line 1161
    iget-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    iget-object v5, p1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    .line 1162
    sget-object v4, Lorg/eclipse/jgit/lib/Config;->MISSING_ENTRY:Ljava/lang/String;

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    goto :goto_ed

    .line 1164
    :cond_e7
    invoke-static {v2}, Lorg/eclipse/jgit/lib/Config;->readValue(Lorg/eclipse/jgit/lib/Config$StringReader;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    .line 1166
    :goto_ed
    iget-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    const-string v5, "include"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_16

    .line 1167
    invoke-direct {p0, v1, p1, p2}, Lorg/eclipse/jgit/lib/Config;->addIncludedConfig(Ljava/util/List;Lorg/eclipse/jgit/lib/ConfigLine;I)V

    goto/16 :goto_16

    .line 1170
    :cond_fc
    new-instance p1, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->invalidLineInConfigFile:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1134
    :cond_108
    :goto_108
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    goto/16 :goto_16

    .line 1104
    :cond_110
    new-instance p1, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    .line 1105
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->tooManyIncludeRecursions:Ljava/lang/String;

    .line 1104
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getBaseState()Lorg/eclipse/jgit/lib/ConfigSnapshot;
    .registers 2

    .line 722
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->baseConfig:Lorg/eclipse/jgit/lib/Config;

    if-eqz v0, :cond_9

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/Config;->getState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return-object v0
.end method

.method private getRawStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    .line 706
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->get(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getState()Lorg/eclipse/jgit/lib/ConfigSnapshot;
    .registers 5

    .line 712
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;

    .line 713
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->getBaseState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v1

    .line 714
    iget-object v2, v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->baseState:Lorg/eclipse/jgit/lib/ConfigSnapshot;

    if-ne v2, v1, :cond_11

    return-object v0

    .line 716
    :cond_11
    new-instance v2, Lorg/eclipse/jgit/lib/ConfigSnapshot;

    iget-object v3, v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->entryList:Ljava/util/List;

    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/lib/ConfigSnapshot;-><init>(Ljava/util/List;Lorg/eclipse/jgit/lib/ConfigSnapshot;)V

    .line 717
    iget-object v1, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v1, v0, v2}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object v2
.end method

.method public static isMissing(Ljava/lang/String;)Z
    .registers 2

    .line 124
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->MISSING_ENTRY:Ljava/lang/String;

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private newState()Lorg/eclipse/jgit/lib/ConfigSnapshot;
    .registers 4

    .line 1219
    new-instance v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 1220
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->getBaseState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v2

    .line 1219
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/ConfigSnapshot;-><init>(Ljava/util/List;Lorg/eclipse/jgit/lib/ConfigSnapshot;)V

    return-object v0
.end method

.method private newState(Ljava/util/List;)Lorg/eclipse/jgit/lib/ConfigSnapshot;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;)",
            "Lorg/eclipse/jgit/lib/ConfigSnapshot;"
        }
    .end annotation

    .line 1224
    new-instance v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 1225
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->getBaseState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v1

    .line 1224
    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/lib/ConfigSnapshot;-><init>(Ljava/util/List;Lorg/eclipse/jgit/lib/ConfigSnapshot;)V

    return-object v0
.end method

.method private static readKeyName(Lorg/eclipse/jgit/lib/Config$StringReader;)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 1289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1291
    :goto_5
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v1

    if-ltz v1, :cond_83

    const/16 v2, 0x3d

    if-ne v2, v1, :cond_10

    goto :goto_72

    :cond_10
    const/16 v3, 0xa

    const/16 v4, 0x9

    const/16 v5, 0x20

    if-eq v5, v1, :cond_4a

    if-ne v4, v1, :cond_1b

    goto :goto_4a

    :cond_1b
    int-to-char v2, v1

    .line 1319
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-nez v4, :cond_46

    const/16 v4, 0x2d

    if-ne v1, v4, :cond_27

    goto :goto_46

    :cond_27
    if-ne v3, v1, :cond_30

    .line 1325
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->reset()V

    .line 1326
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_72

    .line 1329
    :cond_30
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->badEntryName:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1323
    :cond_46
    :goto_46
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 1300
    :cond_4a
    :goto_4a
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v1

    if-ltz v1, :cond_77

    if-ne v2, v1, :cond_53

    goto :goto_72

    :cond_53
    const/16 v6, 0x3b

    if-eq v6, v1, :cond_6f

    const/16 v6, 0x23

    if-eq v6, v1, :cond_6f

    if-ne v3, v1, :cond_5e

    goto :goto_6f

    :cond_5e
    if-eq v5, v1, :cond_4a

    if-ne v4, v1, :cond_63

    goto :goto_4a

    .line 1314
    :cond_63
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->badEntryDelimiter:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1308
    :cond_6f
    :goto_6f
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->reset()V

    .line 1331
    :goto_72
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1302
    :cond_77
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEndOfConfigFile:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1293
    :cond_83
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEndOfConfigFile:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readSectionName(Lorg/eclipse/jgit/lib/Config$StringReader;)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 1250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1252
    :goto_5
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v1

    if-ltz v1, :cond_7d

    const/16 v2, 0x5d

    if-ne v2, v1, :cond_13

    .line 1257
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->reset()V

    goto :goto_53

    :cond_13
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x9

    const/16 v5, 0x20

    if-eq v5, v1, :cond_46

    if-ne v4, v1, :cond_1e

    goto :goto_46

    :cond_1e
    int-to-char v4, v1

    .line 1279
    invoke-static {v4}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v5

    if-nez v5, :cond_42

    const/16 v5, 0x2e

    if-eq v5, v1, :cond_42

    const/16 v5, 0x2d

    if-ne v5, v1, :cond_2e

    goto :goto_42

    .line 1282
    :cond_2e
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->badSectionEntry:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1280
    :cond_42
    :goto_42
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 1263
    :cond_46
    :goto_46
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v1

    if-ltz v1, :cond_71

    const/16 v6, 0x22

    if-ne v6, v1, :cond_58

    .line 1268
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->reset()V

    .line 1284
    :goto_53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_58
    if-eq v5, v1, :cond_46

    if-ne v4, v1, :cond_5d

    goto :goto_46

    .line 1274
    :cond_5d
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->badSectionEntry:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1265
    :cond_71
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEndOfConfigFile:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1254
    :cond_7d
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEndOfConfigFile:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readSubsectionName(Lorg/eclipse/jgit/lib/Config$StringReader;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 1336
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1338
    :goto_5
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v1

    if-gez v1, :cond_c

    goto :goto_39

    :cond_c
    const/16 v2, 0xa

    if-eq v2, v1, :cond_43

    const/16 v2, 0x22

    const/16 v3, 0x5c

    if-ne v3, v1, :cond_37

    .line 1348
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v1

    const/4 v4, -0x1

    if-eq v1, v4, :cond_2b

    if-eq v1, v2, :cond_26

    if-eq v1, v3, :cond_26

    int-to-char v1, v1

    .line 1361
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_26
    int-to-char v1, v1

    .line 1355
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 1351
    :cond_2b
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->endOfFileInEscape:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_37
    if-ne v2, v1, :cond_3e

    .line 1371
    :goto_39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3e
    int-to-char v1, v1

    .line 1369
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 1344
    :cond_43
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    .line 1345
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->newlineInQuotesNotAllowed:Ljava/lang/String;

    .line 1344
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readValue(Lorg/eclipse/jgit/lib/Config$StringReader;)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 1376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v5, v1

    move v4, v2

    move v6, v3

    .line 1382
    :goto_b
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v7

    if-gez v7, :cond_12

    goto :goto_3a

    :cond_12
    const/16 v8, 0xa

    if-ne v8, v7, :cond_28

    if-nez v4, :cond_1c

    .line 1391
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->reset()V

    goto :goto_3a

    .line 1388
    :cond_1c
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    .line 1389
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->newlineInQuotesNotAllowed:Ljava/lang/String;

    .line 1388
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_28
    if-nez v4, :cond_45

    const/16 v9, 0x3b

    if-eq v9, v7, :cond_32

    const/16 v9, 0x23

    if-ne v9, v7, :cond_45

    :cond_32
    if-eqz v5, :cond_37

    .line 1397
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1399
    :cond_37
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->reset()V

    .line 1468
    :goto_3a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_44

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_44
    return-object v1

    :cond_45
    int-to-char v9, v7

    .line 1404
    invoke-static {v9}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v10

    if-eqz v10, :cond_5a

    if-eqz v6, :cond_4f

    goto :goto_b

    :cond_4f
    if-nez v5, :cond_56

    .line 1409
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 1411
    :cond_56
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b

    :cond_5a
    if-eqz v5, :cond_62

    .line 1416
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1417
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_62
    const/16 v6, 0x22

    const/16 v10, 0x5c

    if-ne v10, v7, :cond_da

    .line 1421
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v7

    const/4 v9, -0x1

    if-eq v7, v9, :cond_ce

    if-eq v7, v8, :cond_e2

    const/16 v9, 0xd

    if-eq v7, v9, :cond_9e

    if-eq v7, v6, :cond_9a

    if-eq v7, v10, :cond_96

    const/16 v6, 0x62

    if-eq v7, v6, :cond_90

    const/16 v6, 0x6e

    if-eq v7, v6, :cond_8c

    const/16 v6, 0x74

    if-eq v7, v6, :cond_86

    goto :goto_aa

    :cond_86
    const/16 v6, 0x9

    .line 1428
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_e2

    .line 1434
    :cond_8c
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_e2

    :cond_90
    const/16 v6, 0x8

    .line 1431
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_e2

    .line 1437
    :cond_96
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_e2

    .line 1440
    :cond_9a
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_e2

    .line 1443
    :cond_9e
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->read()I

    move-result v6

    if-ne v6, v8, :cond_a5

    goto :goto_e2

    :cond_a5
    if-ltz v6, :cond_aa

    .line 1447
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config$StringReader;->reset()V

    .line 1454
    :cond_aa
    :goto_aa
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    .line 1455
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->badEscape:Ljava/lang/String;

    new-array v1, v3, [Ljava/lang/Object;

    .line 1456
    invoke-static {v7}, Ljava/lang/Character;->isAlphabetic(I)Z

    move-result v3

    if-eqz v3, :cond_c0

    int-to-char v3, v7

    .line 1457
    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    goto :goto_c4

    .line 1458
    :cond_c0
    invoke-static {v7}, Lorg/eclipse/jgit/lib/Config;->toUnicodeLiteral(I)Ljava/lang/String;

    move-result-object v3

    :goto_c4
    aput-object v3, v1, v2

    .line 1455
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1454
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1424
    :cond_ce
    new-instance p0, Lorg/eclipse/jgit/errors/ConfigInvalidException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->endOfFileInEscape:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_da
    if-ne v6, v7, :cond_df

    xor-int/lit8 v4, v4, 0x1

    goto :goto_e2

    .line 1466
    :cond_df
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_e2
    :goto_e2
    move v6, v2

    goto/16 :goto_b
.end method

.method private replaceStringList(Lorg/eclipse/jgit/lib/ConfigSnapshot;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lorg/eclipse/jgit/lib/ConfigSnapshot;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ConfigSnapshot;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/lib/ConfigSnapshot;"
        }
    .end annotation

    .line 943
    invoke-static {p1, p5}, Lorg/eclipse/jgit/lib/Config;->copy(Lorg/eclipse/jgit/lib/ConfigSnapshot;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, -0x1

    move v2, v1

    move v1, v0

    .line 950
    :goto_8
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_3c

    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_15

    goto :goto_3c

    .line 951
    :cond_15
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 952
    iget-object v4, v3, Lorg/eclipse/jgit/lib/ConfigLine;->includedFrom:Ljava/lang/String;

    if-nez v4, :cond_39

    invoke-virtual {v3, p2, p3, p4}, Lorg/eclipse/jgit/lib/ConfigLine;->match(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_39

    add-int/lit8 v2, v1, 0x1

    .line 953
    invoke-interface {p5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/lib/ConfigLine;->forValue(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ConfigLine;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v0, 0x1

    move v5, v2

    move v2, v1

    move v1, v5

    :cond_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 961
    :cond_3c
    :goto_3c
    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result v3

    if-ne v1, v3, :cond_69

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_69

    .line 962
    :goto_48
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_4f

    goto :goto_69

    :cond_4f
    add-int/lit8 v3, v0, 0x1

    .line 963
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 964
    iget-object v4, v0, Lorg/eclipse/jgit/lib/ConfigLine;->includedFrom:Ljava/lang/String;

    if-nez v4, :cond_67

    .line 965
    invoke-virtual {v0, p2, p3, p4}, Lorg/eclipse/jgit/lib/ConfigLine;->match(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_67

    add-int/lit8 v0, v3, -0x1

    .line 966
    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_48

    :cond_67
    move v0, v3

    goto :goto_48

    .line 972
    :cond_69
    :goto_69
    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_b2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ne v0, v3, :cond_b2

    if-gez v2, :cond_7c

    const/4 v0, 0x1

    .line 978
    invoke-static {p1, p2, p3, v0}, Lorg/eclipse/jgit/lib/Config;->findSectionEnd(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v2

    :cond_7c
    if-gez v2, :cond_8e

    .line 985
    new-instance v0, Lorg/eclipse/jgit/lib/ConfigLine;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ConfigLine;-><init>()V

    .line 986
    iput-object p2, v0, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    .line 987
    iput-object p3, v0, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    .line 988
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 989
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    .line 991
    :cond_8e
    :goto_8e
    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result v0

    if-lt v1, v0, :cond_95

    goto :goto_b2

    .line 992
    :cond_95
    new-instance v0, Lorg/eclipse/jgit/lib/ConfigLine;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ConfigLine;-><init>()V

    .line 993
    iput-object p2, v0, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    .line 994
    iput-object p3, v0, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    .line 995
    iput-object p4, v0, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    .line 996
    invoke-interface {p5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    add-int/lit8 v1, v2, 0x1

    .line 997
    invoke-interface {p1, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    move v2, v1

    move v1, v3

    goto :goto_8e

    .line 1001
    :cond_b2
    :goto_b2
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/Config;->newState(Ljava/util/List;)Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object p1

    return-object p1
.end method

.method public static setTypedConfigGetter(Lorg/eclipse/jgit/lib/TypedConfigGetter;)V
    .registers 1

    if-nez p0, :cond_4

    .line 136
    sget-object p0, Lorg/eclipse/jgit/lib/Config;->DEFAULT_GETTER:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    :cond_4
    sput-object p0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    return-void
.end method

.method private static toUnicodeLiteral(I)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 1473
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v0, v1

    const-string p0, "\\u%04x"

    .line 1472
    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private unsetSection(Lorg/eclipse/jgit/lib/ConfigSnapshot;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ConfigSnapshot;
    .registers 8

    .line 892
    iget-object v0, p1, Lorg/eclipse/jgit/lib/ConfigSnapshot;->entryList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 893
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 896
    iget-object p1, p1, Lorg/eclipse/jgit/lib/ConfigSnapshot;->entryList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1d

    .line 908
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/lib/Config;->newState(Ljava/util/List;)Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object p1

    return-object p1

    .line 896
    :cond_1d
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 897
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->includedFrom:Ljava/lang/String;

    if-nez v3, :cond_2f

    invoke-virtual {v2, p2, p3}, Lorg/eclipse/jgit/lib/ConfigLine;->match(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2f

    const/4 v0, 0x1

    goto :goto_12

    :cond_2f
    if-eqz v0, :cond_3a

    .line 903
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    if-nez v3, :cond_3a

    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    if-nez v3, :cond_3a

    goto :goto_12

    .line 905
    :cond_3a
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12
.end method


# virtual methods
.method public addChangeListener(Lorg/eclipse/jgit/events/ConfigChangedListener;)Lorg/eclipse/jgit/events/ListenerHandle;
    .registers 3

    .line 666
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->listeners:Lorg/eclipse/jgit/events/ListenerList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/events/ListenerList;->addConfigChangedListener(Lorg/eclipse/jgit/events/ConfigChangedListener;)Lorg/eclipse/jgit/events/ListenerHandle;

    move-result-object p1

    return-object p1
.end method

.method protected clear()V
    .registers 3

    .line 1232
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->newState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method protected fireConfigChangedEvent()V
    .registers 3

    .line 689
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->listeners:Lorg/eclipse/jgit/events/ListenerList;

    new-instance v1, Lorg/eclipse/jgit/events/ConfigChangedEvent;

    invoke-direct {v1}, Lorg/eclipse/jgit/events/ConfigChangedEvent;-><init>()V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/events/ListenerList;->dispatch(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    return-void
.end method

.method public fromText(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 1098
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2}, Lorg/eclipse/jgit/lib/Config;->fromTextRecurse(Ljava/lang/String;ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/Config;->newState(Ljava/util/List;)Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 631
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->getState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v0

    .line 632
    iget-object v1, v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->cache:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_15

    .line 634
    invoke-interface {p1, p0}, Lorg/eclipse/jgit/lib/Config$SectionParser;->parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;

    move-result-object v1

    .line 635
    iget-object v0, v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->cache:Ljava/util/Map;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    return-object v1
.end method

.method public getBaseConfig()Lorg/eclipse/jgit/lib/Config;
    .registers 2

    .line 111
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->baseConfig:Lorg/eclipse/jgit/lib/Config;

    return-object v0
.end method

.method public getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 11

    .line 349
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-interface/range {v0 .. v5}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getBoolean(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 10

    .line 330
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move v5, p3

    invoke-interface/range {v0 .. v5}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getBoolean(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "*>;>(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "TT;)TT;"
        }
    .end annotation

    .line 368
    invoke-static {p4}, Lorg/eclipse/jgit/lib/Config;->allValuesOf(Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Ljava/lang/Enum;

    .line 369
    sget-object v1, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-interface/range {v1 .. v7}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getEnum(Lorg/eclipse/jgit/lib/Config;[Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "*>;>([TT;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "TT;)TT;"
        }
    .end annotation

    .line 403
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-interface/range {v0 .. v6}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getEnum(Lorg/eclipse/jgit/lib/Config;[Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 10

    .line 260
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move v5, p3

    invoke-interface/range {v0 .. v5}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getInt(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 11

    .line 278
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-interface/range {v0 .. v5}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getInt(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getLong(Ljava/lang/String;Ljava/lang/String;J)J
    .registers 12

    .line 294
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-wide v5, p3

    invoke-interface/range {v0 .. v6}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getLong(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method public getLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J
    .registers 13

    .line 312
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    invoke-interface/range {v0 .. v6}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getLong(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method public getNames(Ljava/lang/String;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 568
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/Config;->getNames(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public getNames(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 581
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->getState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->getNames(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public getNames(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 614
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->getState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->getNames(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public getNames(Ljava/lang/String;Z)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 596
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->getState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->getNames(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public getPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;Ljava/io/File;Ljava/nio/file/Path;)Ljava/nio/file/Path;
    .registers 15

    .line 509
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-interface/range {v0 .. v7}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getPath(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;Ljava/io/File;Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object p1

    return-object p1
.end method

.method getRawString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 694
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/Config;->getRawStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 696
    array-length p1, v0

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v0, p1

    return-object p1

    .line 697
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->baseConfig:Lorg/eclipse/jgit/lib/Config;

    if-eqz v0, :cond_15

    .line 698
    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/lib/Config;->getRawString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_15
    const/4 p1, 0x0

    return-object p1
.end method

.method public getRefSpecs(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation

    .line 529
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    invoke-interface {v0, p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getRefSpecs(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getSections()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 557
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->getState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->getSections()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 420
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/Config;->getRawString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 6

    .line 440
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->baseConfig:Lorg/eclipse/jgit/lib/Config;

    if-eqz v0, :cond_9

    .line 441
    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/lib/Config;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 443
    :cond_9
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 445
    :goto_b
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/Config;->getRawStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_12

    return-object v0

    .line 448
    :cond_12
    array-length p2, v0

    if-nez p2, :cond_16

    return-object p1

    .line 450
    :cond_16
    array-length p2, v0

    array-length p3, p1

    add-int/2addr p2, p3

    new-array p2, p2, [Ljava/lang/String;

    .line 451
    array-length p3, v0

    const/4 v1, 0x0

    .line 452
    invoke-static {v0, v1, p2, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 453
    array-length v0, p1

    invoke-static {p1, v1, p2, p3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2
.end method

.method public getSubsections(Ljava/lang/String;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 545
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;->getState()Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->getSubsections(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public getTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)J
    .registers 15

    .line 478
    sget-object v0, Lorg/eclipse/jgit/lib/Config;->typedGetter:Lorg/eclipse/jgit/lib/TypedConfigGetter;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    move-object v7, p6

    invoke-interface/range {v0 .. v7}, Lorg/eclipse/jgit/lib/TypedConfigGetter;->getTimeUnit(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p1

    return-wide p1
.end method

.method protected isUtf8([B)Z
    .registers 6

    .line 1244
    array-length v0, p1

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1a

    aget-byte v0, p1, v2

    const/16 v1, -0x11

    if-ne v0, v1, :cond_1a

    const/4 v0, 0x1

    .line 1245
    aget-byte v1, p1, v0

    const/16 v3, -0x45

    if-ne v1, v3, :cond_1a

    const/4 v1, 0x2

    aget-byte p1, p1, v1

    const/16 v1, -0x41

    if-ne p1, v1, :cond_1a

    return v0

    :cond_1a
    return v2
.end method

.method protected notifyUponTransientChanges()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method protected readIncludedConfig(Ljava/lang/String;)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public setBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    if-eqz p4, :cond_5

    const-string p4, "true"

    goto :goto_7

    :cond_5
    const-string p4, "false"

    .line 802
    :goto_7
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/Config;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "*>;>(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "TT;)V"
        }
    .end annotation

    .line 826
    instance-of v0, p4, Lorg/eclipse/jgit/lib/Config$ConfigEnum;

    if-eqz v0, :cond_b

    .line 827
    check-cast p4, Lorg/eclipse/jgit/lib/Config$ConfigEnum;

    invoke-interface {p4}, Lorg/eclipse/jgit/lib/Config$ConfigEnum;->toConfigValue()Ljava/lang/String;

    move-result-object p4

    goto :goto_1d

    .line 829
    :cond_b
    invoke-virtual {p4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p4

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    const/16 v0, 0x5f

    const/16 v1, 0x20

    invoke-virtual {p4, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p4

    .line 830
    :goto_1d
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/Config;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 11

    int-to-long v4, p4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 745
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/Config;->setLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method public setLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 13

    const-wide/32 v0, 0x40000000

    cmp-long v2, p4, v0

    const-wide/16 v3, 0x0

    if-ltz v2, :cond_28

    .line 770
    rem-long v5, p4, v0

    cmp-long v2, v5, v3

    if-nez v2, :cond_28

    .line 771
    new-instance v2, Ljava/lang/StringBuilder;

    div-long/2addr p4, v0

    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-direct {v2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p4, "g"

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    goto :goto_77

    :cond_28
    const-wide/32 v0, 0x100000

    cmp-long v2, p4, v0

    if-ltz v2, :cond_4e

    .line 772
    rem-long v5, p4, v0

    cmp-long v2, v5, v3

    if-nez v2, :cond_4e

    .line 773
    new-instance v2, Ljava/lang/StringBuilder;

    div-long/2addr p4, v0

    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-direct {v2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p4, "m"

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    goto :goto_77

    :cond_4e
    const-wide/16 v0, 0x400

    cmp-long v2, p4, v0

    if-ltz v2, :cond_73

    .line 774
    rem-long v5, p4, v0

    cmp-long v2, v5, v3

    if-nez v2, :cond_73

    .line 775
    new-instance v2, Ljava/lang/StringBuilder;

    div-long/2addr p4, v0

    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-direct {v2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p4, "k"

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    goto :goto_77

    .line 777
    :cond_73
    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    .line 779
    :goto_77
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/Config;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 854
    invoke-static {p4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    .line 853
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/Config;->setStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public setStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 933
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-object v1, p0

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 934
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/lib/Config;->replaceStringList(Lorg/eclipse/jgit/lib/ConfigSnapshot;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v1

    .line 935
    iget-object v2, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v0, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 936
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config;->notifyUponTransientChanges()Z

    move-result p1

    if-eqz p1, :cond_23

    .line 937
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Config;->fireConfigChangedEvent()V

    :cond_23
    return-void
.end method

.method public toText()Ljava/lang/String;
    .registers 7

    .line 1045
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1046
    iget-object v1, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ConfigSnapshot;

    iget-object v1, v1, Lorg/eclipse/jgit/lib/ConfigSnapshot;->entryList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1e

    .line 1085
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1046
    :cond_1e
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 1047
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->includedFrom:Ljava/lang/String;

    if-eqz v3, :cond_29

    goto :goto_13

    .line 1049
    :cond_29
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    if-eqz v3, :cond_32

    .line 1050
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1051
    :cond_32
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    const/16 v4, 0x20

    if-eqz v3, :cond_79

    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    if-nez v3, :cond_79

    const/16 v3, 0x5b

    .line 1052
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1053
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1054
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    if-eqz v3, :cond_73

    .line 1055
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1056
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    invoke-static {v3}, Lorg/eclipse/jgit/lib/Config;->escapeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\""

    .line 1058
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_63

    .line 1059
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_63

    const/4 v4, 0x1

    goto :goto_64

    :cond_63
    const/4 v4, 0x0

    :goto_64
    const/16 v5, 0x22

    if-nez v4, :cond_6b

    .line 1061
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1062
    :cond_6b
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v4, :cond_73

    .line 1064
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_73
    const/16 v3, 0x5d

    .line 1066
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_bd

    .line 1067
    :cond_79
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    if-eqz v3, :cond_bd

    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    if-eqz v3, :cond_bd

    .line 1068
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    if-eqz v3, :cond_8f

    const-string v3, ""

    iget-object v5, v2, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_94

    :cond_8f
    const/16 v3, 0x9

    .line 1069
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1070
    :cond_94
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1071
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    invoke-static {v3}, Lorg/eclipse/jgit/lib/Config;->isMissing(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_b6

    const-string v3, " ="

    .line 1072
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1073
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    if-eqz v3, :cond_b6

    .line 1074
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1075
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    invoke-static {v3}, Lorg/eclipse/jgit/lib/Config;->escapeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1078
    :cond_b6
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    if-eqz v3, :cond_bd

    .line 1079
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1081
    :cond_bd
    :goto_bd
    iget-object v3, v2, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    if-eqz v3, :cond_c6

    .line 1082
    iget-object v2, v2, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c6
    const/16 v2, 0xa

    .line 1083
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_13
.end method

.method public uncache(Lorg/eclipse/jgit/lib/Config$SectionParser;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "*>;)V"
        }
    .end annotation

    .line 651
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;

    iget-object v0, v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->cache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public unset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 870
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 869
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/lib/Config;->setStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public unsetSection(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 884
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ConfigSnapshot;

    .line 885
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/lib/Config;->unsetSection(Lorg/eclipse/jgit/lib/ConfigSnapshot;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ConfigSnapshot;

    move-result-object v1

    .line 886
    iget-object v2, p0, Lorg/eclipse/jgit/lib/Config;->state:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v0, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void
.end method

###### Class org.eclipse.jgit.lib.Config.ConfigEnum (org.eclipse.jgit.lib.Config$ConfigEnum)
.class public interface abstract Lorg/eclipse/jgit/lib/Config$ConfigEnum;
.super Ljava/lang/Object;
.source "Config.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/Config;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ConfigEnum"
.end annotation


# virtual methods
.method public abstract matchConfigValue(Ljava/lang/String;)Z
.end method

.method public abstract toConfigValue()Ljava/lang/String;
.end method

###### Class org.eclipse.jgit.lib.Config.SectionParser (org.eclipse.jgit.lib.Config$SectionParser)
.class public interface abstract Lorg/eclipse/jgit/lib/Config$SectionParser;
.super Ljava/lang/Object;
.source "Config.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/Config;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SectionParser"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Config;",
            ")TT;"
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.lib.Config.StringReader (org.eclipse.jgit.lib.Config$StringReader)
.class Lorg/eclipse/jgit/lib/Config$StringReader;
.super Ljava/lang/Object;
.source "Config.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/Config;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StringReader"
.end annotation


# instance fields
.field private final buf:[C

.field private pos:I


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 1506
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1507
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/Config$StringReader;->buf:[C

    return-void
.end method


# virtual methods
.method read()I
    .registers 4

    .line 1511
    iget v0, p0, Lorg/eclipse/jgit/lib/Config$StringReader;->pos:I

    iget-object v1, p0, Lorg/eclipse/jgit/lib/Config$StringReader;->buf:[C

    array-length v2, v1

    if-lt v0, v2, :cond_9

    const/4 v0, -0x1

    return v0

    :cond_9
    add-int/lit8 v2, v0, 0x1

    .line 1514
    iput v2, p0, Lorg/eclipse/jgit/lib/Config$StringReader;->pos:I

    aget-char v0, v1, v0

    return v0
.end method

.method reset()V
    .registers 2

    .line 1518
    iget v0, p0, Lorg/eclipse/jgit/lib/Config$StringReader;->pos:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/eclipse/jgit/lib/Config$StringReader;->pos:I

    return-void
.end method
