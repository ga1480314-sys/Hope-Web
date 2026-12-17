###### Class org.eclipse.jgit.fnmatch.FileNameMatcher (org.eclipse.jgit.fnmatch.FileNameMatcher)
.class public Lorg/eclipse/jgit/fnmatch/FileNameMatcher;
.super Ljava/lang/Object;
.source "FileNameMatcher.java"


# static fields
.field static final EMPTY_HEAD_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;"
        }
    .end annotation
.end field

.field private static final characterClassStartPattern:Ljava/util/regex/Pattern;


# instance fields
.field private heads:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;"
        }
    .end annotation
.end field

.field private headsStartValue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;"
        }
    .end annotation
.end field

.field private listForLocalUseage:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 52
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->EMPTY_HEAD_LIST:Ljava/util/List;

    const-string v0, "\\[[.:=]"

    .line 55
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 54
    sput-object v0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->characterClassStartPattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Character;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    .line 108
    invoke-static {p1, p2}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->createHeadsStartValues(Ljava/lang/String;Ljava/lang/Character;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;-><init>(Ljava/util/List;)V

    return-void
.end method

.method private constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;)V"
        }
    .end annotation

    .line 75
    invoke-direct {p0, p1, p1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;)V"
        }
    .end annotation

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->headsStartValue:Ljava/util/List;

    .line 89
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    .line 90
    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 91
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->listForLocalUseage:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/fnmatch/FileNameMatcher;)V
    .registers 3

    .line 121
    iget-object v0, p1, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->headsStartValue:Ljava/util/List;

    iget-object p1, p1, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private static createHeadsStartValues(Ljava/lang/String;Ljava/lang/Character;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Character;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/Head;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    .line 128
    invoke-static {p0, p1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->parseHeads(Ljava/lang/String;Ljava/lang/Character;)Ljava/util/List;

    move-result-object p0

    .line 131
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 132
    sget-object v1, Lorg/eclipse/jgit/fnmatch/LastHead;->INSTANCE:Lorg/eclipse/jgit/fnmatch/Head;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_15
    if-gez v1, :cond_18

    return-object p1

    .line 134
    :cond_18
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/fnmatch/AbstractHead;

    .line 140
    invoke-virtual {v2}, Lorg/eclipse/jgit/fnmatch/AbstractHead;->isStar()Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 141
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/fnmatch/AbstractHead;->setNewHeads(Ljava/util/List;)V

    goto :goto_36

    .line 144
    :cond_2b
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/fnmatch/AbstractHead;->setNewHeads(Ljava/util/List;)V

    .line 145
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 146
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_36
    add-int/lit8 v1, v1, -0x1

    goto :goto_15
.end method

.method private static createSimpleHeads(Ljava/lang/String;Ljava/lang/Character;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Character;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/AbstractHead;",
            ">;"
        }
    .end annotation

    .line 235
    new-instance v0, Ljava/util/ArrayList;

    .line 236
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 235
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 239
    :goto_c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v2, v4, :cond_13

    return-object v0

    .line 240
    :cond_13
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eqz v3, :cond_23

    .line 242
    new-instance v3, Lorg/eclipse/jgit/fnmatch/CharacterHead;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/fnmatch/CharacterHead;-><init>(C)V

    .line 243
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v1

    goto :goto_4a

    :cond_23
    const/16 v5, 0x2a

    const/4 v6, 0x1

    if-eq v4, v5, :cond_43

    const/16 v5, 0x3f

    if-eq v4, v5, :cond_3b

    const/16 v5, 0x5c

    if-eq v4, v5, :cond_39

    .line 263
    new-instance v5, Lorg/eclipse/jgit/fnmatch/CharacterHead;

    invoke-direct {v5, v4}, Lorg/eclipse/jgit/fnmatch/CharacterHead;-><init>(C)V

    .line 264
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    :cond_39
    move v3, v6

    goto :goto_4a

    .line 254
    :cond_3b
    invoke-static {p1, v1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->createWildCardHead(Ljava/lang/Character;Z)Lorg/eclipse/jgit/fnmatch/AbstractHead;

    move-result-object v4

    .line 256
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    .line 248
    :cond_43
    invoke-static {p1, v6}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->createWildCardHead(Ljava/lang/Character;Z)Lorg/eclipse/jgit/fnmatch/AbstractHead;

    move-result-object v4

    .line 250
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_c
.end method

.method private static createWildCardHead(Ljava/lang/Character;Z)Lorg/eclipse/jgit/fnmatch/AbstractHead;
    .registers 3

    if-eqz p0, :cond_c

    .line 274
    new-instance v0, Lorg/eclipse/jgit/fnmatch/RestrictedWildCardHead;

    .line 275
    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    move-result p0

    .line 274
    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/fnmatch/RestrictedWildCardHead;-><init>(CZ)V

    return-object v0

    .line 277
    :cond_c
    new-instance p0, Lorg/eclipse/jgit/fnmatch/WildCardHead;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/fnmatch/WildCardHead;-><init>(Z)V

    return-object p0
.end method

.method private extendStringToMatchByOneCharacter(C)Z
    .registers 6

    .line 285
    iget-object v0, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->listForLocalUseage:Ljava/util/List;

    .line 286
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 288
    :goto_7
    iget-object v3, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_1c

    .line 302
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    iput-object p1, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->listForLocalUseage:Ljava/util/List;

    .line 303
    iput-object v0, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    .line 304
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1

    .line 289
    :cond_1c
    iget-object v3, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/fnmatch/Head;

    .line 290
    invoke-interface {v3, p1}, Lorg/eclipse/jgit/fnmatch/Head;->getNextHeads(C)Ljava/util/List;

    move-result-object v3

    if-eq v3, v1, :cond_34

    .line 297
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_33

    .line 298
    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_33
    move-object v1, v3

    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_7
.end method

.method private static findGroupEnd(ILjava/lang/String;)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    add-int/lit8 v0, p0, 0x1

    add-int/lit8 v1, p0, 0x2

    .line 157
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "["

    const-string v4, "]"

    if-ge v0, v2, :cond_72

    .line 161
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v5, 0x21

    if-ne v2, v5, :cond_1a

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, 0x1

    .line 166
    :cond_1a
    sget-object v2, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->characterClassStartPattern:Ljava/util/regex/Pattern;

    .line 167
    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    const/4 v5, -0x1

    move v6, v5

    :goto_22
    if-eq v6, v5, :cond_25

    return v6

    :cond_25
    const/16 v7, 0x5d

    .line 172
    invoke-static {p1, v7, v1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->indexOfUnescaped(Ljava/lang/String;CI)I

    move-result v7

    if-eq v7, v5, :cond_6c

    .line 179
    invoke-virtual {v2, v0}, Ljava/util/regex/Matcher;->find(I)Z

    move-result v8

    if-eqz v8, :cond_6a

    .line 182
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->start()I

    move-result v8

    if-ge v8, v7, :cond_6a

    const/4 v0, 0x0

    .line 184
    invoke-virtual {v2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 187
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->start()I

    move-result v7

    add-int/lit8 v8, v7, 0x2

    .line 188
    invoke-virtual {p1, v1, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v8

    if-eq v8, v5, :cond_64

    add-int/lit8 v1, v8, 0x2

    move v0, v1

    goto :goto_22

    .line 192
    :cond_64
    new-instance p0, Lorg/eclipse/jgit/errors/NoClosingBracketException;

    invoke-direct {p0, v7, v0, v1, p1}, Lorg/eclipse/jgit/errors/NoClosingBracketException;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    :cond_6a
    move v6, v7

    goto :goto_22

    .line 175
    :cond_6c
    new-instance v0, Lorg/eclipse/jgit/errors/NoClosingBracketException;

    invoke-direct {v0, p0, v3, v4, p1}, Lorg/eclipse/jgit/errors/NoClosingBracketException;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    .line 158
    :cond_72
    new-instance v0, Lorg/eclipse/jgit/errors/NoClosingBracketException;

    invoke-direct {v0, p0, v3, v4, p1}, Lorg/eclipse/jgit/errors/NoClosingBracketException;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method private static indexOfUnescaped(Ljava/lang/String;CI)I
    .registers 5

    .line 309
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lt p2, v0, :cond_8

    const/4 p0, -0x1

    return p0

    .line 310
    :cond_8
    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_f

    return p2

    :cond_f
    const/16 v1, 0x5c

    if-ne v0, v1, :cond_15

    add-int/lit8 p2, p2, 0x1

    :cond_15
    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method

.method private static parseHeads(Ljava/lang/String;Ljava/lang/Character;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Character;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/AbstractHead;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    .line 209
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 210
    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_d

    return-object v0

    :cond_d
    const/16 v2, 0x5b

    .line 211
    invoke-static {p0, v2, v1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->indexOfUnescaped(Ljava/lang/String;CI)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_26

    .line 213
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 214
    invoke-static {v1, p1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->createSimpleHeads(Ljava/lang/String;Ljava/lang/Character;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 216
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    goto :goto_6

    .line 218
    :cond_26
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 220
    invoke-static {v1, p1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->createSimpleHeads(Ljava/lang/String;Ljava/lang/Character;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 223
    invoke-static {v2, p0}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->findGroupEnd(ILjava/lang/String;)I

    move-result v1

    add-int/lit8 v2, v2, 0x1

    .line 224
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 226
    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead;

    invoke-direct {v3, v2, p0}, Lorg/eclipse/jgit/fnmatch/GroupHead;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method


# virtual methods
.method public append(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 327
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v0, v1, :cond_8

    goto :goto_12

    .line 328
    :cond_8
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 329
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->extendStringToMatchByOneCharacter(C)Z

    move-result v1

    if-nez v1, :cond_13

    :goto_12
    return-void

    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public canAppendMatch()Z
    .registers 4

    .line 383
    iget-object v0, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/fnmatch/Head;

    .line 384
    sget-object v2, Lorg/eclipse/jgit/fnmatch/LastHead;->INSTANCE:Lorg/eclipse/jgit/fnmatch/Head;

    if-eq v1, v2, :cond_6

    const/4 v0, 0x1

    return v0
.end method

.method public createMatcherForSuffix()Lorg/eclipse/jgit/fnmatch/FileNameMatcher;
    .registers 3

    .line 352
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 353
    iget-object v1, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 354
    new-instance v1, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;-><init>(Ljava/util/List;)V

    return-object v1
.end method

.method public isMatch()Z
    .registers 5

    .line 363
    iget-object v0, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 366
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    .line 367
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 368
    :cond_14
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    if-nez v2, :cond_1b

    return v1

    .line 369
    :cond_1b
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/fnmatch/Head;

    .line 370
    sget-object v3, Lorg/eclipse/jgit/fnmatch/LastHead;->INSTANCE:Lorg/eclipse/jgit/fnmatch/Head;

    if-ne v2, v3, :cond_14

    const/4 v0, 0x1

    return v0
.end method

.method public reset()V
    .registers 3

    .line 338
    iget-object v0, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 339
    iget-object v0, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->heads:Ljava/util/List;

    iget-object v1, p0, Lorg/eclipse/jgit/fnmatch/FileNameMatcher;->headsStartValue:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
