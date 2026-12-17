###### Class org.apache.tools.ant.filters.ExpandProperties (org.apache.tools.ant.filters.ExpandProperties)
.class public final Lorg/apache/tools/ant/filters/ExpandProperties;
.super Lorg/apache/tools/ant/filters/BaseFilterReader;
.source "ExpandProperties.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# static fields
.field private static final EOF:I = -0x1


# instance fields
.field private buffer:[C

.field private index:I

.field private propertySet:Lorg/apache/tools/ant/types/PropertySet;


# direct methods
.method public static synthetic $r8$lambda$K40WPnDgx1ISJ8GpCuRVeRVFHHk(Ljava/util/Properties;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseFilterReader;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .registers 2

    .line 65
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseFilterReader;-><init>(Ljava/io/Reader;)V

    return-void
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/PropertySet;)V
    .registers 3

    .line 73
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->propertySet:Lorg/apache/tools/ant/types/PropertySet;

    if-nez v0, :cond_7

    .line 76
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->propertySet:Lorg/apache/tools/ant/types/PropertySet;

    return-void

    .line 74
    :cond_7
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "expandproperties filter accepts only one propertyset"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 3

    .line 129
    new-instance v0, Lorg/apache/tools/ant/filters/ExpandProperties;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/ExpandProperties;-><init>(Ljava/io/Reader;)V

    .line 130
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ExpandProperties;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/ExpandProperties;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 131
    iget-object p1, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->propertySet:Lorg/apache/tools/ant/types/PropertySet;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/ExpandProperties;->add(Lorg/apache/tools/ant/types/PropertySet;)V

    return-object v0
.end method

.method public read()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    iget v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->index:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_58

    .line 93
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->buffer:[C

    if-nez v0, :cond_48

    .line 94
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ExpandProperties;->readFully()Ljava/lang/String;

    move-result-object v0

    .line 95
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ExpandProperties;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    .line 97
    iget-object v3, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->propertySet:Lorg/apache/tools/ant/types/PropertySet;

    if-nez v3, :cond_1a

    .line 98
    invoke-static {v2}, Lorg/apache/tools/ant/PropertyHelper;->getPropertyHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/PropertyHelper;

    move-result-object v3

    goto :goto_27

    .line 100
    :cond_1a
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/PropertySet;->getProperties()Ljava/util/Properties;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lorg/apache/tools/ant/filters/ExpandProperties$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lorg/apache/tools/ant/filters/ExpandProperties$$ExternalSyntheticLambda0;-><init>(Ljava/util/Properties;)V

    move-object v3, v4

    .line 102
    :goto_27
    new-instance v4, Lorg/apache/tools/ant/property/ParseProperties;

    .line 103
    invoke-static {v2}, Lorg/apache/tools/ant/PropertyHelper;->getPropertyHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/PropertyHelper;

    move-result-object v5

    .line 104
    invoke-virtual {v5}, Lorg/apache/tools/ant/PropertyHelper;->getExpanders()Ljava/util/Collection;

    move-result-object v5

    invoke-direct {v4, v2, v5, v3}, Lorg/apache/tools/ant/property/ParseProperties;-><init>(Lorg/apache/tools/ant/Project;Ljava/util/Collection;Lorg/apache/tools/ant/property/GetProperty;)V

    .line 106
    invoke-virtual {v4, v0}, Lorg/apache/tools/ant/property/ParseProperties;->parseProperties(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3e

    const/4 v0, 0x0

    new-array v0, v0, [C

    goto :goto_46

    .line 108
    :cond_3e
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    :goto_46
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->buffer:[C

    .line 110
    :cond_48
    iget v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->index:I

    iget-object v2, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->buffer:[C

    array-length v3, v2

    if-ge v0, v3, :cond_56

    add-int/lit8 v1, v0, 0x1

    .line 111
    iput v1, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->index:I

    aget-char v0, v2, v0

    return v0

    .line 113
    :cond_56
    iput v1, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->index:I

    :cond_58
    return v1
.end method

###### Class org.apache.tools.ant.filters.ExpandProperties$$ExternalSyntheticLambda0 (org.apache.tools.ant.filters.ExpandProperties$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/filters/ExpandProperties$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/tools/ant/property/GetProperty;


# instance fields
.field public final synthetic f$0:Ljava/util/Properties;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Properties;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/ExpandProperties$$ExternalSyntheticLambda0;->f$0:Ljava/util/Properties;

    return-void
.end method


# virtual methods
.method public final getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties$$ExternalSyntheticLambda0;->f$0:Ljava/util/Properties;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/filters/ExpandProperties;->$r8$lambda$K40WPnDgx1ISJ8GpCuRVeRVFHHk(Ljava/util/Properties;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
