###### Class org.eclipse.jgit.lib.ConfigLine (org.eclipse.jgit.lib.ConfigLine)
.class Lorg/eclipse/jgit/lib/ConfigLine;
.super Ljava/lang/Object;
.source "ConfigLine.java"


# instance fields
.field includedFrom:Ljava/lang/String;

.field name:Ljava/lang/String;

.field prefix:Ljava/lang/String;

.field section:Ljava/lang/String;

.field subsection:Ljava/lang/String;

.field suffix:Ljava/lang/String;

.field value:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static eqIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    if-eqz p0, :cond_10

    if-nez p1, :cond_b

    goto :goto_10

    .line 75
    :cond_b
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_10
    :goto_10
    const/4 p0, 0x0

    return p0
.end method

.method private static eqSameCase(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    if-eqz p0, :cond_10

    if-nez p1, :cond_b

    goto :goto_10

    .line 83
    :cond_b
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_10
    :goto_10
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method forValue(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ConfigLine;
    .registers 4

    .line 47
    new-instance v0, Lorg/eclipse/jgit/lib/ConfigLine;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ConfigLine;-><init>()V

    .line 48
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    iput-object v1, v0, Lorg/eclipse/jgit/lib/ConfigLine;->prefix:Ljava/lang/String;

    .line 49
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    iput-object v1, v0, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    .line 50
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    iput-object v1, v0, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    .line 51
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    iput-object v1, v0, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    .line 52
    iput-object p1, v0, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    .line 53
    iget-object p1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    iput-object p1, v0, Lorg/eclipse/jgit/lib/ConfigLine;->suffix:Ljava/lang/String;

    .line 54
    iget-object p1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->includedFrom:Ljava/lang/String;

    iput-object p1, v0, Lorg/eclipse/jgit/lib/ConfigLine;->includedFrom:Ljava/lang/String;

    return-object v0
.end method

.method match(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/lib/ConfigLine;->eqIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 67
    iget-object p1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/lib/ConfigLine;->eqSameCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method match(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/lib/ConfigLine;->eqIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 61
    iget-object p1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/lib/ConfigLine;->eqSameCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 62
    iget-object p1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    invoke-static {p1, p3}, Lorg/eclipse/jgit/lib/ConfigLine;->eqIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1a

    const/4 p1, 0x1

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 90
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, "<empty>"

    return-object v0

    .line 92
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 93
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    const-string v2, "."

    if-eqz v1, :cond_1d

    .line 94
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    :cond_1d
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    if-eqz v1, :cond_2a

    .line 96
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    :cond_2a
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    if-eqz v1, :cond_39

    const-string v1, "="

    .line 98
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    :cond_39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
