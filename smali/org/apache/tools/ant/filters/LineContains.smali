###### Class org.apache.tools.ant.filters.LineContains (org.apache.tools.ant.filters.LineContains)
.class public final Lorg/apache/tools/ant/filters/LineContains;
.super Lorg/apache/tools/ant/filters/BaseParamFilterReader;
.source "LineContains.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/filters/LineContains$Contains;
    }
.end annotation


# static fields
.field private static final CONTAINS_KEY:Ljava/lang/String; = "contains"

.field private static final NEGATE_KEY:Ljava/lang/String; = "negate"


# instance fields
.field private contains:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private line:Ljava/lang/String;

.field private matchAny:Z

.field private negate:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 91
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>()V

    .line 72
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 79
    iput-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/LineContains;->negate:Z

    .line 83
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/LineContains;->matchAny:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .registers 2

    .line 101
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>(Ljava/io/Reader;)V

    .line 72
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    const/4 p1, 0x0

    .line 79
    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    const/4 p1, 0x0

    .line 81
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/LineContains;->negate:Z

    .line 83
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/LineContains;->matchAny:Z

    return-void
.end method

.method private getContains()Ljava/util/Vector;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 236
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    return-object v0
.end method

.method private initialize()V
    .registers 7

    .line 261
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->getParameters()[Lorg/apache/tools/ant/types/Parameter;

    move-result-object v0

    if-eqz v0, :cond_3c

    .line 263
    array-length v1, v0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_3c

    aget-object v3, v0, v2

    const-string v4, "contains"

    .line 264
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    .line 265
    iget-object v4, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_39

    :cond_22
    const-string v4, "negate"

    .line 266
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    .line 267
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/filters/LineContains;->setNegate(Z)V

    :cond_39
    :goto_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_3c
    return-void
.end method

.method private setContains(Ljava/util/Vector;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 223
    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addConfiguredContains(Lorg/apache/tools/ant/filters/LineContains$Contains;)V
    .registers 3

    .line 171
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/LineContains$Contains;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 3

    .line 250
    new-instance v0, Lorg/apache/tools/ant/filters/LineContains;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/LineContains;-><init>(Ljava/io/Reader;)V

    .line 251
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/LineContains;->getContains()Ljava/util/Vector;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/LineContains;->setContains(Ljava/util/Vector;)V

    .line 252
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->isNegated()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/LineContains;->setNegate(Z)V

    .line 253
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->isMatchAny()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/LineContains;->setMatchAny(Z)V

    return-object v0
.end method

.method public isMatchAny()Z
    .registers 2

    .line 212
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/LineContains;->matchAny:Z

    return v0
.end method

.method public isNegated()Z
    .registers 2

    .line 187
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/LineContains;->negate:Z

    return v0
.end method

.method public read()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->getInitialized()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_d

    .line 116
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/LineContains;->initialize()V

    .line 117
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/LineContains;->setInitialized(Z)V

    .line 122
    :cond_d
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v0, :cond_2b

    .line 123
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 124
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v1, :cond_22

    const/4 v1, 0x0

    .line 125
    iput-object v1, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    goto :goto_6d

    .line 127
    :cond_22
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    goto :goto_6d

    .line 130
    :cond_2b
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    .line 132
    :cond_31
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->readLine()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    iget-object v3, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    if-eqz v3, :cond_63

    move v4, v1

    move v3, v2

    :goto_3d
    if-ge v3, v0, :cond_5c

    .line 135
    iget-object v4, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 136
    iget-object v5, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_54

    .line 138
    iget-boolean v5, p0, Lorg/apache/tools/ant/filters/LineContains;->matchAny:Z

    if-eqz v5, :cond_5c

    goto :goto_59

    .line 147
    :cond_54
    iget-boolean v5, p0, Lorg/apache/tools/ant/filters/LineContains;->matchAny:Z

    if-eqz v5, :cond_59

    goto :goto_5c

    :cond_59
    :goto_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_3d

    .line 153
    :cond_5c
    :goto_5c
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->isNegated()Z

    move-result v3

    xor-int/2addr v3, v4

    if-eqz v3, :cond_31

    .line 157
    :cond_63
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    if-eqz v0, :cond_6c

    .line 158
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->read()I

    move-result v0

    return v0

    :cond_6c
    const/4 v0, -0x1

    :goto_6d
    return v0
.end method

.method public setMatchAny(Z)V
    .registers 2

    .line 200
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/LineContains;->matchAny:Z

    return-void
.end method

.method public setNegate(Z)V
    .registers 2

    .line 179
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/LineContains;->negate:Z

    return-void
.end method

###### Class org.apache.tools.ant.filters.LineContains.Contains (org.apache.tools.ant.filters.LineContains$Contains)
.class public Lorg/apache/tools/ant/filters/LineContains$Contains;
.super Ljava/lang/Object;
.source "LineContains.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/LineContains;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Contains"
.end annotation


# instance fields
.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getValue()Ljava/lang/String;
    .registers 2

    .line 297
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContains$Contains;->value:Ljava/lang/String;

    return-object v0
.end method

.method public final setValue(Ljava/lang/String;)V
    .registers 2

    .line 288
    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContains$Contains;->value:Ljava/lang/String;

    return-void
.end method
