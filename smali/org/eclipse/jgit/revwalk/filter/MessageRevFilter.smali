###### Class org.eclipse.jgit.revwalk.filter.MessageRevFilter (org.eclipse.jgit.revwalk.filter.MessageRevFilter)
.class public Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter;
.super Ljava/lang/Object;
.source "MessageRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$PatternSearch;,
        Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$SubStringSearch;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 40
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_18

    .line 42
    invoke-static {p0}, Lorg/eclipse/jgit/revwalk/filter/SubStringRevFilter;->safe(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 43
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$SubStringSearch;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$SubStringSearch;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 44
    :cond_12
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$PatternSearch;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$PatternSearch;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 41
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cannotMatchOnEmptyString:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static textFor(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/util/RawCharSequence;
    .registers 4

    .line 52
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getRawBuffer()[B

    move-result-object p0

    const/4 v0, 0x0

    .line 53
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->commitMessage([BI)I

    move-result v0

    if-gez v0, :cond_e

    .line 55
    sget-object p0, Lorg/eclipse/jgit/util/RawCharSequence;->EMPTY:Lorg/eclipse/jgit/util/RawCharSequence;

    return-object p0

    .line 56
    :cond_e
    new-instance v1, Lorg/eclipse/jgit/util/RawCharSequence;

    array-length v2, p0

    invoke-direct {v1, p0, v0, v2}, Lorg/eclipse/jgit/util/RawCharSequence;-><init>([BII)V

    return-object v1
.end method

###### Class org.eclipse.jgit.revwalk.filter.MessageRevFilter.PatternSearch (org.eclipse.jgit.revwalk.filter.MessageRevFilter$PatternSearch)
.class Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$PatternSearch;
.super Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;
.source "MessageRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PatternSearch"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x1

    const/16 v1, 0x22

    .line 61
    invoke-direct {p0, p1, v0, v0, v1}, Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;-><init>(Ljava/lang/String;ZZI)V

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$PatternSearch;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 72
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$PatternSearch;

    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$PatternSearch;->pattern()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$PatternSearch;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method protected text(Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/lang/CharSequence;
    .registers 2

    .line 67
    invoke-static {p1}, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter;->textFor(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/util/RawCharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.revwalk.filter.MessageRevFilter.SubStringSearch (org.eclipse.jgit.revwalk.filter.MessageRevFilter$SubStringSearch)
.class Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter$SubStringSearch;
.super Lorg/eclipse/jgit/revwalk/filter/SubStringRevFilter;
.source "MessageRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SubStringSearch"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 78
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/filter/SubStringRevFilter;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected text(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/util/RawCharSequence;
    .registers 2

    .line 83
    invoke-static {p1}, Lorg/eclipse/jgit/revwalk/filter/MessageRevFilter;->textFor(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/util/RawCharSequence;

    move-result-object p1

    return-object p1
.end method
