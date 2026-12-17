###### Class org.eclipse.jgit.attributes.AttributesRule (org.eclipse.jgit.attributes.AttributesRule)
.class public Lorg/eclipse/jgit/attributes/AttributesRule;
.super Ljava/lang/Object;
.source "AttributesRule.java"


# static fields
.field private static final ATTRIBUTES_SPLIT_REGEX:Ljava/lang/String; = "[ \t\r]"


# instance fields
.field private final attributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/attributes/Attribute;",
            ">;"
        }
    .end annotation
.end field

.field private final dirOnly:Z

.field private final matcher:Lorg/eclipse/jgit/ignore/IMatcher;

.field private final nameOnly:Z

.field private final pattern:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    invoke-static {p2}, Lorg/eclipse/jgit/attributes/AttributesRule;->parseAttributes(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->attributes:Ljava/util/List;

    const-string p2, "/"

    .line 100
    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1f

    .line 101
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 102
    iput-boolean v1, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->dirOnly:Z

    goto :goto_21

    .line 104
    :cond_1f
    iput-boolean v2, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->dirOnly:Z

    :goto_21
    const/16 v0, 0x2f

    .line 107
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_2c

    .line 110
    iput-boolean v1, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->nameOnly:Z

    goto :goto_40

    :cond_2c
    if-nez v3, :cond_31

    .line 112
    iput-boolean v2, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->nameOnly:Z

    goto :goto_40

    .line 114
    :cond_31
    iput-boolean v2, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->nameOnly:Z

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 120
    :goto_40
    sget-object p2, Lorg/eclipse/jgit/ignore/IMatcher;->NO_MATCH:Lorg/eclipse/jgit/ignore/IMatcher;

    .line 123
    :try_start_42
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    iget-boolean v1, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->dirOnly:Z

    .line 122
    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->createPathMatcher(Ljava/lang/String;Ljava/lang/Character;Z)Lorg/eclipse/jgit/ignore/IMatcher;

    move-result-object p2
    :try_end_4c
    .catch Lorg/eclipse/jgit/errors/InvalidPatternException; {:try_start_42 .. :try_end_4c} :catch_4c

    .line 127
    :catch_4c
    iput-object p2, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    .line 128
    iput-object p1, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->pattern:Ljava/lang/String;

    return-void
.end method

.method private static parseAttributes(Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/attributes/Attribute;",
            ">;"
        }
    .end annotation

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "[ \t\r]"

    .line 42
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-lt v3, v1, :cond_11

    return-object v0

    :cond_11
    aget-object v4, p0, v3

    .line 43
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 44
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_1e

    goto :goto_85

    :cond_1e
    const-string v5, "-"

    .line 47
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_3c

    .line 48
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v6, :cond_85

    .line 49
    new-instance v5, Lorg/eclipse/jgit/attributes/Attribute;

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 50
    sget-object v6, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSET:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-direct {v5, v4, v6}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;)V

    .line 49
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_85

    :cond_3c
    const-string v5, "!"

    .line 54
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_59

    .line 55
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v6, :cond_85

    .line 56
    new-instance v5, Lorg/eclipse/jgit/attributes/Attribute;

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 57
    sget-object v6, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSPECIFIED:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-direct {v5, v4, v6}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;)V

    .line 56
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_85

    :cond_59
    const/16 v5, 0x3d

    .line 61
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_6d

    .line 63
    new-instance v5, Lorg/eclipse/jgit/attributes/Attribute;

    sget-object v6, Lorg/eclipse/jgit/attributes/Attribute$State;->SET:Lorg/eclipse/jgit/attributes/Attribute$State;

    invoke-direct {v5, v4, v6}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attribute$State;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_85

    .line 65
    :cond_6d
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 66
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_85

    add-int/lit8 v5, v5, 0x1

    .line 68
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 69
    new-instance v5, Lorg/eclipse/jgit/attributes/Attribute;

    invoke-direct {v5, v6, v4}, Lorg/eclipse/jgit/attributes/Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_85
    :goto_85
    add-int/lit8 v3, v3, 0x1

    goto :goto_e
.end method


# virtual methods
.method public getAttributes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/attributes/Attribute;",
            ">;"
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->attributes:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPattern()Ljava/lang/String;
    .registers 2

    .line 168
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->pattern:Ljava/lang/String;

    return-object v0
.end method

.method public isDirOnly()Z
    .registers 2

    .line 138
    iget-boolean v0, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->dirOnly:Z

    return v0
.end method

.method public isMatch(Ljava/lang/String;Z)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 184
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    return v0

    .line 186
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    const/4 v1, 0x1

    invoke-interface {v0, p1, p2, v1}, Lorg/eclipse/jgit/ignore/IMatcher;->matches(Ljava/lang/String;ZZ)Z

    move-result p1

    return p1
.end method

.method public isNameOnly()Z
    .registers 2

    .line 158
    iget-boolean v0, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->nameOnly:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 194
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->pattern:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/AttributesRule;->attributes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1b

    .line 199
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 195
    :cond_1b
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/attributes/Attribute;

    const-string v3, " "

    .line 196
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_10
.end method
