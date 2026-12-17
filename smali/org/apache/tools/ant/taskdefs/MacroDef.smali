###### Class org.apache.tools.ant.taskdefs.MacroDef (org.apache.tools.ant.taskdefs.MacroDef)
.class public Lorg/apache/tools/ant/taskdefs/MacroDef;
.super Lorg/apache/tools/ant/taskdefs/AntlibDefinition;
.source "MacroDef.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/MacroDef$Text;,
        Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;,
        Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;,
        Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;,
        Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;
    }
.end annotation


# instance fields
.field private attributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;",
            ">;"
        }
    .end annotation
.end field

.field private backTrace:Z

.field private elements:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;",
            ">;"
        }
    .end annotation
.end field

.field private hasImplicitElement:Z

.field private name:Ljava/lang/String;

.field private nestedSequential:Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;

.field private text:Lorg/apache/tools/ant/taskdefs/MacroDef$Text;

.field private textName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/AntlibDefinition;-><init>()V

    const/4 v0, 0x1

    .line 47
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->backTrace:Z

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->attributes:Ljava/util/List;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->elements:Ljava/util/Map;

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->textName:Ljava/lang/String;

    .line 51
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->text:Lorg/apache/tools/ant/taskdefs/MacroDef$Text;

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->hasImplicitElement:Z

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Z
    .registers 1

    .line 43
    invoke-static {p0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->isValidName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isValidName(Ljava/lang/String;)Z
    .registers 4

    .line 240
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    move v0, v1

    .line 243
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1d

    .line 244
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/MacroDef;->isValidNameCharacter(C)Z

    move-result v2

    if-nez v2, :cond_1a

    return v1

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_1d
    const/4 p0, 0x1

    return p0
.end method

.method public static isValidNameCharacter(C)Z
    .registers 2

    .line 230
    invoke-static {p0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v0

    if-nez v0, :cond_11

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_11

    const/16 v0, 0x2d

    if-ne p0, v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p0, 0x1

    :goto_12
    return p0
.end method

.method private sameOrSimilar(Ljava/lang/Object;Z)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_be

    .line 702
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    goto/16 :goto_be

    .line 706
    :cond_17
    check-cast p1, Lorg/apache/tools/ant/taskdefs/MacroDef;

    .line 707
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->name:Ljava/lang/String;

    if-nez v2, :cond_24

    .line 708
    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef;->name:Ljava/lang/String;

    if-nez p1, :cond_22

    goto :goto_23

    :cond_22
    move v0, v1

    :goto_23
    return v0

    .line 710
    :cond_24
    iget-object v3, p1, Lorg/apache/tools/ant/taskdefs/MacroDef;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    return v1

    .line 715
    :cond_2d
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    if-eqz v2, :cond_44

    .line 716
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/Location;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    if-nez p2, :cond_44

    return v0

    .line 720
    :cond_44
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->text:Lorg/apache/tools/ant/taskdefs/MacroDef$Text;

    if-nez p2, :cond_4d

    .line 721
    iget-object p2, p1, Lorg/apache/tools/ant/taskdefs/MacroDef;->text:Lorg/apache/tools/ant/taskdefs/MacroDef$Text;

    if-eqz p2, :cond_56

    return v1

    .line 724
    :cond_4d
    iget-object v2, p1, Lorg/apache/tools/ant/taskdefs/MacroDef;->text:Lorg/apache/tools/ant/taskdefs/MacroDef$Text;

    invoke-virtual {p2, v2}, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_56

    return v1

    .line 727
    :cond_56
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getURI()Ljava/lang/String;

    move-result-object p2

    const-string v2, "antlib:org.apache.tools.ant"

    if-eqz p2, :cond_82

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getURI()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_82

    .line 728
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getURI()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_73

    goto :goto_82

    .line 733
    :cond_73
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getURI()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getURI()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9d

    return v1

    .line 729
    :cond_82
    :goto_82
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getURI()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_9d

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getURI()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_9d

    .line 730
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getURI()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9d

    return v1

    .line 737
    :cond_9d
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->nestedSequential:Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;

    iget-object v2, p1, Lorg/apache/tools/ant/taskdefs/MacroDef;->nestedSequential:Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;

    invoke-virtual {p2, v2}, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->similar(Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;)Z

    move-result p2

    if-eqz p2, :cond_bc

    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->attributes:Ljava/util/List;

    iget-object v2, p1, Lorg/apache/tools/ant/taskdefs/MacroDef;->attributes:Ljava/util/List;

    .line 738
    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_bc

    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->elements:Ljava/util/Map;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef;->elements:Ljava/util/Map;

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_bc

    goto :goto_bd

    :cond_bc
    move v0, v1

    :goto_bd
    return v0

    :cond_be
    :goto_be
    return v1
.end method


# virtual methods
.method public addConfiguredAttribute(Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;)V
    .registers 7

    .line 257
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5b

    .line 261
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->textName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_4b

    .line 266
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->attributes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;

    .line 267
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    goto :goto_1a

    .line 268
    :cond_35
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    .line 270
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v1

    const-string p1, "the name \"%s\" has already been used in another attribute element"

    invoke-direct {v0, p1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 273
    :cond_45
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->attributes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 262
    :cond_4b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    .line 264
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v1

    const-string p1, "the name \"%s\" has already been used by the text element"

    invoke-direct {v0, p1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 258
    :cond_5b
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "the attribute nested element needed a \"name\" attribute"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addConfiguredElement(Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;)V
    .registers 5

    .line 282
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4e

    .line 286
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->elements:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3c

    .line 290
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->hasImplicitElement:Z

    if-nez v0, :cond_34

    .line 291
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->isImplicit()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->elements:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 295
    :cond_24
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->isImplicit()Z

    move-result v0

    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->hasImplicitElement:Z

    .line 296
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->elements:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 292
    :cond_34
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Only one element allowed when using implicit elements"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 287
    :cond_3c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 288
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, "the element %s has already been specified"

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 283
    :cond_4e
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "the element nested element needed a \"name\" attribute"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addConfiguredText(Lorg/apache/tools/ant/taskdefs/MacroDef$Text;)V
    .registers 5

    .line 68
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->text:Lorg/apache/tools/ant/taskdefs/MacroDef$Text;

    if-nez v0, :cond_4e

    .line 72
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_46

    .line 77
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->attributes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;

    .line 78
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    goto :goto_10

    .line 79
    :cond_2b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 81
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, "the name \"%s\" is already used as an attribute"

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 84
    :cond_3d
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->text:Lorg/apache/tools/ant/taskdefs/MacroDef$Text;

    .line 85
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->textName:Ljava/lang/String;

    return-void

    .line 73
    :cond_46
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "the text nested element needed a \"name\" attribute"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 69
    :cond_4e
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Only one nested text element allowed"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createSequential()Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;
    .registers 3

    .line 124
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->nestedSequential:Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;

    if-nez v0, :cond_c

    .line 127
    new-instance v0, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->nestedSequential:Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;

    return-object v0

    .line 125
    :cond_c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Only one sequential allowed"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public execute()V
    .registers 3

    .line 304
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->nestedSequential:Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;

    if-eqz v0, :cond_4c

    .line 307
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->name:Ljava/lang/String;

    if-eqz v0, :cond_44

    .line 311
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getURI()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/apache/tools/ant/ProjectHelper;->genComponentName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->name:Ljava/lang/String;

    .line 313
    new-instance v0, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;-><init>(Lorg/apache/tools/ant/taskdefs/MacroDef;)V

    .line 314
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;->setName(Ljava/lang/String;)V

    .line 315
    const-class v1, Lorg/apache/tools/ant/taskdefs/MacroInstance;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;->setClass(Ljava/lang/Class;)V

    .line 318
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    .line 317
    invoke-static {v1}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v1

    .line 320
    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/ComponentHelper;->addDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "creating macro  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->log(Ljava/lang/String;I)V

    return-void

    .line 308
    :cond_44
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Name not specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 305
    :cond_4c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Missing sequential element"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAttributes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;",
            ">;"
        }
    .end annotation

    .line 207
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->attributes:Ljava/util/List;

    return-object v0
.end method

.method public getBackTrace()Z
    .registers 2

    .line 115
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->backTrace:Z

    return v0
.end method

.method public getElements()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;",
            ">;"
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->elements:Ljava/util/Map;

    return-object v0
.end method

.method public getNestedTask()Lorg/apache/tools/ant/UnknownElement;
    .registers 6

    .line 184
    new-instance v0, Lorg/apache/tools/ant/UnknownElement;

    const-string v1, "sequential"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/UnknownElement;-><init>(Ljava/lang/String;)V

    .line 185
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setTaskName(Ljava/lang/String;)V

    const-string v2, ""

    .line 186
    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/UnknownElement;->setNamespace(Ljava/lang/String;)V

    .line 187
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/UnknownElement;->setQName(Ljava/lang/String;)V

    .line 190
    new-instance v2, Lorg/apache/tools/ant/RuntimeConfigurable;

    invoke-direct {v2, v0, v1}, Lorg/apache/tools/ant/RuntimeConfigurable;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 191
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->nestedSequential:Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->getNested()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_22
    if-ge v2, v1, :cond_41

    .line 193
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->nestedSequential:Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;

    .line 194
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->getNested()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/UnknownElement;

    .line 195
    invoke-virtual {v0, v3}, Lorg/apache/tools/ant/UnknownElement;->addChild(Lorg/apache/tools/ant/UnknownElement;)V

    .line 196
    invoke-virtual {v0}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v4

    invoke-virtual {v3}, Lorg/apache/tools/ant/UnknownElement;->getWrapper()Lorg/apache/tools/ant/RuntimeConfigurable;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/RuntimeConfigurable;->addChild(Lorg/apache/tools/ant/RuntimeConfigurable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    :cond_41
    return-object v0
.end method

.method public getText()Lorg/apache/tools/ant/taskdefs/MacroDef$Text;
    .registers 2

    .line 93
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->text:Lorg/apache/tools/ant/taskdefs/MacroDef$Text;

    return-object v0
.end method

.method public sameDefinition(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x1

    .line 758
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->sameOrSimilar(Ljava/lang/Object;Z)Z

    move-result p1

    return p1
.end method

.method public setBackTrace(Z)V
    .registers 2

    .line 107
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->backTrace:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 59
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef;->name:Ljava/lang/String;

    return-void
.end method

.method public similar(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x0

    .line 748
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/ant/taskdefs/MacroDef;->sameOrSimilar(Ljava/lang/Object;Z)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.MacroDef.Attribute (org.apache.tools.ant.taskdefs.MacroDef$Attribute)
.class public Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;
.super Ljava/lang/Object;
.source "MacroDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/MacroDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Attribute"
.end annotation


# instance fields
.field private defaultValue:Ljava/lang/String;

.field private description:Ljava/lang/String;

.field private doubleExpanding:Z

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 328
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 332
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->doubleExpanding:Z

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 418
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_f

    return v0

    .line 421
    :cond_f
    check-cast p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;

    .line 422
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->name:Ljava/lang/String;

    if-nez v1, :cond_1a

    .line 423
    iget-object v1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->name:Ljava/lang/String;

    if-eqz v1, :cond_23

    return v0

    .line 426
    :cond_1a
    iget-object v2, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    return v0

    .line 429
    :cond_23
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->defaultValue:Ljava/lang/String;

    if-nez v1, :cond_2d

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->defaultValue:Ljava/lang/String;

    if-nez p1, :cond_33

    const/4 v0, 0x1

    goto :goto_33

    .line 430
    :cond_2d
    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->defaultValue:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    :cond_33
    :goto_33
    return v0
.end method

.method public getDefault()Ljava/lang/String;
    .registers 2

    .line 368
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->defaultValue:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 385
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 351
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    .line 438
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->defaultValue:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->name:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public isDoubleExpanding()Z
    .registers 2

    .line 404
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->doubleExpanding:Z

    return v0
.end method

.method public setDefault(Ljava/lang/String;)V
    .registers 2

    .line 361
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->defaultValue:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .registers 2

    .line 376
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->description:Ljava/lang/String;

    return-void
.end method

.method public setDoubleExpanding(Z)V
    .registers 2

    .line 394
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->doubleExpanding:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 5

    .line 340
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->access$000(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 344
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Attribute;->name:Ljava/lang/String;

    return-void

    .line 341
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Illegal name [%s] for attribute"

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.MacroDef.MyAntTypeDefinition (org.apache.tools.ant.taskdefs.MacroDef$MyAntTypeDefinition)
.class Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;
.super Lorg/apache/tools/ant/AntTypeDefinition;
.source "MacroDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/MacroDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MyAntTypeDefinition"
.end annotation


# instance fields
.field private macroDef:Lorg/apache/tools/ant/taskdefs/MacroDef;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/MacroDef;)V
    .registers 2

    .line 774
    invoke-direct {p0}, Lorg/apache/tools/ant/AntTypeDefinition;-><init>()V

    .line 775
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;->macroDef:Lorg/apache/tools/ant/taskdefs/MacroDef;

    return-void
.end method


# virtual methods
.method public create(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;
    .registers 4

    .line 786
    invoke-super {p0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->create(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 790
    :cond_8
    move-object v0, p1

    check-cast v0, Lorg/apache/tools/ant/taskdefs/MacroInstance;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;->macroDef:Lorg/apache/tools/ant/taskdefs/MacroDef;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/MacroInstance;->setMacroDef(Lorg/apache/tools/ant/taskdefs/MacroDef;)V

    return-object p1
.end method

.method public sameDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z
    .registers 3

    .line 803
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->sameDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z

    move-result p2

    if-nez p2, :cond_8

    const/4 p1, 0x0

    return p1

    .line 806
    :cond_8
    check-cast p1, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;

    .line 807
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;->macroDef:Lorg/apache/tools/ant/taskdefs/MacroDef;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;->macroDef:Lorg/apache/tools/ant/taskdefs/MacroDef;

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->sameDefinition(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public similarDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z
    .registers 3

    .line 820
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->similarDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z

    move-result p2

    if-nez p2, :cond_8

    const/4 p1, 0x0

    return p1

    .line 823
    :cond_8
    check-cast p1, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;

    .line 824
    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;->macroDef:Lorg/apache/tools/ant/taskdefs/MacroDef;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$MyAntTypeDefinition;->macroDef:Lorg/apache/tools/ant/taskdefs/MacroDef;

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->similar(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.MacroDef.NestedSequential (org.apache.tools.ant.taskdefs.MacroDef$NestedSequential)
.class public Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;
.super Ljava/lang/Object;
.source "MacroDef.java"

# interfaces
.implements Lorg/apache/tools/ant/TaskContainer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/MacroDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NestedSequential"
.end annotation


# instance fields
.field private nested:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/Task;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->nested:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addTask(Lorg/apache/tools/ant/Task;)V
    .registers 3

    .line 145
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->nested:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getNested()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/Task;",
            ">;"
        }
    .end annotation

    .line 152
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->nested:Ljava/util/List;

    return-object v0
.end method

.method public similar(Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;)Z
    .registers 7

    .line 164
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->nested:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 165
    iget-object v1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->nested:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_10

    return v2

    :cond_10
    move v1, v2

    :goto_11
    if-ge v1, v0, :cond_2d

    .line 169
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->nested:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/UnknownElement;

    .line 170
    iget-object v4, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$NestedSequential;->nested:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/UnknownElement;

    .line 171
    invoke-virtual {v3, v4}, Lorg/apache/tools/ant/UnknownElement;->similar(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2a

    return v2

    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_2d
    const/4 p1, 0x1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.MacroDef.TemplateElement (org.apache.tools.ant.taskdefs.MacroDef$TemplateElement)
.class public Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;
.super Ljava/lang/Object;
.source "MacroDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/MacroDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TemplateElement"
.end annotation


# instance fields
.field private description:Ljava/lang/String;

.field private implicit:Z

.field private name:Ljava/lang/String;

.field private optional:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 568
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 572
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->optional:Z

    .line 573
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->implicit:Z

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_38

    .line 668
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_16

    goto :goto_38

    .line 671
    :cond_16
    check-cast p1, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;

    .line 672
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->name:Ljava/lang/String;

    if-nez v2, :cond_21

    iget-object v2, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->name:Ljava/lang/String;

    if-nez v2, :cond_36

    goto :goto_29

    :cond_21
    iget-object v3, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->name:Ljava/lang/String;

    .line 673
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    :goto_29
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->optional:Z

    iget-boolean v3, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->optional:Z

    if-ne v2, v3, :cond_36

    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->implicit:Z

    iget-boolean p1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->implicit:Z

    if-ne v2, p1, :cond_36

    goto :goto_37

    :cond_36
    move v0, v1

    :goto_37
    return v0

    :cond_38
    :goto_38
    return v1
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 616
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 594
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    .line 683
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->name:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    .line 684
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->optional:Z

    add-int/2addr v0, v1

    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->implicit:Z

    add-int/2addr v0, v1

    return v0
.end method

.method public isImplicit()Z
    .registers 2

    .line 654
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->implicit:Z

    return v0
.end method

.method public isOptional()Z
    .registers 2

    .line 635
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->optional:Z

    return v0
.end method

.method public setDescription(Ljava/lang/String;)V
    .registers 2

    .line 605
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->description:Ljava/lang/String;

    return-void
.end method

.method public setImplicit(Z)V
    .registers 2

    .line 645
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->implicit:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 5

    .line 581
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->access$000(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 585
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->name:Ljava/lang/String;

    return-void

    .line 582
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Illegal name [%s] for macro element"

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public setOptional(Z)V
    .registers 2

    .line 626
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$TemplateElement;->optional:Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.MacroDef.Text (org.apache.tools.ant.taskdefs.MacroDef$Text)
.class public Lorg/apache/tools/ant/taskdefs/MacroDef$Text;
.super Ljava/lang/Object;
.source "MacroDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/MacroDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Text"
.end annotation


# instance fields
.field private defaultString:Ljava/lang/String;

.field private description:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private optional:Z

.field private trim:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 446
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 546
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_f

    return v0

    .line 549
    :cond_f
    check-cast p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;

    .line 550
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->name:Ljava/lang/String;

    iget-object v2, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->name:Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->optional:Z

    iget-boolean v2, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->optional:Z

    if-ne v1, v2, :cond_32

    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->trim:Z

    iget-boolean v2, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->trim:Z

    if-ne v1, v2, :cond_32

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->defaultString:Ljava/lang/String;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->defaultString:Ljava/lang/String;

    .line 553
    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    const/4 v0, 0x1

    :cond_32
    return v0
.end method

.method public getDefault()Ljava/lang/String;
    .registers 2

    .line 532
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->defaultString:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 518
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 470
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getOptional()Z
    .registers 2

    .line 486
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->optional:Z

    return v0
.end method

.method public getTrim()Z
    .registers 2

    .line 503
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->trim:Z

    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 561
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->name:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public setDefault(Ljava/lang/String;)V
    .registers 2

    .line 525
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->defaultString:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .registers 2

    .line 510
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->description:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 5

    .line 459
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/MacroDef;->access$000(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 463
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->name:Ljava/lang/String;

    return-void

    .line 460
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Illegal name [%s] for element"

    invoke-direct {v0, p1, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public setOptional(Z)V
    .registers 2

    .line 479
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->optional:Z

    return-void
.end method

.method public setTrim(Z)V
    .registers 2

    .line 496
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/MacroDef$Text;->trim:Z

    return-void
.end method
