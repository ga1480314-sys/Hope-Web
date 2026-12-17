###### Class org.apache.tools.ant.filters.FixCrLfFilter (org.apache.tools.ant.filters.FixCrLfFilter)
.class public final Lorg/apache/tools/ant/filters/FixCrLfFilter;
.super Lorg/apache/tools/ant/filters/BaseParamFilterReader;
.source "FixCrLfFilter.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;,
        Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;,
        Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;,
        Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;,
        Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;,
        Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;,
        Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;,
        Lorg/apache/tools/ant/filters/FixCrLfFilter$AddEofFilter;,
        Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;
    }
.end annotation


# static fields
.field private static final CTRLZ:C = '\u001a'

.field private static final DEFAULT_TAB_LENGTH:I = 0x8

.field private static final MAX_TAB_LENGTH:I = 0x50

.field private static final MIN_TAB_LENGTH:I = 0x2


# instance fields
.field private ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

.field private eol:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

.field private fixlast:Z

.field private initialized:Z

.field private javafiles:Z

.field private tabLength:I

.field private tabs:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 98
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>()V

    const/16 v0, 0x8

    .line 78
    iput v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabLength:I

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->javafiles:Z

    const/4 v1, 0x1

    .line 88
    iput-boolean v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->fixlast:Z

    .line 90
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->initialized:Z

    .line 116
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$000()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabs:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    const-string v0, "mac"

    .line 117
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    const-string v0, "unix"

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 118
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$100()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    .line 119
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$200()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEol(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)V

    goto :goto_56

    :cond_33
    const-string v0, "dos"

    .line 120
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 121
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$000()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    .line 122
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$300()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEol(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)V

    goto :goto_56

    .line 124
    :cond_49
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$100()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    .line 125
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$400()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEol(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)V

    :goto_56
    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>(Ljava/io/Reader;)V

    const/16 p1, 0x8

    .line 78
    iput p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabLength:I

    const/4 p1, 0x0

    .line 86
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->javafiles:Z

    const/4 v0, 0x1

    .line 88
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->fixlast:Z

    .line 90
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->initialized:Z

    .line 116
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$000()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabs:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    const-string p1, "mac"

    .line 117
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_33

    const-string p1, "unix"

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_33

    .line 118
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$100()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    .line 119
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$200()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEol(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)V

    goto :goto_56

    :cond_33
    const-string p1, "dos"

    .line 120
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_49

    .line 121
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$000()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    .line 122
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$300()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEol(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)V

    goto :goto_56

    .line 124
    :cond_49
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$100()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    .line 125
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$400()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEol(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)V

    :goto_56
    return-void
.end method

.method private static calculateEolString(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)Ljava/lang/String;
    .registers 2

    .line 242
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$700()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    if-eq p0, v0, :cond_20

    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$200()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    if-ne p0, v0, :cond_d

    goto :goto_20

    .line 245
    :cond_d
    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$800()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    if-eq p0, v0, :cond_1d

    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$300()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    if-ne p0, v0, :cond_1a

    goto :goto_1d

    :cond_1a
    const-string p0, "\n"

    return-object p0

    :cond_1d
    :goto_1d
    const-string p0, "\r\n"

    return-object p0

    :cond_20
    :goto_20
    const-string p0, "\r"

    return-object p0
.end method

.method private initInternalFilters()V
    .registers 5

    .line 260
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$100()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v1

    if-ne v0, v1, :cond_10

    new-instance v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;-><init>(Ljava/io/Reader;)V

    goto :goto_12

    :cond_10
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    :goto_12
    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    .line 265
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->eol:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$900()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v1

    if-eq v0, v1, :cond_2f

    .line 266
    new-instance v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    iget-object v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->eol:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-static {v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->calculateEolString(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getFixlast()Z

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;-><init>(Ljava/io/Reader;Ljava/lang/String;Z)V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    .line 269
    :cond_2f
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabs:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$000()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v1

    if-eq v0, v1, :cond_67

    .line 272
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getJavafiles()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 273
    new-instance v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    .line 276
    :cond_46
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabs:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$1000()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v1

    if-ne v0, v1, :cond_5a

    new-instance v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getTablength()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;-><init>(Ljava/io/Reader;I)V

    goto :goto_65

    .line 277
    :cond_5a
    new-instance v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getTablength()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;-><init>(Ljava/io/Reader;I)V

    :goto_65
    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    .line 280
    :cond_67
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-static {}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$1000()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v1

    if-ne v0, v1, :cond_77

    new-instance v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddEofFilter;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddEofFilter;-><init>(Ljava/io/Reader;)V

    goto :goto_79

    :cond_77
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    :goto_79
    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    const/4 v0, 0x1

    .line 281
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->initialized:Z

    return-void
.end method


# virtual methods
.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 3

    .line 141
    :try_start_0
    new-instance v0, Lorg/apache/tools/ant/filters/FixCrLfFilter;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;-><init>(Ljava/io/Reader;)V

    .line 143
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getJavafiles()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setJavafiles(Z)V

    .line 144
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getEol()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEol(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)V

    .line 145
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getTab()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setTab(Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;)V

    .line 146
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getTablength()I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setTablength(I)V

    .line 147
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getEof()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setEof(Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;)V

    .line 148
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->getFixlast()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->setFixlast(Z)V

    .line 149
    invoke-direct {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->initInternalFilters()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_32} :catch_33

    return-object v0

    :catch_33
    move-exception p1

    .line 153
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getEof()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
    .registers 2

    .line 170
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$500(Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    return-object v0
.end method

.method public getEol()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 2

    .line 187
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->eol:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->access$600(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    return-object v0
.end method

.method public getFixlast()Z
    .registers 2

    .line 196
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->fixlast:Z

    return v0
.end method

.method public getJavafiles()Z
    .registers 2

    .line 211
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->javafiles:Z

    return v0
.end method

.method public getTab()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
    .registers 2

    .line 228
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabs:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->access$500(Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    return-object v0
.end method

.method public getTablength()I
    .registers 2

    .line 237
    iget v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabLength:I

    return v0
.end method

.method public declared-synchronized read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 295
    :try_start_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->initialized:Z

    if-nez v0, :cond_8

    .line 296
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter;->initInternalFilters()V

    .line 298
    :cond_8
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    monitor-exit p0

    return v0

    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setEof(Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;)V
    .registers 2

    .line 313
    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->resolve()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->ctrlz:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    return-void
.end method

.method public setEol(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)V
    .registers 2

    .line 329
    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->resolve()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->eol:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    return-void
.end method

.method public setFixlast(Z)V
    .registers 2

    .line 339
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->fixlast:Z

    return-void
.end method

.method public setJavafiles(Z)V
    .registers 2

    .line 353
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->javafiles:Z

    return-void
.end method

.method public setTab(Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;)V
    .registers 2

    .line 369
    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->resolve()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabs:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    return-void
.end method

.method public setTablength(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    if-lt p1, v0, :cond_a

    const/16 v0, 0x50

    if-gt p1, v0, :cond_a

    .line 387
    iput p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter;->tabLength:I

    return-void

    .line 383
    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string v0, "tablength must be between 2 and 80"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.apache.tools.ant.filters.FixCrLfFilter.AddAsisRemove (org.apache.tools.ant.filters.FixCrLfFilter$AddAsisRemove)
.class public Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "FixCrLfFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/FixCrLfFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddAsisRemove"
.end annotation


# static fields
.field private static final ADD:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

.field private static final ASIS:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

.field private static final REMOVE:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "asis"

    .line 869
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->ASIS:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    const-string v0, "add"

    .line 871
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->ADD:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    const-string v0, "remove"

    .line 873
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->REMOVE:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 868
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
    .registers 1

    .line 868
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->ASIS:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    return-object v0
.end method

.method static synthetic access$100()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
    .registers 1

    .line 868
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->REMOVE:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    return-object v0
.end method

.method static synthetic access$1000()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
    .registers 1

    .line 868
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->ADD:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    return-object v0
.end method

.method static synthetic access$500(Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
    .registers 1

    .line 868
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->newInstance()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object p0

    return-object p0
.end method

.method private newInstance()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
    .registers 2

    .line 913
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    move-result-object v0

    return-object v0
.end method

.method public static newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
    .registers 2

    .line 922
    new-instance v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-direct {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;-><init>()V

    .line 923
    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->setValue(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 886
    instance-of v0, p1, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    if-eqz v0, :cond_12

    .line 887
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->getIndex()I

    move-result v0

    check-cast p1, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->getIndex()I

    move-result p1

    if-ne v0, p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method public getValues()[Ljava/lang/String;
    .registers 4

    const-string v0, "asis"

    const-string v1, "remove"

    const-string v2, "add"

    .line 877
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 895
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->getIndex()I

    move-result v0

    return v0
.end method

.method resolve()Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 899
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->ASIS:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-object v0

    .line 902
    :cond_9
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->ADD:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    return-object v0

    .line 905
    :cond_12
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->REMOVE:Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddAsisRemove;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    return-object v0

    .line 908
    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No replacement for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class org.apache.tools.ant.filters.FixCrLfFilter.AddEofFilter (org.apache.tools.ant.filters.FixCrLfFilter$AddEofFilter)
.class Lorg/apache/tools/ant/filters/FixCrLfFilter$AddEofFilter;
.super Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;
.source "FixCrLfFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/FixCrLfFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AddEofFilter"
.end annotation


# instance fields
.field private lastChar:I


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .registers 2

    .line 704
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;-><init>(Ljava/io/Reader;)V

    const/4 p1, -0x1

    .line 701
    iput p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddEofFilter;->lastChar:I

    return-void
.end method


# virtual methods
.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 708
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_10

    .line 712
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddEofFilter;->lastChar:I

    const/16 v2, 0x1a

    if-eq v1, v2, :cond_12

    .line 713
    iput v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddEofFilter;->lastChar:I

    return v2

    .line 717
    :cond_10
    iput v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddEofFilter;->lastChar:I

    :cond_12
    return v0
.end method

###### Class org.apache.tools.ant.filters.FixCrLfFilter.AddTabFilter (org.apache.tools.ant.filters.FixCrLfFilter$AddTabFilter)
.class Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;
.super Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;
.source "FixCrLfFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/FixCrLfFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AddTabFilter"
.end annotation


# instance fields
.field private columnNumber:I

.field private tabLength:I


# direct methods
.method public constructor <init>(Ljava/io/Reader;I)V
    .registers 3

    .line 756
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;-><init>(Ljava/io/Reader;)V

    const/4 p1, 0x0

    .line 751
    iput p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    .line 757
    iput p2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->tabLength:I

    return-void
.end method


# virtual methods
.method public read()I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 761
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v0

    const/16 v1, 0x9

    const/4 v2, 0x1

    if-eq v0, v1, :cond_91

    const/16 v3, 0xa

    const/4 v4, 0x0

    if-eq v0, v3, :cond_8e

    const/16 v3, 0xd

    if-eq v0, v3, :cond_8e

    const/16 v3, 0x20

    if-eq v0, v3, :cond_1d

    .line 822
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    add-int/2addr v1, v2

    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    goto/16 :goto_9b

    .line 769
    :cond_1d
    iget v5, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    add-int/2addr v5, v2

    iput v5, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    .line 770
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->editsBlocked()Z

    move-result v5

    if-nez v5, :cond_9b

    .line 771
    iget v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    iget v5, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->tabLength:I

    add-int/2addr v0, v5

    sub-int/2addr v0, v2

    div-int/2addr v0, v5

    mul-int/2addr v0, v5

    move v6, v2

    move v5, v4

    .line 775
    :goto_32
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_59

    if-eq v7, v1, :cond_50

    if-eq v7, v3, :cond_41

    .line 793
    invoke-virtual {p0, v7}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->push(I)V

    goto :goto_59

    .line 778
    :cond_41
    iget v7, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    add-int/2addr v7, v2

    iput v7, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    if-ne v7, v0, :cond_4d

    add-int/lit8 v5, v5, 0x1

    .line 781
    iget v6, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->tabLength:I

    goto :goto_56

    :cond_4d
    add-int/lit8 v6, v6, 0x1

    goto :goto_32

    .line 787
    :cond_50
    iput v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    add-int/lit8 v5, v5, 0x1

    .line 790
    iget v6, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->tabLength:I

    :goto_56
    add-int/2addr v0, v6

    move v6, v4

    goto :goto_32

    :cond_59
    :goto_59
    add-int/lit8 v0, v6, -0x1

    if-lez v6, :cond_67

    .line 798
    invoke-virtual {p0, v3}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->push(C)V

    .line 799
    iget v4, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    sub-int/2addr v4, v2

    iput v4, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    move v6, v0

    goto :goto_59

    :cond_67
    :goto_67
    add-int/lit8 v0, v5, -0x1

    if-lez v5, :cond_77

    .line 802
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->push(C)V

    .line 803
    iget v4, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    iget v5, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->tabLength:I

    sub-int/2addr v4, v5

    iput v4, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    move v5, v0

    goto :goto_67

    .line 805
    :cond_77
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v0

    if-eq v0, v1, :cond_86

    if-eq v0, v3, :cond_80

    goto :goto_9b

    .line 808
    :cond_80
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    add-int/2addr v1, v2

    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    goto :goto_9b

    .line 811
    :cond_86
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    iget v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->tabLength:I

    add-int/2addr v1, v2

    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    goto :goto_9b

    .line 766
    :cond_8e
    iput v4, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    goto :goto_9b

    .line 819
    :cond_91
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    iget v3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->tabLength:I

    add-int/2addr v1, v3

    sub-int/2addr v1, v2

    div-int/2addr v1, v3

    mul-int/2addr v1, v3

    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$AddTabFilter;->columnNumber:I

    :cond_9b
    :goto_9b
    return v0
.end method

###### Class org.apache.tools.ant.filters.FixCrLfFilter.CrLf (org.apache.tools.ant.filters.FixCrLfFilter$CrLf)
.class public Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "FixCrLfFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/FixCrLfFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CrLf"
.end annotation


# static fields
.field private static final ASIS:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

.field private static final CR:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

.field private static final CRLF:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

.field private static final DOS:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

.field private static final LF:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

.field private static final MAC:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

.field private static final UNIX:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "asis"

    .line 932
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->ASIS:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    const-string v0, "cr"

    .line 934
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->CR:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    const-string v0, "crlf"

    .line 936
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->CRLF:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    const-string v0, "dos"

    .line 938
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->DOS:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    const-string v0, "lf"

    .line 940
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->LF:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    const-string v0, "mac"

    .line 942
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->MAC:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    const-string v0, "unix"

    .line 944
    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->UNIX:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 931
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method

.method static synthetic access$200()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 1

    .line 931
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->MAC:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    return-object v0
.end method

.method static synthetic access$300()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 1

    .line 931
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->DOS:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    return-object v0
.end method

.method static synthetic access$400()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 1

    .line 931
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->UNIX:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    return-object v0
.end method

.method static synthetic access$600(Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 1

    .line 931
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 1

    .line 931
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->CR:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    return-object v0
.end method

.method static synthetic access$800()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 1

    .line 931
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->CRLF:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    return-object v0
.end method

.method static synthetic access$900()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 1

    .line 931
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->ASIS:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    return-object v0
.end method

.method private newInstance()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 2

    .line 989
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    move-result-object v0

    return-object v0
.end method

.method public static newInstance(Ljava/lang/String;)Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 2

    .line 998
    new-instance v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-direct {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;-><init>()V

    .line 999
    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->setValue(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 960
    instance-of v0, p1, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->getIndex()I

    move-result v0

    check-cast p1, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->getIndex()I

    move-result p1

    if-ne v0, p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method public getValues()[Ljava/lang/String;
    .registers 8

    const-string v0, "asis"

    const-string v1, "cr"

    const-string v2, "lf"

    const-string v3, "crlf"

    const-string v4, "mac"

    const-string v5, "unix"

    const-string v6, "dos"

    .line 951
    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 968
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->getIndex()I

    move-result v0

    return v0
.end method

.method resolve()Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;
    .registers 4

    .line 972
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->ASIS:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-object v0

    .line 975
    :cond_9
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->CR:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_51

    sget-object v1, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->MAC:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_51

    .line 978
    :cond_1a
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->CRLF:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_51

    sget-object v1, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->DOS:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    goto :goto_51

    .line 981
    :cond_2b
    sget-object v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->LF:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_51

    sget-object v1, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->UNIX:Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$CrLf;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    goto :goto_51

    .line 984
    :cond_3c
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No replacement for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_51
    :goto_51
    return-object v0
.end method

###### Class org.apache.tools.ant.filters.FixCrLfFilter.MaskJavaTabLiteralsFilter (org.apache.tools.ant.filters.FixCrLfFilter$MaskJavaTabLiteralsFilter)
.class Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;
.super Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;
.source "FixCrLfFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/FixCrLfFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MaskJavaTabLiteralsFilter"
.end annotation


# static fields
.field private static final IN_CHAR_CONST:I = 0x2

.field private static final IN_MULTI_COMMENT:I = 0x5

.field private static final IN_SINGLE_COMMENT:I = 0x4

.field private static final IN_STR_CONST:I = 0x3

.field private static final JAVA:I = 0x1

.field private static final TRANS_FROM_MULTI:I = 0x8

.field private static final TRANS_TO_COMMENT:I = 0x6


# instance fields
.field private editsBlocked:Z

.field private state:I


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .registers 2

    .line 511
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;-><init>(Ljava/io/Reader;)V

    const/4 p1, 0x0

    .line 492
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->editsBlocked:Z

    const/4 p1, 0x1

    .line 512
    iput p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    return-void
.end method


# virtual methods
.method public editsBlocked()Z
    .registers 2

    .line 516
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->editsBlocked:Z

    if-nez v0, :cond_d

    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->editsBlocked()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method

.method public read()I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 520
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v0

    .line 522
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eq v1, v4, :cond_10

    if-ne v1, v2, :cond_e

    goto :goto_10

    :cond_e
    const/4 v5, 0x0

    goto :goto_11

    :cond_10
    :goto_10
    move v5, v3

    :goto_11
    iput-boolean v5, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->editsBlocked:Z

    const/16 v5, 0x2a

    const/16 v6, 0x2f

    const/16 v7, 0x27

    const/16 v8, 0x22

    packed-switch v1, :pswitch_data_70

    :pswitch_1e
    goto/16 :goto_6f

    :pswitch_20
    if-eq v0, v6, :cond_23

    goto :goto_6f

    .line 603
    :cond_23
    iput v3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    :pswitch_26
    if-eq v0, v8, :cond_3c

    if-eq v0, v7, :cond_39

    if-eq v0, v5, :cond_35

    if-eq v0, v6, :cond_31

    .line 596
    iput v3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    :cond_31
    const/4 v1, 0x4

    .line 587
    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    :cond_35
    const/4 v1, 0x5

    .line 584
    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    .line 590
    :cond_39
    iput v4, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    .line 593
    :cond_3c
    iput v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    :pswitch_3f
    if-eq v0, v5, :cond_42

    goto :goto_6f

    :cond_42
    const/16 v1, 0x8

    .line 574
    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    :pswitch_47
    const/16 v1, 0xa

    if-eq v0, v1, :cond_50

    const/16 v1, 0xd

    if-eq v0, v1, :cond_50

    goto :goto_6f

    .line 564
    :cond_50
    iput v3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    :pswitch_53
    if-eq v0, v8, :cond_56

    goto :goto_6f

    .line 553
    :cond_56
    iput v3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    :pswitch_59
    if-eq v0, v7, :cond_5c

    goto :goto_6f

    .line 544
    :cond_5c
    iput v3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    :pswitch_5f
    if-eq v0, v8, :cond_6d

    if-eq v0, v7, :cond_6a

    if-eq v0, v6, :cond_66

    goto :goto_6f

    :cond_66
    const/4 v1, 0x6

    .line 535
    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    .line 529
    :cond_6a
    iput v4, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    goto :goto_6f

    .line 532
    :cond_6d
    iput v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$MaskJavaTabLiteralsFilter;->state:I

    :goto_6f
    return v0

    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_5f
        :pswitch_59
        :pswitch_53
        :pswitch_47
        :pswitch_3f
        :pswitch_26
        :pswitch_1e
        :pswitch_20
    .end packed-switch
.end method

###### Class org.apache.tools.ant.filters.FixCrLfFilter.NormalizeEolFilter (org.apache.tools.ant.filters.FixCrLfFilter$NormalizeEolFilter)
.class Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;
.super Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;
.source "FixCrLfFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/FixCrLfFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NormalizeEolFilter"
.end annotation


# instance fields
.field private eol:[C

.field private fixLast:Z

.field private normalizedEOL:I

.field private previousWasEOL:Z


# direct methods
.method public constructor <init>(Ljava/io/Reader;Ljava/lang/String;Z)V
    .registers 4

    .line 626
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;-><init>(Ljava/io/Reader;)V

    const/4 p1, 0x0

    .line 621
    iput p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->normalizedEOL:I

    const/4 p1, 0x0

    .line 623
    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->eol:[C

    .line 627
    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->eol:[C

    .line 628
    iput-boolean p3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->fixLast:Z

    return-void
.end method


# virtual methods
.method public read()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 632
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v0

    .line 634
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->normalizedEOL:I

    const/4 v2, 0x1

    if-nez v1, :cond_82

    const/4 v1, -0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_55

    const/16 v4, 0xa

    if-eq v0, v4, :cond_52

    const/16 v5, 0xd

    if-eq v0, v5, :cond_32

    const/16 v4, 0x1a

    if-eq v0, v4, :cond_1a

    goto :goto_2f

    .line 639
    :cond_1a
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v4

    if-ne v4, v1, :cond_2c

    .line 642
    iget-boolean v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->fixLast:Z

    if-eqz v1, :cond_5f

    iget-boolean v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->previousWasEOL:Z

    if-nez v1, :cond_5f

    .line 644
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->push(I)V

    goto :goto_5d

    .line 647
    :cond_2c
    invoke-virtual {p0, v4}, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->push(I)V

    :goto_2f
    move v1, v3

    :goto_30
    move v4, v1

    goto :goto_61

    .line 662
    :cond_32
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v1

    .line 663
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v6

    if-ne v1, v5, :cond_3f

    if-ne v6, v4, :cond_3f

    goto :goto_52

    :cond_3f
    if-ne v1, v5, :cond_46

    .line 671
    invoke-virtual {p0, v6}, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->push(I)V

    const/4 v1, 0x2

    goto :goto_53

    :cond_46
    if-ne v1, v4, :cond_4c

    .line 674
    invoke-virtual {p0, v6}, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->push(I)V

    goto :goto_52

    .line 677
    :cond_4c
    invoke-virtual {p0, v6}, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->push(I)V

    .line 678
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->push(I)V

    :cond_52
    :goto_52
    move v1, v2

    :goto_53
    move v4, v3

    goto :goto_61

    .line 652
    :cond_55
    iget-boolean v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->fixLast:Z

    if-eqz v1, :cond_5f

    iget-boolean v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->previousWasEOL:Z

    if-nez v1, :cond_5f

    :goto_5d
    move v1, v2

    goto :goto_30

    :cond_5f
    move v4, v2

    move v1, v3

    :goto_61
    if-lez v1, :cond_7d

    :goto_63
    add-int/lit8 v0, v1, -0x1

    if-lez v1, :cond_76

    .line 685
    iget-object v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->eol:[C

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->push([C)V

    .line 686
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->normalizedEOL:I

    iget-object v3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->eol:[C

    array-length v3, v3

    add-int/2addr v1, v3

    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->normalizedEOL:I

    move v1, v0

    goto :goto_63

    .line 688
    :cond_76
    iput-boolean v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->previousWasEOL:Z

    .line 689
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->read()I

    move-result v0

    goto :goto_85

    :cond_7d
    if-nez v4, :cond_85

    .line 691
    iput-boolean v3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->previousWasEOL:Z

    goto :goto_85

    :cond_82
    sub-int/2addr v1, v2

    .line 694
    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$NormalizeEolFilter;->normalizedEOL:I

    :cond_85
    :goto_85
    return v0
.end method

###### Class org.apache.tools.ant.filters.FixCrLfFilter.RemoveEofFilter (org.apache.tools.ant.filters.FixCrLfFilter$RemoveEofFilter)
.class Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;
.super Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;
.source "FixCrLfFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/FixCrLfFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RemoveEofFilter"
.end annotation


# instance fields
.field private lookAhead:I


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .registers 3

    .line 727
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;-><init>(Ljava/io/Reader;)V

    const/4 v0, -0x1

    .line 724
    iput v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;->lookAhead:I

    .line 730
    :try_start_6
    invoke-virtual {p1}, Ljava/io/Reader;->read()I

    move-result p1

    iput p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;->lookAhead:I
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_c} :catch_d

    goto :goto_f

    .line 732
    :catch_d
    iput v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;->lookAhead:I

    :goto_f
    return-void
.end method


# virtual methods
.method public read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 737
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_e

    .line 740
    iget v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;->lookAhead:I

    const/16 v3, 0x1a

    if-ne v2, v3, :cond_e

    return v1

    .line 744
    :cond_e
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;->lookAhead:I

    .line 745
    iput v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveEofFilter;->lookAhead:I

    return v1
.end method

###### Class org.apache.tools.ant.filters.FixCrLfFilter.RemoveTabFilter (org.apache.tools.ant.filters.FixCrLfFilter$RemoveTabFilter)
.class Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;
.super Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;
.source "FixCrLfFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/FixCrLfFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RemoveTabFilter"
.end annotation


# instance fields
.field private columnNumber:I

.field private tabLength:I


# direct methods
.method public constructor <init>(Ljava/io/Reader;I)V
    .registers 3

    .line 834
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;-><init>(Ljava/io/Reader;)V

    const/4 p1, 0x0

    .line 829
    iput p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->columnNumber:I

    .line 836
    iput p2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->tabLength:I

    return-void
.end method


# virtual methods
.method public read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 840
    invoke-super {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v0

    const/16 v1, 0x9

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1b

    const/16 v1, 0xa

    if-eq v0, v1, :cond_17

    const/16 v1, 0xd

    if-eq v0, v1, :cond_17

    .line 859
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->columnNumber:I

    add-int/2addr v1, v2

    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->columnNumber:I

    goto :goto_36

    :cond_17
    const/4 v1, 0x0

    .line 845
    iput v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->columnNumber:I

    goto :goto_36

    .line 848
    :cond_1b
    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->tabLength:I

    iget v3, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->columnNumber:I

    rem-int/2addr v3, v1

    sub-int/2addr v1, v3

    .line 850
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->editsBlocked()Z

    move-result v3

    if-nez v3, :cond_31

    :goto_27
    const/16 v0, 0x20

    if-le v1, v2, :cond_31

    .line 852
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->push(C)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_27

    .line 856
    :cond_31
    iget v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->columnNumber:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$RemoveTabFilter;->columnNumber:I

    :goto_36
    return v0
.end method

###### Class org.apache.tools.ant.filters.FixCrLfFilter.SimpleFilterReader (org.apache.tools.ant.filters.FixCrLfFilter$SimpleFilterReader)
.class Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;
.super Ljava/io/Reader;
.source "FixCrLfFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/FixCrLfFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SimpleFilterReader"
.end annotation


# static fields
.field private static final PREEMPT_BUFFER_LENGTH:I = 0x10


# instance fields
.field private in:Ljava/io/Reader;

.field private preempt:[I

.field private preemptIndex:I


# direct methods
.method public constructor <init>(Ljava/io/Reader;)V
    .registers 3

    .line 408
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [I

    .line 404
    iput-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preempt:[I

    const/4 v0, 0x0

    .line 406
    iput v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preemptIndex:I

    .line 409
    iput-object p1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->in:Ljava/io/Reader;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 450
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    return-void
.end method

.method public editsBlocked()Z
    .registers 3

    .line 442
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->in:Ljava/io/Reader;

    instance-of v1, v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;

    if-eqz v1, :cond_10

    check-cast v0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;

    invoke-virtual {v0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->editsBlocked()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public mark(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 466
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1}, Ljava/io/Reader;->mark(I)V

    return-void
.end method

.method public markSupported()Z
    .registers 2

    .line 458
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->markSupported()Z

    move-result v0

    return v0
.end method

.method public push(C)V
    .registers 2

    .line 413
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->push(I)V

    return-void
.end method

.method public push(I)V
    .registers 6

    .line 418
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preempt:[I

    iget v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preemptIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preemptIndex:I

    aput p1, v0, v1
    :try_end_a
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_a} :catch_b

    goto :goto_1c

    .line 420
    :catch_b
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preempt:[I

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [I

    .line 421
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 422
    iput-object v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preempt:[I

    .line 423
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->push(I)V

    :goto_1c
    return-void
.end method

.method public push([C)V
    .registers 4

    const/4 v0, 0x0

    .line 434
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->push([CII)V

    return-void
.end method

.method public push([CII)V
    .registers 5

    add-int/2addr p3, p2

    add-int/lit8 p3, p3, -0x1

    :goto_3
    if-lt p3, p2, :cond_e

    add-int/lit8 v0, p3, -0x1

    .line 429
    aget-char p3, p1, p3

    invoke-virtual {p0, p3}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->push(C)V

    move p3, v0

    goto :goto_3

    :cond_e
    return-void
.end method

.method public read()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 446
    iget v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preemptIndex:I

    if-lez v0, :cond_d

    iget-object v1, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preempt:[I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->preemptIndex:I

    aget v0, v1, v0

    goto :goto_13

    :cond_d
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    :goto_13
    return v0
.end method

.method public read([C)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 474
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read([CII)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    add-int/lit8 v2, p3, -0x1

    const/4 v3, -0x1

    if-lez p3, :cond_17

    .line 482
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->read()I

    move-result v1

    if-eq v1, v3, :cond_17

    add-int/lit8 p3, p2, 0x1

    int-to-char v3, v1

    .line 483
    aput-char v3, p1, p2

    add-int/lit8 v0, v0, 0x1

    move p2, p3

    move p3, v2

    goto :goto_2

    :cond_17
    if-nez v0, :cond_1c

    if-ne v1, v3, :cond_1c

    move v0, v3

    :cond_1c
    return v0
.end method

.method public ready()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 462
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->ready()Z

    move-result v0

    return v0
.end method

.method public reset()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 454
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->reset()V

    return-void
.end method

.method public skip(J)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 470
    iget-object v0, p0, Lorg/apache/tools/ant/filters/FixCrLfFilter$SimpleFilterReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2}, Ljava/io/Reader;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method
