###### Class org.apache.tools.ant.taskdefs.Filter (org.apache.tools.ant.taskdefs.Filter)
.class public Lorg/apache/tools/ant/taskdefs/Filter;
.super Lorg/apache/tools/ant/Task;
.source "Filter.java"


# instance fields
.field private filtersFile:Ljava/io/File;

.field private token:Ljava/lang/String;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Filter;->filtersFile:Ljava/io/File;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Filter;->token:Ljava/lang/String;

    if-nez v3, :cond_10

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Filter;->value:Ljava/lang/String;

    if-nez v3, :cond_10

    move v3, v1

    goto :goto_11

    :cond_10
    move v3, v2

    :goto_11
    if-nez v0, :cond_1c

    .line 76
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Filter;->token:Ljava/lang/String;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Filter;->value:Ljava/lang/String;

    if-eqz v0, :cond_1c

    goto :goto_1d

    :cond_1c
    move v1, v2

    :goto_1d
    if-nez v3, :cond_2e

    if-eqz v1, :cond_22

    goto :goto_2e

    .line 80
    :cond_22
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "both token and value parameters, or only a filtersFile parameter is required"

    .line 82
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Filter;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    :cond_2e
    :goto_2e
    if-eqz v1, :cond_3f

    .line 86
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Filter;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getGlobalFilterSet()Lorg/apache/tools/ant/types/FilterSet;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Filter;->token:Ljava/lang/String;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Filter;->value:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/types/FilterSet;->addFilter(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3f
    if-eqz v3, :cond_44

    .line 90
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Filter;->readFilters()V

    :cond_44
    return-void
.end method

.method protected readFilters()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Reading filters from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Filter;->filtersFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Filter;->log(Ljava/lang/String;I)V

    .line 100
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Filter;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getGlobalFilterSet()Lorg/apache/tools/ant/types/FilterSet;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Filter;->filtersFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/FilterSet;->readFiltersFromFile(Ljava/io/File;)V

    return-void
.end method

.method public setFiltersfile(Ljava/io/File;)V
    .registers 2

    .line 65
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Filter;->filtersFile:Ljava/io/File;

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Filter;->token:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 2

    .line 55
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Filter;->value:Ljava/lang/String;

    return-void
.end method
