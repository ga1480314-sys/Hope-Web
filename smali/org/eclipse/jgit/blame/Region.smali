###### Class org.eclipse.jgit.blame.Region (org.eclipse.jgit.blame.Region)
.class Lorg/eclipse/jgit/blame/Region;
.super Ljava/lang/Object;
.source "Region.java"


# instance fields
.field length:I

.field next:Lorg/eclipse/jgit/blame/Region;

.field resultStart:I

.field sourceStart:I


# direct methods
.method constructor <init>(III)V
    .registers 4

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput p1, p0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    .line 35
    iput p2, p0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    .line 36
    iput p3, p0, Lorg/eclipse/jgit/blame/Region;->length:I

    return-void
.end method


# virtual methods
.method copy(I)Lorg/eclipse/jgit/blame/Region;
    .registers 5

    .line 47
    new-instance v0, Lorg/eclipse/jgit/blame/Region;

    iget v1, p0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    iget v2, p0, Lorg/eclipse/jgit/blame/Region;->length:I

    invoke-direct {v0, v1, p1, v2}, Lorg/eclipse/jgit/blame/Region;-><init>(III)V

    return-object v0
.end method

.method deepCopy()Lorg/eclipse/jgit/blame/Region;
    .registers 8

    .line 76
    new-instance v0, Lorg/eclipse/jgit/blame/Region;

    iget v1, p0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    iget v2, p0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    iget v3, p0, Lorg/eclipse/jgit/blame/Region;->length:I

    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/blame/Region;-><init>(III)V

    .line 78
    iget-object v1, p0, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    move-object v2, v0

    :goto_e
    if-nez v1, :cond_11

    return-object v0

    .line 79
    :cond_11
    new-instance v3, Lorg/eclipse/jgit/blame/Region;

    iget v4, v1, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    iget v5, v1, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    iget v6, v1, Lorg/eclipse/jgit/blame/Region;->length:I

    invoke-direct {v3, v4, v5, v6}, Lorg/eclipse/jgit/blame/Region;-><init>(III)V

    .line 80
    iput-object v3, v2, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    .line 78
    iget-object v1, v1, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    move-object v2, v3

    goto :goto_e
.end method

.method slideAndShrink(I)V
    .registers 3

    .line 70
    iget v0, p0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    .line 71
    iget v0, p0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/blame/Region;->sourceStart:I

    .line 72
    iget v0, p0, Lorg/eclipse/jgit/blame/Region;->length:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/blame/Region;->length:I

    return-void
.end method

.method splitFirst(II)Lorg/eclipse/jgit/blame/Region;
    .registers 5

    .line 60
    new-instance v0, Lorg/eclipse/jgit/blame/Region;

    iget v1, p0, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    invoke-direct {v0, v1, p1, p2}, Lorg/eclipse/jgit/blame/Region;-><init>(III)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, p0

    :cond_6
    if-eq v1, p0, :cond_d

    const/16 v2, 0x2c

    .line 93
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 94
    :cond_d
    iget v2, v1, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x2d

    .line 95
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 96
    iget v2, v1, Lorg/eclipse/jgit/blame/Region;->resultStart:I

    iget v3, v1, Lorg/eclipse/jgit/blame/Region;->length:I

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 97
    iget-object v1, v1, Lorg/eclipse/jgit/blame/Region;->next:Lorg/eclipse/jgit/blame/Region;

    if-nez v1, :cond_6

    .line 99
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
