###### Class org.eclipse.jgit.transport.URIish (org.eclipse.jgit.transport.URIish)
.class public Lorg/eclipse/jgit/transport/URIish;
.super Ljava/lang/Object;
.source "URIish.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final ABSOLUTE_SCP_URI:Ljava/util/regex/Pattern;

.field private static final FULL_URI:Ljava/util/regex/Pattern;

.field private static final HOST_P:Ljava/lang/String; = "((?:[^\\\\/:]+)|(?:\\[[0-9a-f:]+\\]))"

.field private static final LOCAL_FILE:Ljava/util/regex/Pattern;

.field private static final OPT_DRIVE_LETTER_P:Ljava/lang/String; = "(?:[A-Za-z]:)?"

.field private static final OPT_PORT_P:Ljava/lang/String; = "(?::(\\d*))?"

.field private static final OPT_USER_PWD_P:Ljava/lang/String; = "(?:([^/:]+)(?::([^\\\\/]+))?@)?"

.field private static final PATH_P:Ljava/lang/String; = "((?:[A-Za-z]:)?[\\\\/]?(?:(?:[^\\\\/]+[\\\\/]+)*[^\\\\/]+[\\\\/]*))"

.field private static final RELATIVE_PATH_P:Ljava/lang/String; = "(?:(?:[^\\\\/]+[\\\\/]+)*[^\\\\/]+[\\\\/]*)"

.field private static final RELATIVE_SCP_URI:Ljava/util/regex/Pattern;

.field private static final SCHEME_P:Ljava/lang/String; = "([a-z][a-z0-9+-]+)://"

.field private static final SINGLE_SLASH_FILE_URI:Ljava/util/regex/Pattern;

.field private static final USER_HOME_P:Ljava/lang/String; = "(?:/~(?:[^\\\\/]+))"

.field private static final reservedChars:Ljava/util/BitSet;

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private host:Ljava/lang/String;

.field private pass:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private port:I

.field private rawPath:Ljava/lang/String;

.field private scheme:Ljava/lang/String;

.field private user:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const-string v0, "^([a-z][a-z0-9+-]+)://(?:(?:([^/:]+)(?::([^\\\\/]+))?@)?((?:[^\\\\/:]+)|(?:\\[[0-9a-f:]+\\]))(?::(\\d*))?((?:/~(?:[^\\\\/]+))?(?:[\\\\/])|$))?(.+)?$"

    .line 100
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/URIish;->FULL_URI:Ljava/util/regex/Pattern;

    const-string v0, "^([\\\\/]?((?:[A-Za-z]:)?[\\\\/]?(?:(?:[^\\\\/]+[\\\\/]+)*[^\\\\/]+[\\\\/]*)))$"

    .line 122
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/URIish;->LOCAL_FILE:Ljava/util/regex/Pattern;

    const-string v0, "^(file):([\\\\/](?![\\\\/])((?:[A-Za-z]:)?[\\\\/]?(?:(?:[^\\\\/]+[\\\\/]+)*[^\\\\/]+[\\\\/]*)))$"

    .line 131
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/URIish;->SINGLE_SLASH_FILE_URI:Ljava/util/regex/Pattern;

    const-string v0, "^(?:([^/:]+)(?::([^\\\\/]+))?@)?((?:[^\\\\/:]+)|(?:\\[[0-9a-f:]+\\])):((?:(?:/~(?:[^\\\\/]+))[\\\\/])?(?:(?:[^\\\\/]+[\\\\/]+)*[^\\\\/]+[\\\\/]*))$"

    .line 139
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/URIish;->RELATIVE_SCP_URI:Ljava/util/regex/Pattern;

    const-string v0, "^(?:([^/:]+)(?::([^\\\\/]+))?@)?([^\\\\/:]{2,}):([\\\\/](?:(?:[^\\\\/]+[\\\\/]+)*[^\\\\/]+[\\\\/]*))$"

    .line 150
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/URIish;->ABSOLUTE_SCP_URI:Ljava/util/regex/Pattern;

    .line 282
    new-instance v0, Ljava/util/BitSet;

    const/16 v1, 0x7f

    invoke-direct {v0, v1}, Ljava/util/BitSet;-><init>(I)V

    sput-object v0, Lorg/eclipse/jgit/transport/URIish;->reservedChars:Ljava/util/BitSet;

    const-string v0, "!*\'();:@&=+$,/?#[]"

    .line 285
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_39
    if-lt v2, v1, :cond_3c

    return-void

    :cond_3c
    aget-byte v3, v0, v2

    .line 286
    sget-object v4, Lorg/eclipse/jgit/transport/URIish;->reservedChars:Ljava/util/BitSet;

    invoke-virtual {v4, v3}, Ljava/util/BitSet;->set(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_39
.end method

.method public constructor <init>()V
    .registers 2

    .line 374
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 167
    iput v0, p0, Lorg/eclipse/jgit/transport/URIish;->port:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 167
    iput v0, p0, Lorg/eclipse/jgit/transport/URIish;->port:I

    .line 180
    invoke-static {p1}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16d

    .line 184
    sget-object v0, Lorg/eclipse/jgit/transport/URIish;->SINGLE_SLASH_FILE_URI:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 185
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_33

    .line 186
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    .line 187
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/URIish;->cleanLeadingSlashes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    .line 188
    invoke-static {p1}, Lorg/eclipse/jgit/transport/URIish;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    return-void

    .line 191
    :cond_33
    sget-object v0, Lorg/eclipse/jgit/transport/URIish;->FULL_URI:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 192
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const/4 v4, 0x3

    const/4 v5, 0x4

    if-eqz v1, :cond_fe

    .line 193
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    .line 194
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/transport/URIish;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->user:Ljava/lang/String;

    .line 195
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/transport/URIish;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->pass:Ljava/lang/String;

    const/4 p1, 0x5

    .line 199
    invoke-virtual {v0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "file"

    .line 200
    iget-object v2, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x7

    const/4 v3, 0x6

    if-eqz v1, :cond_b4

    const-string v1, ""

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b4

    .line 202
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/eclipse/jgit/transport/URIish;->n2e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, ":"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 203
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/URIish;->n2e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/URIish;->n2e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 202
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 204
    iget-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    .line 201
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/URIish;->cleanLeadingSlashes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    goto :goto_f5

    .line 206
    :cond_b4
    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/transport/URIish;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/URIish;->host:Ljava/lang/String;

    if-eqz p1, :cond_cc

    .line 207
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_cc

    .line 208
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/transport/URIish;->port:I

    .line 211
    :cond_cc
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/URIish;->n2e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/URIish;->n2e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    .line 210
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/URIish;->cleanLeadingSlashes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    .line 213
    :goto_f5
    iget-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/URIish;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    return-void

    .line 216
    :cond_fe
    sget-object v0, Lorg/eclipse/jgit/transport/URIish;->RELATIVE_SCP_URI:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 217
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_125

    .line 218
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->user:Ljava/lang/String;

    .line 219
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->pass:Ljava/lang/String;

    .line 220
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->host:Ljava/lang/String;

    .line 221
    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    .line 222
    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    return-void

    .line 225
    :cond_125
    sget-object v0, Lorg/eclipse/jgit/transport/URIish;->ABSOLUTE_SCP_URI:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 226
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_14c

    .line 227
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->user:Ljava/lang/String;

    .line 228
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->pass:Ljava/lang/String;

    .line 229
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->host:Ljava/lang/String;

    .line 230
    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    .line 231
    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    return-void

    .line 234
    :cond_14c
    sget-object v0, Lorg/eclipse/jgit/transport/URIish;->LOCAL_FILE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 235
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_161

    .line 236
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    .line 237
    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    return-void

    .line 240
    :cond_161
    new-instance v0, Ljava/net/URISyntaxException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotParseGitURIish:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/net/URISyntaxException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    .line 181
    :cond_16d
    new-instance p1, Ljava/net/URISyntaxException;

    .line 182
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cannotParseGitURIish:Ljava/lang/String;

    const-string v1, "The uri was empty or null"

    .line 181
    invoke-direct {p1, v1, v0}, Ljava/net/URISyntaxException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/net/URL;)V
    .registers 5

    .line 349
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 167
    iput v0, p0, Lorg/eclipse/jgit/transport/URIish;->port:I

    .line 350
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    .line 351
    invoke-virtual {p1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    .line 352
    iget-object v1, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/transport/URIish;->cleanLeadingSlashes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    .line 354
    :try_start_1a
    invoke-virtual {p1}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    .line 355
    iget-object v1, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/transport/URIish;->cleanLeadingSlashes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;
    :try_end_2c
    .catch Ljava/net/URISyntaxException; {:try_start_1a .. :try_end_2c} :catch_5c

    .line 360
    invoke-virtual {p1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4f

    const/16 v1, 0x3a

    .line 362
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_3c

    move-object v2, v0

    goto :goto_41

    :cond_3c
    const/4 v2, 0x0

    .line 363
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :goto_41
    iput-object v2, p0, Lorg/eclipse/jgit/transport/URIish;->user:Ljava/lang/String;

    if-gez v1, :cond_47

    const/4 v0, 0x0

    goto :goto_4d

    :cond_47
    add-int/lit8 v1, v1, 0x1

    .line 364
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :goto_4d
    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->pass:Ljava/lang/String;

    .line 367
    :cond_4f
    invoke-virtual {p1}, Ljava/net/URL;->getPort()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/transport/URIish;->port:I

    .line 368
    invoke-virtual {p1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->host:Ljava/lang/String;

    return-void

    :catch_5c
    move-exception p1

    .line 357
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private constructor <init>(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 3

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 167
    iput v0, p0, Lorg/eclipse/jgit/transport/URIish;->port:I

    .line 379
    iget-object v0, p1, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    .line 380
    iget-object v0, p1, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    .line 381
    iget-object v0, p1, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    .line 382
    iget-object v0, p1, Lorg/eclipse/jgit/transport/URIish;->user:Ljava/lang/String;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->user:Ljava/lang/String;

    .line 383
    iget-object v0, p1, Lorg/eclipse/jgit/transport/URIish;->pass:Ljava/lang/String;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->pass:Ljava/lang/String;

    .line 384
    iget v0, p1, Lorg/eclipse/jgit/transport/URIish;->port:I

    iput v0, p0, Lorg/eclipse/jgit/transport/URIish;->port:I

    .line 385
    iget-object p1, p1, Lorg/eclipse/jgit/transport/URIish;->host:Ljava/lang/String;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/URIish;->host:Ljava/lang/String;

    return-void
.end method

.method private cleanLeadingSlashes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 330
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/16 v3, 0x2f

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-lt v0, v1, :cond_3f

    .line 331
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_3f

    .line 332
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x3a

    if-ne v0, v1, :cond_3f

    .line 333
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x41

    if-lt v0, v1, :cond_2a

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5a

    if-le v0, v1, :cond_3a

    .line 334
    :cond_2a
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x61

    if-lt v0, v1, :cond_3f

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x7a

    if-gt v0, v1, :cond_3f

    .line 335
    :cond_3a
    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3f
    if-eqz p2, :cond_59

    .line 336
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lt p2, v2, :cond_59

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-ne p2, v3, :cond_59

    .line 337
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v0, 0x7e

    if-ne p2, v0, :cond_59

    .line 338
    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_59
    return-object p1
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 595
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/References;->isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 598
    :cond_8
    invoke-static {p0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {p1}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    return v1

    :cond_15
    if-eqz p0, :cond_1f

    if-nez p1, :cond_1a

    goto :goto_1f

    .line 602
    :cond_1a
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x0

    return p0
.end method

.method private static escape(Ljava/lang/String;ZZ)Ljava/lang/String;
    .registers 10

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 304
    :cond_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 305
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 306
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_16
    if-lt v3, v1, :cond_22

    .line 319
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 320
    array-length p1, p0

    invoke-static {p0, v2, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 306
    :cond_22
    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x20

    const/16 v6, 0x25

    if-le v4, v5, :cond_43

    if-eqz p2, :cond_32

    const/16 v5, 0x7f

    if-gt v4, v5, :cond_43

    :cond_32
    if-eq v4, v6, :cond_43

    if-eqz p1, :cond_3f

    .line 309
    sget-object v5, Lorg/eclipse/jgit/transport/URIish;->reservedChars:Ljava/util/BitSet;

    invoke-virtual {v5, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_3f

    goto :goto_43

    .line 316
    :cond_3f
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_63

    .line 310
    :cond_43
    :goto_43
    invoke-virtual {v0, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    .line 312
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "%02x"

    .line 311
    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v4

    .line 313
    aget-byte v6, v4, v2

    invoke-virtual {v0, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 314
    aget-byte v4, v4, v5

    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_63
    add-int/lit8 v3, v3, 0x1

    goto :goto_16
.end method

.method private format(ZZ)Ljava/lang/String;
    .registers 7

    .line 621
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 622
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_17

    .line 623
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://"

    .line 624
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 627
    :cond_17
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3a

    if-eqz v1, :cond_41

    .line 628
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v1, v3, p2}, Lorg/eclipse/jgit/transport/URIish;->escape(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_41

    .line 629
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_41

    .line 630
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 631
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3, p2}, Lorg/eclipse/jgit/transport/URIish;->escape(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 635
    :cond_41
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_7e

    .line 636
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5d

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_5d

    const/16 p1, 0x40

    .line 637
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 638
    :cond_5d
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1, p2}, Lorg/eclipse/jgit/transport/URIish;->escape(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7e

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result p1

    if-lez p1, :cond_7e

    .line 640
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 641
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 645
    :cond_7e
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d2

    .line 646
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_a6

    .line 647
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string v2, "/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_af

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_af

    const/16 p1, 0x2f

    .line 648
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_af

    .line 649
    :cond_a6
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_af

    .line 650
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 651
    :cond_af
    :goto_af
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_cb

    if-eqz p2, :cond_c3

    .line 653
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1, p2}, Lorg/eclipse/jgit/transport/URIish;->escape(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d2

    .line 655
    :cond_c3
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getRawPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d2

    .line 657
    :cond_cb
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 660
    :cond_d2
    :goto_d2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private n2e(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p1, :cond_4

    const-string p1, ""

    :cond_4
    return-object p1
.end method

.method private static parseHexByte(BB)I
    .registers 2

    .line 244
    invoke-static {p0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt4(B)I

    move-result p0

    shl-int/lit8 p0, p0, 0x4

    .line 245
    invoke-static {p1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt4(B)I

    move-result p1

    or-int/2addr p0, p1

    return p0
.end method

.method private static unescape(Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const/16 v0, 0x25

    .line 251
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_d

    return-object p0

    .line 254
    :cond_d
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 256
    array-length v2, v1

    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    .line 258
    :goto_19
    array-length v6, v1

    if-lt v4, v6, :cond_21

    .line 279
    invoke-static {v2, v3, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 259
    :cond_21
    aget-byte v6, v1, v4

    if-ne v6, v0, :cond_57

    add-int/lit8 v6, v4, 0x2

    .line 261
    array-length v7, v1

    if-ge v6, v7, :cond_4b

    add-int/lit8 v4, v4, 0x1

    .line 263
    aget-byte v4, v1, v4

    .line 264
    aget-byte v7, v1, v6

    .line 267
    :try_start_30
    invoke-static {v4, v7}, Lorg/eclipse/jgit/transport/URIish;->parseHexByte(BB)I

    move-result v4
    :try_end_34
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_30 .. :try_end_34} :catch_3b

    add-int/lit8 v7, v5, 0x1

    int-to-byte v4, v4

    .line 274
    aput-byte v4, v2, v5

    move v4, v6

    goto :goto_5b

    :catch_3b
    move-exception v0

    .line 269
    new-instance v1, Ljava/net/URISyntaxException;

    .line 270
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotParseGitURIish:Ljava/lang/String;

    .line 269
    invoke-direct {v1, p0, v2}, Ljava/net/URISyntaxException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    invoke-virtual {v1, v0}, Ljava/net/URISyntaxException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 272
    throw v1

    .line 262
    :cond_4b
    new-instance v0, Ljava/net/URISyntaxException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotParseGitURIish:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/net/URISyntaxException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    :cond_57
    add-int/lit8 v7, v5, 0x1

    .line 277
    aput-byte v6, v2, v5

    :goto_5b
    move v5, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_19
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 576
    instance-of v0, p1, Lorg/eclipse/jgit/transport/URIish;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 578
    :cond_6
    check-cast p1, Lorg/eclipse/jgit/transport/URIish;

    .line 579
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/transport/URIish;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    return v1

    .line 581
    :cond_17
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/transport/URIish;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_26

    return v1

    .line 583
    :cond_26
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/transport/URIish;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_35

    return v1

    .line 585
    :cond_35
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/transport/URIish;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_44

    return v1

    .line 587
    :cond_44
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v2

    if-eq v0, v2, :cond_4f

    return v1

    .line 589
    :cond_4f
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/URIish;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5e

    return v1

    :cond_5e
    const/4 p1, 0x1

    return p1
.end method

.method public getHost()Ljava/lang/String;
    .registers 2

    .line 403
    iget-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getHumanishName()Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 722
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    .line 723
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 724
    :cond_14
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v0

    :cond_18
    if-eqz v0, :cond_a7

    .line 729
    iget-object v1, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    const-string v2, "file"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    sget-object v1, Lorg/eclipse/jgit/transport/URIish;->LOCAL_FILE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_31

    goto :goto_38

    :cond_31
    const-string v1, "/+"

    .line 732
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    goto :goto_53

    .line 730
    :cond_38
    :goto_38
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "[\\"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-char v3, Ljava/io/File;->separatorChar:C

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 733
    :goto_53
    array-length v3, v1

    if-eqz v3, :cond_a1

    .line 735
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    aget-object v3, v1, v3

    const-string v4, ".git"

    .line 736
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_6a

    .line 737
    array-length v3, v1

    add-int/lit8 v3, v3, -0x2

    aget-object v3, v1, v3

    goto :goto_7a

    .line 738
    :cond_6a
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 739
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    invoke-virtual {v3, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 741
    :cond_7a
    :goto_7a
    iget-object v1, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8e

    sget-object v1, Lorg/eclipse/jgit/transport/URIish;->LOCAL_FILE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 742
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_a0

    :cond_8e
    const-string v0, ".bundle"

    .line 743
    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 745
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x7

    .line 744
    invoke-virtual {v3, v6, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :cond_a0
    return-object v3

    .line 734
    :cond_a1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 726
    :cond_a7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public getPass()Ljava/lang/String;
    .registers 2

    .line 516
    iget-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->pass:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 447
    iget-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()I
    .registers 2

    .line 538
    iget v0, p0, Lorg/eclipse/jgit/transport/URIish;->port:I

    return v0
.end method

.method public getRawPath()Ljava/lang/String;
    .registers 2

    .line 456
    iget-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    return-object v0
.end method

.method public getScheme()Ljava/lang/String;
    .registers 2

    .line 425
    iget-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    return-object v0
.end method

.method public getUser()Ljava/lang/String;
    .registers 2

    .line 494
    iget-object v0, p0, Lorg/eclipse/jgit/transport/URIish;->user:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    .line 558
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 559
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    .line 560
    :cond_10
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    mul-int/lit8 v1, v1, 0x1f

    .line 561
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    .line 562
    :cond_21
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_32

    mul-int/lit8 v1, v1, 0x1f

    .line 563
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    .line 564
    :cond_32
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_43

    mul-int/lit8 v1, v1, 0x1f

    .line 565
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    .line 566
    :cond_43
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v0

    if-lez v0, :cond_50

    mul-int/lit8 v1, v1, 0x1f

    .line 567
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v0

    add-int/2addr v1, v0

    .line 568
    :cond_50
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_61

    mul-int/lit8 v1, v1, 0x1f

    .line 569
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    :cond_61
    return v1
.end method

.method public isRemote()Z
    .registers 2

    .line 394
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public setHost(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;
    .registers 3

    .line 414
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/URIish;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 415
    iput-object p1, v0, Lorg/eclipse/jgit/transport/URIish;->host:Ljava/lang/String;

    return-object v0
.end method

.method public setPass(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;
    .registers 3

    .line 527
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/URIish;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 528
    iput-object p1, v0, Lorg/eclipse/jgit/transport/URIish;->pass:Ljava/lang/String;

    return-object v0
.end method

.method public setPath(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;
    .registers 3

    .line 467
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/URIish;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 468
    iput-object p1, v0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    .line 469
    iput-object p1, v0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    return-object v0
.end method

.method public setPort(I)Lorg/eclipse/jgit/transport/URIish;
    .registers 3

    .line 549
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/URIish;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    if-lez p1, :cond_8

    goto :goto_9

    :cond_8
    const/4 p1, -0x1

    .line 550
    :goto_9
    iput p1, v0, Lorg/eclipse/jgit/transport/URIish;->port:I

    return-object v0
.end method

.method public setRawPath(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 482
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/URIish;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 483
    invoke-static {p1}, Lorg/eclipse/jgit/transport/URIish;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/transport/URIish;->path:Ljava/lang/String;

    .line 484
    iput-object p1, v0, Lorg/eclipse/jgit/transport/URIish;->rawPath:Ljava/lang/String;

    return-object v0
.end method

.method public setScheme(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;
    .registers 3

    .line 436
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/URIish;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 437
    iput-object p1, v0, Lorg/eclipse/jgit/transport/URIish;->scheme:Ljava/lang/String;

    return-object v0
.end method

.method public setUser(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;
    .registers 3

    .line 505
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/URIish;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 506
    iput-object p1, v0, Lorg/eclipse/jgit/transport/URIish;->user:Ljava/lang/String;

    return-object v0
.end method

.method public toASCIIString()Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 669
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/transport/URIish;->format(ZZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toPrivateASCIIString()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    .line 680
    invoke-direct {p0, v0, v0}, Lorg/eclipse/jgit/transport/URIish;->format(ZZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toPrivateString()Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 611
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/transport/URIish;->format(ZZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    .line 617
    invoke-direct {p0, v0, v0}, Lorg/eclipse/jgit/transport/URIish;->format(ZZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
