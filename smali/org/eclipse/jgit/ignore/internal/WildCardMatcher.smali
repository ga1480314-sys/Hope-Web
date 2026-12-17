###### Class org.eclipse.jgit.ignore.internal.WildCardMatcher (org.eclipse.jgit.ignore.internal.WildCardMatcher)
.class public Lorg/eclipse/jgit/ignore/internal/WildCardMatcher;
.super Lorg/eclipse/jgit/ignore/internal/NameMatcher;
.source "WildCardMatcher.java"


# instance fields
.field final p:Ljava/util/regex/Pattern;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Character;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 30
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/ignore/internal/NameMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;ZZ)V

    .line 31
    iget-object p1, p0, Lorg/eclipse/jgit/ignore/internal/WildCardMatcher;->subPattern:Ljava/lang/String;

    invoke-static {p1}, Lorg/eclipse/jgit/ignore/internal/Strings;->convertGlob(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/ignore/internal/WildCardMatcher;->p:Ljava/util/regex/Pattern;

    return-void
.end method


# virtual methods
.method public matches(Ljava/lang/String;II)Z
    .registers 5

    .line 37
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/internal/WildCardMatcher;->p:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    return p1
.end method
