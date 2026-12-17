###### Class org.eclipse.jgit.lib.RefWriter (org.eclipse.jgit.lib.RefWriter)
.class public abstract Lorg/eclipse/jgit/lib/RefWriter;
.super Ljava/lang/Object;
.source "RefWriter.java"


# instance fields
.field private final refs:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Collection;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    invoke-static {p1}, Lorg/eclipse/jgit/lib/RefComparator;->sort(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefWriter;->refs:Ljava/util/Collection;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    instance-of v0, p1, Lorg/eclipse/jgit/util/RefMap;

    if-eqz v0, :cond_e

    .line 56
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefWriter;->refs:Ljava/util/Collection;

    goto :goto_18

    .line 58
    :cond_e
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/RefComparator;->sort(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefWriter;->refs:Ljava/util/Collection;

    :goto_18
    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/util/RefList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/RefList;->asList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RefWriter;->refs:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method protected abstract writeFile(Ljava/lang/String;[B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeInfoRefs()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    const/16 v1, 0x28

    new-array v1, v1, [C

    .line 86
    iget-object v2, p0, Lorg/eclipse/jgit/lib/RefWriter;->refs:Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_f
    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_23

    .line 114
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "info/refs"

    invoke-virtual {p0, v1, v0}, Lorg/eclipse/jgit/lib/RefWriter;->writeFile(Ljava/lang/String;[B)V

    return-void

    .line 86
    :cond_23
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/Ref;

    const-string v4, "HEAD"

    .line 87
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36

    goto :goto_f

    .line 95
    :cond_36
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    if-nez v4, :cond_3d

    goto :goto_f

    .line 101
    :cond_3d
    invoke-virtual {v4, v1, v0}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo([CLjava/io/Writer;)V

    const/16 v4, 0x9

    .line 102
    invoke-virtual {v0, v4}, Ljava/io/StringWriter;->write(I)V

    .line 103
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/io/StringWriter;->write(Ljava/lang/String;)V

    const/16 v5, 0xa

    .line 104
    invoke-virtual {v0, v5}, Ljava/io/StringWriter;->write(I)V

    .line 106
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    if-eqz v5, :cond_f

    .line 108
    invoke-virtual {v5, v1, v0}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo([CLjava/io/Writer;)V

    .line 109
    invoke-virtual {v0, v4}, Ljava/io/StringWriter;->write(I)V

    .line 110
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/StringWriter;->write(Ljava/lang/String;)V

    const-string v3, "^{}\n"

    .line 111
    invoke-virtual {v0, v3}, Ljava/io/StringWriter;->write(Ljava/lang/String;)V

    goto :goto_f
.end method

.method public writePackedRefs()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefWriter;->refs:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v0, 0x0

    goto :goto_25

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 132
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Ref$Storage;->isPacked()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v0, 0x1

    .line 138
    :goto_25
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    const/16 v2, 0xa

    if-eqz v0, :cond_3d

    const-string v3, "# pack-refs with:"

    .line 140
    invoke-virtual {v1, v3}, Ljava/io/StringWriter;->write(Ljava/lang/String;)V

    if-eqz v0, :cond_3a

    const-string v0, " peeled"

    .line 142
    invoke-virtual {v1, v0}, Ljava/io/StringWriter;->write(Ljava/lang/String;)V

    .line 143
    :cond_3a
    invoke-virtual {v1, v2}, Ljava/io/StringWriter;->write(I)V

    :cond_3d
    const/16 v0, 0x28

    new-array v3, v0, [C

    .line 147
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RefWriter;->refs:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_47
    :goto_47
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_5b

    .line 169
    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "packed-refs"

    invoke-virtual {p0, v1, v0}, Lorg/eclipse/jgit/lib/RefWriter;->writeFile(Ljava/lang/String;[B)V

    return-void

    .line 147
    :cond_5b
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    .line 148
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-eq v5, v6, :cond_6a

    goto :goto_47

    .line 151
    :cond_6a
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 155
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 157
    invoke-virtual {v5, v3, v1}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo([CLjava/io/Writer;)V

    const/16 v5, 0x20

    .line 158
    invoke-virtual {v1, v5}, Ljava/io/StringWriter;->write(I)V

    .line 159
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/io/StringWriter;->write(Ljava/lang/String;)V

    .line 160
    invoke-virtual {v1, v2}, Ljava/io/StringWriter;->write(I)V

    .line 162
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_47

    const/16 v5, 0x5e

    .line 164
    invoke-virtual {v1, v5}, Ljava/io/StringWriter;->write(I)V

    .line 165
    invoke-virtual {v0, v3, v1}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo([CLjava/io/Writer;)V

    .line 166
    invoke-virtual {v1, v2}, Ljava/io/StringWriter;->write(I)V

    goto :goto_47
.end method
