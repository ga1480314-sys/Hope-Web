###### Class textwarrior.common.EncodingScheme (textwarrior.common.EncodingScheme)
.class public Ltextwarrior/common/EncodingScheme;
.super Ljava/lang/Object;
.source "EncodingScheme.java"


# static fields
.field private static final ALIAS_LINE_BREAK_AUTO:Ljava/lang/String; = "Auto"

.field private static final ALIAS_LINE_BREAK_CR:Ljava/lang/String; = "Mac OS 9"

.field private static final ALIAS_LINE_BREAK_CRLF:Ljava/lang/String; = "Windows / Symbian / webOS"

.field private static final ALIAS_LINE_BREAK_LF:Ljava/lang/String; = "Android / BlackBerry / iOS / Linux / Mac"

.field private static final ALIAS_TEXT_ENCODING_AUTO:Ljava/lang/String; = "Auto"

.field private static final ALIAS_TEXT_ENCODING_LATIN1:Ljava/lang/String; = "Latin-1"

.field private static final ALIAS_TEXT_ENCODING_UTF16BE:Ljava/lang/String; = "UTF-16BE"

.field private static final ALIAS_TEXT_ENCODING_UTF16LE:Ljava/lang/String; = "UTF-16LE"

.field private static final ALIAS_TEXT_ENCODING_UTF8:Ljava/lang/String; = "UTF-8"

.field public static final LINE_BREAK_AUTO:Ljava/lang/String; = "Auto"

.field public static final LINE_BREAK_CR:Ljava/lang/String; = "Mac OS 9"

.field public static final LINE_BREAK_CRLF:Ljava/lang/String; = "Windows"

.field public static final LINE_BREAK_LF:Ljava/lang/String; = "Unix"

.field public static final TEXT_ENCODING_AUTO:Ljava/lang/String; = "Auto"

.field public static final TEXT_ENCODING_LATIN1:Ljava/lang/String; = "ISO-8859-1"

.field public static final TEXT_ENCODING_UTF16BE:Ljava/lang/String; = "UTF-16BE"

.field public static final TEXT_ENCODING_UTF16LE:Ljava/lang/String; = "UTF-16LE"

.field public static final TEXT_ENCODING_UTF8:Ljava/lang/String; = "UTF-8"

.field public static final encodingSchemes:[Ljava/lang/String;

.field public static final encodingSchemesAliases:[Ljava/lang/String;

.field public static final lineTerminators:[Ljava/lang/String;

.field public static final lineTerminatorsAliases:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const-string v0, "Auto"

    const-string v1, "Unix"

    const-string v2, "Windows"

    const-string v3, "Mac OS 9"

    .line 41
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ltextwarrior/common/EncodingScheme;->lineTerminators:[Ljava/lang/String;

    const-string v1, "Android / BlackBerry / iOS / Linux / Mac"

    const-string v2, "Windows / Symbian / webOS"

    .line 46
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ltextwarrior/common/EncodingScheme;->lineTerminatorsAliases:[Ljava/lang/String;

    const-string v1, "ISO-8859-1"

    const-string v2, "UTF-8"

    const-string v3, "UTF-16BE"

    const-string v4, "UTF-16LE"

    .line 51
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ltextwarrior/common/EncodingScheme;->encodingSchemes:[Ljava/lang/String;

    const-string v1, "Latin-1"

    .line 56
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ltextwarrior/common/EncodingScheme;->encodingSchemesAliases:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
