###### Class org.eclipse.jgit.transport.NetRC (org.eclipse.jgit.transport.NetRC)
.class public Lorg/eclipse/jgit/transport/NetRC;
.super Ljava/lang/Object;
.source "NetRC.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;,
        Lorg/eclipse/jgit/transport/NetRC$State;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$NetRC$State:[I = null

.field static final DEFAULT_ENTRY:Ljava/lang/String; = "default"

.field static final NETRC:Ljava/util/regex/Pattern;

.field private static final STATE:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/NetRC$State;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private hosts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;",
            ">;"
        }
    .end annotation
.end field

.field private lastModified:Ljava/time/Instant;

.field private netrc:Ljava/io/File;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$NetRC$State()[I
    .registers 3

    .line 68
    sget-object v0, Lorg/eclipse/jgit/transport/NetRC;->$SWITCH_TABLE$org$eclipse$jgit$transport$NetRC$State:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/NetRC$State;->values()[Lorg/eclipse/jgit/transport/NetRC$State;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->ACCOUNT:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/NetRC$State;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/NetRC$State;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->DEFAULT:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/NetRC$State;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->LOGIN:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/NetRC$State;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->MACDEF:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/NetRC$State;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    :try_start_39
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->MACHINE:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/NetRC$State;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_42
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_42} :catch_42

    :catch_42
    :try_start_42
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->PASSWORD:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/NetRC$State;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_4b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_42 .. :try_end_4b} :catch_4b

    :catch_4b
    sput-object v0, Lorg/eclipse/jgit/transport/NetRC;->$SWITCH_TABLE$org$eclipse$jgit$transport$NetRC$State:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    const-string v0, "(\\S+)"

    .line 69
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/NetRC;->NETRC:Ljava/util/regex/Pattern;

    .line 134
    new-instance v0, Lorg/eclipse/jgit/transport/NetRC$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/NetRC$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/NetRC;->STATE:Ljava/util/TreeMap;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    .line 154
    invoke-static {}, Lorg/eclipse/jgit/transport/NetRC;->getDefaultFile()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/NetRC;->netrc:Ljava/io/File;

    if-eqz v0, :cond_15

    .line 156
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/NetRC;->parse()V

    :cond_15
    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .registers 3

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    .line 166
    iput-object p1, p0, Lorg/eclipse/jgit/transport/NetRC;->netrc:Ljava/io/File;

    .line 167
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/NetRC;->parse()V

    return-void
.end method

.method private static getDefaultFile()Ljava/io/File;
    .registers 3

    .line 171
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/FS;->userHome()Ljava/io/File;

    move-result-object v0

    .line 172
    new-instance v1, Ljava/io/File;

    const-string v2, ".netrc"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 173
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_14

    return-object v1

    .line 176
    :cond_14
    new-instance v1, Ljava/io/File;

    const-string v2, "_netrc"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 177
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_22

    return-object v1

    :cond_22
    const/4 v0, 0x0

    return-object v0
.end method

.method private parse()V
    .registers 9

    const-string v0, ""

    .line 217
    iget-object v1, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 218
    sget-object v1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/NetRC;->netrc:Ljava/io/File;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/NetRC;->lastModified:Ljava/time/Instant;

    const/4 v1, 0x0

    .line 220
    :try_start_12
    new-instance v2, Ljava/io/BufferedReader;

    .line 221
    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    iget-object v5, p0, Lorg/eclipse/jgit/transport/NetRC;->netrc:Ljava/io/File;

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 220
    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_25
    .catchall {:try_start_12 .. :try_end_25} :catchall_19c

    .line 224
    :try_start_25
    new-instance v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;-><init>()V

    .line 226
    sget-object v4, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

    .line 230
    sget-object v4, Lorg/eclipse/jgit/transport/NetRC;->NETRC:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    :goto_32
    move-object v5, v0

    .line 231
    :goto_33
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_54

    .line 316
    iget-object v0, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->macdef:Ljava/lang/String;

    if-eqz v0, :cond_43

    iget-object v0, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->macbody:Ljava/lang/String;

    if-nez v0, :cond_43

    .line 317
    iput-object v5, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->macbody:Ljava/lang/String;

    .line 319
    :cond_43
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->complete()Z

    move-result v0

    if-eqz v0, :cond_50

    .line 320
    iget-object v0, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    iget-object v4, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_50
    .catchall {:try_start_25 .. :try_end_50} :catchall_196

    .line 321
    :cond_50
    :try_start_50
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_19c

    return-void

    .line 234
    :cond_54
    :try_start_54
    iget-object v7, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->macdef:Ljava/lang/String;

    if-eqz v7, :cond_7d

    iget-object v7, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->macbody:Ljava/lang/String;

    if-nez v7, :cond_7d

    .line 235
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_65

    .line 236
    iput-object v5, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->macbody:Ljava/lang/String;

    goto :goto_32

    .line 240
    :cond_65
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_33

    .line 244
    :cond_7d
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->reset(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 245
    :goto_80
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_87

    goto :goto_33

    .line 246
    :cond_87
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "#"

    .line 247
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_9d

    .line 248
    invoke-virtual {v4, v0}, Ljava/util/regex/Matcher;->reset(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    goto :goto_80

    .line 251
    :cond_9d
    sget-object v7, Lorg/eclipse/jgit/transport/NetRC;->STATE:Ljava/util/TreeMap;

    invoke-virtual {v7, v6}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/transport/NetRC$State;

    if-nez v6, :cond_a9

    .line 253
    sget-object v6, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

    .line 255
    :cond_a9
    invoke-static {}, Lorg/eclipse/jgit/transport/NetRC;->$SWITCH_TABLE$org$eclipse$jgit$transport$NetRC$State()[I

    move-result-object v7

    invoke-virtual {v6}, Lorg/eclipse/jgit/transport/NetRC$State;->ordinal()I

    move-result v6

    aget v6, v7, v6

    packed-switch v6, :pswitch_data_1ae

    goto :goto_80

    .line 294
    :pswitch_b7
    iget-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->macdef:Ljava/lang/String;

    if-eqz v6, :cond_cd

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->complete()Z

    move-result v6

    if-eqz v6, :cond_cd

    .line 295
    iget-object v6, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    iget-object v7, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    new-instance v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;-><init>()V

    .line 298
    :cond_cd
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_d9

    .line 299
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->macdef:Ljava/lang/String;

    .line 300
    :cond_d9
    sget-object v6, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

    goto :goto_80

    .line 259
    :pswitch_dc
    iget-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->account:Ljava/lang/String;

    if-eqz v6, :cond_f2

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->complete()Z

    move-result v6

    if-eqz v6, :cond_f2

    .line 260
    iget-object v6, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    iget-object v7, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    new-instance v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;-><init>()V

    .line 263
    :cond_f2
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_fe

    .line 264
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->account:Ljava/lang/String;

    .line 265
    :cond_fe
    sget-object v6, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

    goto/16 :goto_80

    .line 286
    :pswitch_102
    iget-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    if-eqz v6, :cond_118

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->complete()Z

    move-result v6

    if-eqz v6, :cond_118

    .line 287
    iget-object v6, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    iget-object v7, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    new-instance v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;-><init>()V

    :cond_118
    const-string v6, "default"

    .line 290
    iput-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    .line 291
    sget-object v6, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

    goto/16 :goto_80

    .line 277
    :pswitch_120
    iget-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->password:[C

    if-eqz v6, :cond_136

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->complete()Z

    move-result v6

    if-eqz v6, :cond_136

    .line 278
    iget-object v6, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    iget-object v7, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    new-instance v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;-><init>()V

    .line 281
    :cond_136
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_146

    .line 282
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    iput-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->password:[C

    .line 283
    :cond_146
    sget-object v6, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

    goto/16 :goto_80

    .line 268
    :pswitch_14a
    iget-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->login:Ljava/lang/String;

    if-eqz v6, :cond_160

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->complete()Z

    move-result v6

    if-eqz v6, :cond_160

    .line 269
    iget-object v6, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    iget-object v7, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    new-instance v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;-><init>()V

    .line 272
    :cond_160
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_16c

    .line 273
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->login:Ljava/lang/String;

    .line 274
    :cond_16c
    sget-object v6, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

    goto/16 :goto_80

    .line 303
    :pswitch_170
    iget-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    if-eqz v6, :cond_186

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->complete()Z

    move-result v6

    if-eqz v6, :cond_186

    .line 304
    iget-object v6, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    iget-object v7, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    new-instance v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;-><init>()V

    .line 307
    :cond_186
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_192

    .line 308
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    .line 309
    :cond_192
    sget-object v6, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;
    :try_end_194
    .catchall {:try_start_54 .. :try_end_194} :catchall_196

    goto/16 :goto_80

    :catchall_196
    move-exception v0

    move-object v1, v0

    .line 321
    :try_start_198
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    throw v1
    :try_end_19c
    .catchall {:try_start_198 .. :try_end_19c} :catchall_19c

    :catchall_19c
    move-exception v0

    if-eqz v1, :cond_1a5

    if-eq v1, v0, :cond_1a4

    :try_start_1a1
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1a4
    move-object v0, v1

    :cond_1a5
    throw v0
    :try_end_1a6
    .catch Ljava/io/IOException; {:try_start_1a1 .. :try_end_1a6} :catch_1a6

    :catch_1a6
    move-exception v0

    .line 322
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    nop

    :pswitch_data_1ae
    .packed-switch 0x2
        :pswitch_170
        :pswitch_14a
        :pswitch_120
        :pswitch_102
        :pswitch_dc
        :pswitch_b7
    .end packed-switch
.end method


# virtual methods
.method public getEntries()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;",
            ">;"
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getEntry(Ljava/lang/String;)Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;
    .registers 5

    .line 191
    iget-object v0, p0, Lorg/eclipse/jgit/transport/NetRC;->netrc:Ljava/io/File;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    .line 194
    :cond_6
    iget-object v0, p0, Lorg/eclipse/jgit/transport/NetRC;->lastModified:Ljava/time/Instant;

    .line 195
    sget-object v1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/NetRC;->netrc:Ljava/io/File;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/Instant;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 196
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/NetRC;->parse()V

    .line 199
    :cond_19
    iget-object v0, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    if-nez p1, :cond_2d

    .line 202
    iget-object p1, p0, Lorg/eclipse/jgit/transport/NetRC;->hosts:Ljava/util/Map;

    const-string v0, "default"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    :cond_2d
    return-object p1
.end method

###### Class org.eclipse.jgit.transport.NetRC.AnonymousClass1 (org.eclipse.jgit.transport.NetRC$1)
.class Lorg/eclipse/jgit/transport/NetRC$1;
.super Ljava/util/TreeMap;
.source "NetRC.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/NetRC;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/TreeMap<",
        "Ljava/lang/String;",
        "Lorg/eclipse/jgit/transport/NetRC$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x3b7a9d319d52c2d6L


# direct methods
.method constructor <init>()V
    .registers 3

    .line 134
    invoke-direct {p0}, Ljava/util/TreeMap;-><init>()V

    const-string v0, "machine"

    .line 137
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->MACHINE:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/NetRC$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "login"

    .line 138
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->LOGIN:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/NetRC$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "password"

    .line 139
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->PASSWORD:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/NetRC$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "default"

    .line 140
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->DEFAULT:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/NetRC$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "account"

    .line 141
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->ACCOUNT:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/NetRC$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "macdef"

    .line 142
    sget-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->MACDEF:Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/NetRC$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class org.eclipse.jgit.transport.NetRC.NetRCEntry (org.eclipse.jgit.transport.NetRC$NetRCEntry)
.class public Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;
.super Ljava/lang/Object;
.source "NetRC.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/NetRC;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NetRCEntry"
.end annotation


# instance fields
.field public account:Ljava/lang/String;

.field public login:Ljava/lang/String;

.field public macbody:Ljava/lang/String;

.field public macdef:Ljava/lang/String;

.field public machine:Ljava/lang/String;

.field public password:[C


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method complete()Z
    .registers 2

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->login:Ljava/lang/String;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->password:[C

    if-eqz v0, :cond_e

    iget-object v0, p0, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->machine:Ljava/lang/String;

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.transport.NetRC.State (org.eclipse.jgit.transport.NetRC$State)
.class final enum Lorg/eclipse/jgit/transport/NetRC$State;
.super Ljava/lang/Enum;
.source "NetRC.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/NetRC;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/NetRC$State;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ACCOUNT:Lorg/eclipse/jgit/transport/NetRC$State;

.field public static final enum COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

.field public static final enum DEFAULT:Lorg/eclipse/jgit/transport/NetRC$State;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/NetRC$State;

.field public static final enum LOGIN:Lorg/eclipse/jgit/transport/NetRC$State;

.field public static final enum MACDEF:Lorg/eclipse/jgit/transport/NetRC$State;

.field public static final enum MACHINE:Lorg/eclipse/jgit/transport/NetRC$State;

.field public static final enum PASSWORD:Lorg/eclipse/jgit/transport/NetRC$State;


# direct methods
.method static constructor <clinit>()V
    .registers 15

    .line 147
    new-instance v0, Lorg/eclipse/jgit/transport/NetRC$State;

    const-string v1, "COMMAND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/NetRC$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/transport/NetRC$State;->COMMAND:Lorg/eclipse/jgit/transport/NetRC$State;

    new-instance v1, Lorg/eclipse/jgit/transport/NetRC$State;

    const-string v3, "MACHINE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/NetRC$State;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/transport/NetRC$State;->MACHINE:Lorg/eclipse/jgit/transport/NetRC$State;

    new-instance v3, Lorg/eclipse/jgit/transport/NetRC$State;

    const-string v5, "LOGIN"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/NetRC$State;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/eclipse/jgit/transport/NetRC$State;->LOGIN:Lorg/eclipse/jgit/transport/NetRC$State;

    new-instance v5, Lorg/eclipse/jgit/transport/NetRC$State;

    const-string v7, "PASSWORD"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/transport/NetRC$State;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/eclipse/jgit/transport/NetRC$State;->PASSWORD:Lorg/eclipse/jgit/transport/NetRC$State;

    new-instance v7, Lorg/eclipse/jgit/transport/NetRC$State;

    const-string v9, "DEFAULT"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/transport/NetRC$State;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lorg/eclipse/jgit/transport/NetRC$State;->DEFAULT:Lorg/eclipse/jgit/transport/NetRC$State;

    new-instance v9, Lorg/eclipse/jgit/transport/NetRC$State;

    const-string v11, "ACCOUNT"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/transport/NetRC$State;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lorg/eclipse/jgit/transport/NetRC$State;->ACCOUNT:Lorg/eclipse/jgit/transport/NetRC$State;

    new-instance v11, Lorg/eclipse/jgit/transport/NetRC$State;

    const-string v13, "MACDEF"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/eclipse/jgit/transport/NetRC$State;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lorg/eclipse/jgit/transport/NetRC$State;->MACDEF:Lorg/eclipse/jgit/transport/NetRC$State;

    const/4 v13, 0x7

    new-array v13, v13, [Lorg/eclipse/jgit/transport/NetRC$State;

    aput-object v0, v13, v2

    aput-object v1, v13, v4

    aput-object v3, v13, v6

    aput-object v5, v13, v8

    aput-object v7, v13, v10

    aput-object v9, v13, v12

    aput-object v11, v13, v14

    .line 146
    sput-object v13, Lorg/eclipse/jgit/transport/NetRC$State;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/NetRC$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 146
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/NetRC$State;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/NetRC$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/NetRC$State;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/NetRC$State;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/NetRC$State;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/NetRC$State;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/NetRC$State;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
