###### Class org.eclipse.jgit.merge.MergeFormatter (org.eclipse.jgit.merge.MergeFormatter)
.class public Lorg/eclipse/jgit/merge/MergeFormatter;
.super Ljava/lang/Object;
.source "MergeFormatter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public formatMerge(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 113
    invoke-static {p6}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 112
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/merge/MergeFormatter;->formatMerge(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public formatMerge(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/nio/charset/Charset;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 144
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 146
    invoke-interface {v0, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    invoke-virtual {p0, p1, p2, v0, p6}, Lorg/eclipse/jgit/merge/MergeFormatter;->formatMerge(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/util/List;Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public formatMerge(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/util/List;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "Lorg/eclipse/jgit/diff/RawText;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 53
    invoke-static {p4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/merge/MergeFormatter;->formatMerge(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/util/List;Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public formatMerge(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/util/List;Ljava/nio/charset/Charset;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "Lorg/eclipse/jgit/diff/RawText;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/nio/charset/Charset;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    new-instance v0, Lorg/eclipse/jgit/merge/MergeFormatterPass;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/eclipse/jgit/merge/MergeFormatterPass;-><init>(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/util/List;Ljava/nio/charset/Charset;)V

    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeFormatterPass;->formatMerge()V

    return-void
.end method
