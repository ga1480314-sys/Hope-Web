###### Class org.apache.tools.ant.filters.TokenFilter (org.apache.tools.ant.filters.TokenFilter)
.class public Lorg/apache/tools/ant/filters/TokenFilter;
.super Lorg/apache/tools/ant/filters/BaseFilterReader;
.source "TokenFilter.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/filters/TokenFilter$Filter;,
        Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;,
        Lorg/apache/tools/ant/filters/TokenFilter$IgnoreBlank;,
        Lorg/apache/tools/ant/filters/TokenFilter$Trim;,
        Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;,
        Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;,
        Lorg/apache/tools/ant/filters/TokenFilter$ContainsString;,
        Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;,
        Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;,
        Lorg/apache/tools/ant/filters/TokenFilter$StringTokenizer;,
        Lorg/apache/tools/ant/filters/TokenFilter$FileTokenizer;
    }
.end annotation


# instance fields
.field private delimOutput:Ljava/lang/String;

.field private filters:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lorg/apache/tools/ant/filters/TokenFilter$Filter;",
            ">;"
        }
    .end annotation
.end field

.field private line:Ljava/lang/String;

.field private linePos:I

.field private tokenizer:Lorg/apache/tools/ant/util/Tokenizer;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 77
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseFilterReader;-><init>()V

    .line 61
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    .line 65
    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->delimOutput:Ljava/lang/String;

    .line 67
    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    const/4 v0, 0x0

    .line 69
    iput v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->linePos:I

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .registers 2

    .line 87
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseFilterReader;-><init>(Ljava/io/Reader;)V

    .line 61
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    const/4 p1, 0x0

    .line 63
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    .line 65
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->delimOutput:Ljava/lang/String;

    .line 67
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    const/4 p1, 0x0

    .line 69
    iput p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->linePos:I

    return-void
.end method

.method public static convertRegexOptions(Ljava/lang/String;)I
    .registers 1

    .line 706
    invoke-static {p0}, Lorg/apache/tools/ant/util/regexp/RegexpUtil;->asOptions(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static resolveBackSlash(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 691
    invoke-static {p0}, Lorg/apache/tools/ant/util/StringUtils;->resolveBackSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/filters/TokenFilter$Filter;)V
    .registers 3

    .line 270
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public add(Lorg/apache/tools/ant/util/Tokenizer;)V
    .registers 3

    .line 199
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    if-nez v0, :cond_7

    .line 202
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    return-void

    .line 200
    :cond_7
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Only one tokenizer allowed"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addContainsRegex(Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;)V
    .registers 3

    .line 238
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addContainsString(Lorg/apache/tools/ant/filters/TokenFilter$ContainsString;)V
    .registers 3

    .line 222
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addDeleteCharacters(Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;)V
    .registers 3

    .line 262
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addFileTokenizer(Lorg/apache/tools/ant/filters/TokenFilter$FileTokenizer;)V
    .registers 2

    .line 190
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/filters/TokenFilter;->add(Lorg/apache/tools/ant/util/Tokenizer;)V

    return-void
.end method

.method public addIgnoreBlank(Lorg/apache/tools/ant/filters/TokenFilter$IgnoreBlank;)V
    .registers 3

    .line 254
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addLineTokenizer(Lorg/apache/tools/ant/util/LineTokenizer;)V
    .registers 2

    .line 173
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/filters/TokenFilter;->add(Lorg/apache/tools/ant/util/Tokenizer;)V

    return-void
.end method

.method public addReplaceRegex(Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;)V
    .registers 3

    .line 230
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addReplaceString(Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;)V
    .registers 3

    .line 214
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addStringTokenizer(Lorg/apache/tools/ant/filters/TokenFilter$StringTokenizer;)V
    .registers 2

    .line 182
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/filters/TokenFilter;->add(Lorg/apache/tools/ant/util/Tokenizer;)V

    return-void
.end method

.method public addTrim(Lorg/apache/tools/ant/filters/TokenFilter$Trim;)V
    .registers 3

    .line 246
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public final chain(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 3

    .line 145
    new-instance v0, Lorg/apache/tools/ant/filters/TokenFilter;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/TokenFilter;-><init>(Ljava/io/Reader;)V

    .line 146
    iget-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    iput-object p1, v0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    .line 147
    iget-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    iput-object p1, v0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    .line 148
    iget-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->delimOutput:Ljava/lang/String;

    iput-object p1, v0, Lorg/apache/tools/ant/filters/TokenFilter;->delimOutput:Ljava/lang/String;

    .line 149
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/TokenFilter;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/TokenFilter;->setProject(Lorg/apache/tools/ant/Project;)V

    return-object v0
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    if-nez v0, :cond_b

    .line 105
    new-instance v0, Lorg/apache/tools/ant/util/LineTokenizer;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/LineTokenizer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    .line 107
    :cond_b
    :goto_b
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_30

    .line 127
    :cond_16
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    iget v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->linePos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 128
    iget v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->linePos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->linePos:I

    .line 129
    iget-object v2, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v1, v2, :cond_2f

    const/4 v1, 0x0

    .line 130
    iput-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    :cond_2f
    return v0

    .line 108
    :cond_30
    :goto_30
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->in:Ljava/io/Reader;

    invoke-interface {v0, v1}, Lorg/apache/tools/ant/util/Tokenizer;->getToken(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    if-nez v0, :cond_3e

    const/4 v0, -0x1

    return v0

    .line 112
    :cond_3e
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->filters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_44
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/filters/TokenFilter$Filter;

    .line 113
    iget-object v2, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    invoke-interface {v1, v2}, Lorg/apache/tools/ant/filters/TokenFilter$Filter;->filter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    if-nez v1, :cond_44

    :cond_5a
    const/4 v0, 0x0

    .line 118
    iput v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->linePos:I

    .line 119
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    invoke-interface {v0}, Lorg/apache/tools/ant/util/Tokenizer;->getPostToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 120
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->delimOutput:Ljava/lang/String;

    if-eqz v0, :cond_89

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->delimOutput:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    goto :goto_b

    .line 123
    :cond_89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->tokenizer:Lorg/apache/tools/ant/util/Tokenizer;

    invoke-interface {v1}, Lorg/apache/tools/ant/util/Tokenizer;->getPostToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter;->line:Ljava/lang/String;

    goto/16 :goto_b
.end method

.method public setDelimOutput(Ljava/lang/String;)V
    .registers 2

    .line 160
    invoke-static {p1}, Lorg/apache/tools/ant/filters/TokenFilter;->resolveBackSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter;->delimOutput:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.ChainableReaderFilter (org.apache.tools.ant.filters.TokenFilter$ChainableReaderFilter)
.class public abstract Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "TokenFilter.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;
.implements Lorg/apache/tools/ant/filters/TokenFilter$Filter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ChainableReaderFilter"
.end annotation


# instance fields
.field private byLine:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 309
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const/4 v0, 0x1

    .line 311
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;->byLine:Z

    return-void
.end method


# virtual methods
.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 3

    .line 329
    new-instance v0, Lorg/apache/tools/ant/filters/TokenFilter;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/TokenFilter;-><init>(Ljava/io/Reader;)V

    .line 330
    iget-boolean p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;->byLine:Z

    if-nez p1, :cond_11

    .line 331
    new-instance p1, Lorg/apache/tools/ant/filters/TokenFilter$FileTokenizer;

    invoke-direct {p1}, Lorg/apache/tools/ant/filters/TokenFilter$FileTokenizer;-><init>()V

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/TokenFilter;->add(Lorg/apache/tools/ant/util/Tokenizer;)V

    .line 333
    :cond_11
    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/filters/TokenFilter;->add(Lorg/apache/tools/ant/filters/TokenFilter$Filter;)V

    return-object v0
.end method

.method public setByLine(Z)V
    .registers 2

    .line 319
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;->byLine:Z

    return-void
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.ContainsRegex (org.apache.tools.ant.filters.TokenFilter$ContainsRegex)
.class public Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;
.super Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;
.source "TokenFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContainsRegex"
.end annotation


# instance fields
.field private flags:Ljava/lang/String;

.field private from:Ljava/lang/String;

.field private initialized:Z

.field private options:I

.field private regexp:Lorg/apache/tools/ant/util/regexp/Regexp;

.field private regularExpression:Lorg/apache/tools/ant/types/RegularExpression;

.field private substitution:Lorg/apache/tools/ant/types/Substitution;

.field private to:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 505
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;-><init>()V

    const/4 v0, 0x0

    .line 510
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->initialized:Z

    const-string v0, ""

    .line 511
    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->flags:Ljava/lang/String;

    return-void
.end method

.method private initialize()V
    .registers 3

    .line 538
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->initialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 541
    :cond_5
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->flags:Ljava/lang/String;

    invoke-static {v0}, Lorg/apache/tools/ant/filters/TokenFilter;->convertRegexOptions(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->options:I

    .line 542
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->from:Ljava/lang/String;

    if-eqz v0, :cond_3b

    .line 545
    new-instance v0, Lorg/apache/tools/ant/types/RegularExpression;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/RegularExpression;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->regularExpression:Lorg/apache/tools/ant/types/RegularExpression;

    .line 546
    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->from:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/RegularExpression;->setPattern(Ljava/lang/String;)V

    .line 547
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->regularExpression:Lorg/apache/tools/ant/types/RegularExpression;

    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/RegularExpression;->getRegexp(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/util/regexp/Regexp;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->regexp:Lorg/apache/tools/ant/util/regexp/Regexp;

    .line 548
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->to:Ljava/lang/String;

    if-nez v0, :cond_2e

    return-void

    .line 551
    :cond_2e
    new-instance v0, Lorg/apache/tools/ant/types/Substitution;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Substitution;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->substitution:Lorg/apache/tools/ant/types/Substitution;

    .line 552
    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->to:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Substitution;->setExpression(Ljava/lang/String;)V

    return-void

    .line 543
    :cond_3b
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Missing from in containsregex"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public filter(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 561
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->initialize()V

    .line 562
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->regexp:Lorg/apache/tools/ant/util/regexp/Regexp;

    iget v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->options:I

    invoke-interface {v0, p1, v1}, Lorg/apache/tools/ant/util/regexp/Regexp;->matches(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_f

    const/4 p1, 0x0

    return-object p1

    .line 565
    :cond_f
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->substitution:Lorg/apache/tools/ant/types/Substitution;

    if-nez v0, :cond_14

    return-object p1

    .line 568
    :cond_14
    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->regexp:Lorg/apache/tools/ant/util/regexp/Regexp;

    .line 569
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/types/Substitution;->getExpression(Lorg/apache/tools/ant/Project;)Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->options:I

    .line 568
    invoke-interface {v1, p1, v0, v2}, Lorg/apache/tools/ant/util/regexp/Regexp;->substitute(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setFlags(Ljava/lang/String;)V
    .registers 2

    .line 534
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->flags:Ljava/lang/String;

    return-void
.end method

.method public setPattern(Ljava/lang/String;)V
    .registers 2

    .line 520
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->from:Ljava/lang/String;

    return-void
.end method

.method public setReplace(Ljava/lang/String;)V
    .registers 2

    .line 527
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;->to:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.ContainsString (org.apache.tools.ant.filters.TokenFilter$ContainsString)
.class public Lorg/apache/tools/ant/filters/TokenFilter$ContainsString;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "TokenFilter.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/TokenFilter$Filter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContainsString"
.end annotation


# instance fields
.field private contains:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 404
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 424
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsString;->contains:Ljava/lang/String;

    if-eqz v0, :cond_d

    .line 427
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-object p1

    :cond_b
    const/4 p1, 0x0

    return-object p1

    .line 425
    :cond_d
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Missing contains in containsstring"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setContains(Ljava/lang/String;)V
    .registers 2

    .line 413
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ContainsString;->contains:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.DeleteCharacters (org.apache.tools.ant.filters.TokenFilter$DeleteCharacters)
.class public Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "TokenFilter.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/TokenFilter$Filter;
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DeleteCharacters"
.end annotation


# instance fields
.field private deleteChars:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 603
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const-string v0, ""

    .line 607
    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;->deleteChars:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;C)Z
    .registers 2

    .line 603
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;->isDeleteCharacter(C)Z

    move-result p0

    return p0
.end method

.method private isDeleteCharacter(C)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 667
    :goto_2
    iget-object v2, p0, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;->deleteChars:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_17

    .line 668
    iget-object v2, p0, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;->deleteChars:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, p1, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_17
    return v0
.end method


# virtual methods
.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .registers 3

    .line 641
    new-instance v0, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters$1;

    invoke-direct {v0, p0, p1}, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters$1;-><init>(Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;Ljava/io/Reader;)V

    return-object v0
.end method

.method public filter(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 623
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 624
    :goto_a
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_20

    .line 625
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 626
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;->isDeleteCharacter(C)Z

    move-result v3

    if-nez v3, :cond_1d

    .line 627
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 630
    :cond_20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setChars(Ljava/lang/String;)V
    .registers 2

    .line 614
    invoke-static {p1}, Lorg/apache/tools/ant/filters/TokenFilter;->resolveBackSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;->deleteChars:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.DeleteCharacters.AnonymousClass1 (org.apache.tools.ant.filters.TokenFilter$DeleteCharacters$1)
.class Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters$1;
.super Lorg/apache/tools/ant/filters/BaseFilterReader;
.source "TokenFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;->chain(Ljava/io/Reader;)Ljava/io/Reader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;Ljava/io/Reader;)V
    .registers 3

    .line 641
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters$1;->this$0:Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;

    invoke-direct {p0, p2}, Lorg/apache/tools/ant/filters/BaseFilterReader;-><init>(Ljava/io/Reader;)V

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

    .line 648
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters$1;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    return v0

    .line 652
    :cond_a
    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters$1;->this$0:Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;

    int-to-char v2, v0

    invoke-static {v1, v2}, Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;->access$000(Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;C)Z

    move-result v1

    if-nez v1, :cond_0

    return v0
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.FileTokenizer (org.apache.tools.ant.filters.TokenFilter$FileTokenizer)
.class public Lorg/apache/tools/ant/filters/TokenFilter$FileTokenizer;
.super Lorg/apache/tools/ant/util/FileTokenizer;
.source "TokenFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileTokenizer"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 283
    invoke-direct {p0}, Lorg/apache/tools/ant/util/FileTokenizer;-><init>()V

    return-void
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.Filter (org.apache.tools.ant.filters.TokenFilter$Filter)
.class public interface abstract Lorg/apache/tools/ant/filters/TokenFilter$Filter;
.super Ljava/lang/Object;
.source "TokenFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Filter"
.end annotation


# virtual methods
.method public abstract filter(Ljava/lang/String;)Ljava/lang/String;
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.IgnoreBlank (org.apache.tools.ant.filters.TokenFilter$IgnoreBlank)
.class public Lorg/apache/tools/ant/filters/TokenFilter$IgnoreBlank;
.super Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;
.source "TokenFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IgnoreBlank"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 587
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 593
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 p1, 0x0

    :cond_b
    return-object p1
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.ReplaceRegex (org.apache.tools.ant.filters.TokenFilter$ReplaceRegex)
.class public Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;
.super Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;
.source "TokenFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReplaceRegex"
.end annotation


# instance fields
.field private flags:Ljava/lang/String;

.field private from:Ljava/lang/String;

.field private initialized:Z

.field private options:I

.field private regexp:Lorg/apache/tools/ant/util/regexp/Regexp;

.field private regularExpression:Lorg/apache/tools/ant/types/RegularExpression;

.field private substitution:Lorg/apache/tools/ant/types/Substitution;

.field private to:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 437
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;-><init>()V

    const/4 v0, 0x0

    .line 442
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->initialized:Z

    const-string v0, ""

    .line 443
    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->flags:Ljava/lang/String;

    return-void
.end method

.method private initialize()V
    .registers 3

    .line 470
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->initialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 473
    :cond_5
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->flags:Ljava/lang/String;

    invoke-static {v0}, Lorg/apache/tools/ant/filters/TokenFilter;->convertRegexOptions(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->options:I

    .line 474
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->from:Ljava/lang/String;

    if-eqz v0, :cond_3e

    .line 477
    new-instance v0, Lorg/apache/tools/ant/types/RegularExpression;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/RegularExpression;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->regularExpression:Lorg/apache/tools/ant/types/RegularExpression;

    .line 478
    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->from:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/RegularExpression;->setPattern(Ljava/lang/String;)V

    .line 479
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->regularExpression:Lorg/apache/tools/ant/types/RegularExpression;

    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/RegularExpression;->getRegexp(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/util/regexp/Regexp;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->regexp:Lorg/apache/tools/ant/util/regexp/Regexp;

    .line 480
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->to:Ljava/lang/String;

    if-nez v0, :cond_31

    const-string v0, ""

    .line 481
    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->to:Ljava/lang/String;

    .line 483
    :cond_31
    new-instance v0, Lorg/apache/tools/ant/types/Substitution;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Substitution;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->substitution:Lorg/apache/tools/ant/types/Substitution;

    .line 484
    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->to:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Substitution;->setExpression(Ljava/lang/String;)V

    return-void

    .line 475
    :cond_3e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Missing pattern in replaceregex"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public filter(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 492
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->initialize()V

    .line 494
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->regexp:Lorg/apache/tools/ant/util/regexp/Regexp;

    iget v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->options:I

    invoke-interface {v0, p1, v1}, Lorg/apache/tools/ant/util/regexp/Regexp;->matches(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_e

    return-object p1

    .line 497
    :cond_e
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->regexp:Lorg/apache/tools/ant/util/regexp/Regexp;

    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->substitution:Lorg/apache/tools/ant/types/Substitution;

    .line 498
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Substitution;->getExpression(Lorg/apache/tools/ant/Project;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->options:I

    .line 497
    invoke-interface {v0, p1, v1, v2}, Lorg/apache/tools/ant/util/regexp/Regexp;->substitute(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setFlags(Ljava/lang/String;)V
    .registers 2

    .line 466
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->flags:Ljava/lang/String;

    return-void
.end method

.method public setPattern(Ljava/lang/String;)V
    .registers 2

    .line 452
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->from:Ljava/lang/String;

    return-void
.end method

.method public setReplace(Ljava/lang/String;)V
    .registers 2

    .line 459
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;->to:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.ReplaceString (org.apache.tools.ant.filters.TokenFilter$ReplaceString)
.class public Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;
.super Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;
.source "TokenFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReplaceString"
.end annotation


# instance fields
.field private from:Ljava/lang/String;

.field private to:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 341
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 370
    iget-object v0, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;->from:Ljava/lang/String;

    if-eqz v0, :cond_3e

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 375
    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;->from:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    :goto_10
    if-ltz v1, :cond_2c

    if-le v1, v2, :cond_17

    .line 379
    invoke-virtual {v0, p1, v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 383
    :cond_17
    iget-object v2, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;->to:Ljava/lang/String;

    if-eqz v2, :cond_1e

    .line 384
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    :cond_1e
    iget-object v2, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;->from:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    .line 389
    iget-object v1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;->from:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    goto :goto_10

    .line 393
    :cond_2c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_39

    .line 394
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, p1, v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 397
    :cond_39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 371
    :cond_3e
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Missing from in stringreplace"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setFrom(Ljava/lang/String;)V
    .registers 2

    .line 351
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;->from:Ljava/lang/String;

    return-void
.end method

.method public setTo(Ljava/lang/String;)V
    .registers 2

    .line 360
    iput-object p1, p0, Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;->to:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.StringTokenizer (org.apache.tools.ant.filters.TokenFilter$StringTokenizer)
.class public Lorg/apache/tools/ant/filters/TokenFilter$StringTokenizer;
.super Lorg/apache/tools/ant/util/StringTokenizer;
.source "TokenFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StringTokenizer"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 295
    invoke-direct {p0}, Lorg/apache/tools/ant/util/StringTokenizer;-><init>()V

    return-void
.end method

###### Class org.apache.tools.ant.filters.TokenFilter.Trim (org.apache.tools.ant.filters.TokenFilter$Trim)
.class public Lorg/apache/tools/ant/filters/TokenFilter$Trim;
.super Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;
.source "TokenFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/filters/TokenFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Trim"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 574
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/TokenFilter$ChainableReaderFilter;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 580
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
