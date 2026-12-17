###### Class org.eclipse.jgit.revwalk.filter.SubStringRevFilter (org.eclipse.jgit.revwalk.filter.SubStringRevFilter)
.class public abstract Lorg/eclipse/jgit/revwalk/filter/SubStringRevFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "SubStringRevFilter.java"


# instance fields
.field private final pattern:Lorg/eclipse/jgit/util/RawSubStringPattern;


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 66
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    .line 67
    new-instance v0, Lorg/eclipse/jgit/util/RawSubStringPattern;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/util/RawSubStringPattern;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/filter/SubStringRevFilter;->pattern:Lorg/eclipse/jgit/util/RawSubStringPattern;

    return-void
.end method

.method public static safe(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 36
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_a

    const/4 p0, 0x1

    return p0

    .line 37
    :cond_a
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2e

    if-eq v2, v3, :cond_27

    const/16 v3, 0x3f

    if-eq v2, v3, :cond_27

    const/16 v3, 0x7b

    if-eq v2, v3, :cond_27

    const/16 v3, 0x7d

    if-eq v2, v3, :cond_27

    packed-switch v2, :pswitch_data_28

    packed-switch v2, :pswitch_data_34

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_27
    :pswitch_27
    return v0

    :pswitch_data_28
    .packed-switch 0x28
        :pswitch_27
        :pswitch_27
        :pswitch_27
        :pswitch_27
    .end packed-switch

    :pswitch_data_34
    .packed-switch 0x5b
        :pswitch_27
        :pswitch_27
        :pswitch_27
    .end packed-switch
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/SubStringRevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/SubStringRevFilter;->pattern:Lorg/eclipse/jgit/util/RawSubStringPattern;

    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/revwalk/filter/SubStringRevFilter;->text(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/util/RawCharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/util/RawSubStringPattern;->match(Lorg/eclipse/jgit/util/RawCharSequence;)I

    move-result p1

    if-ltz p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method protected abstract text(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/util/RawCharSequence;
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "(\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/filter/SubStringRevFilter;->pattern:Lorg/eclipse/jgit/util/RawSubStringPattern;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RawSubStringPattern;->pattern()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
