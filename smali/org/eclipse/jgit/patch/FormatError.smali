###### Class org.eclipse.jgit.patch.FormatError (org.eclipse.jgit.patch.FormatError)
.class public Lorg/eclipse/jgit/patch/FormatError;
.super Ljava/lang/Object;
.source "FormatError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/patch/FormatError$Severity;
    }
.end annotation


# instance fields
.field private final buf:[B

.field private final message:Ljava/lang/String;

.field private final offset:I

.field private final severity:Lorg/eclipse/jgit/patch/FormatError$Severity;


# direct methods
.method constructor <init>([BILorg/eclipse/jgit/patch/FormatError$Severity;Ljava/lang/String;)V
    .registers 5

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lorg/eclipse/jgit/patch/FormatError;->buf:[B

    .line 43
    iput p2, p0, Lorg/eclipse/jgit/patch/FormatError;->offset:I

    .line 44
    iput-object p3, p0, Lorg/eclipse/jgit/patch/FormatError;->severity:Lorg/eclipse/jgit/patch/FormatError$Severity;

    .line 45
    iput-object p4, p0, Lorg/eclipse/jgit/patch/FormatError;->message:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBuffer()[B
    .registers 2

    .line 72
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FormatError;->buf:[B

    return-object v0
.end method

.method public getLineText()Ljava/lang/String;
    .registers 5

    .line 90
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FormatError;->buf:[B

    iget v1, p0, Lorg/eclipse/jgit/patch/FormatError;->offset:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    .line 91
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v2, p0, Lorg/eclipse/jgit/patch/FormatError;->buf:[B

    iget v3, p0, Lorg/eclipse/jgit/patch/FormatError;->offset:I

    invoke-static {v1, v2, v3, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FormatError;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getOffset()I
    .registers 2

    .line 81
    iget v0, p0, Lorg/eclipse/jgit/patch/FormatError;->offset:I

    return v0
.end method

.method public getSeverity()Lorg/eclipse/jgit/patch/FormatError$Severity;
    .registers 2

    .line 54
    iget-object v0, p0, Lorg/eclipse/jgit/patch/FormatError;->severity:Lorg/eclipse/jgit/patch/FormatError$Severity;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 98
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FormatError;->getSeverity()Lorg/eclipse/jgit/patch/FormatError$Severity;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/patch/FormatError$Severity;->name()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": at offset "

    .line 99
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FormatError;->getOffset()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    .line 101
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FormatError;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n  in "

    .line 103
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    invoke-virtual {p0}, Lorg/eclipse/jgit/patch/FormatError;->getLineText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.patch.FormatError.Severity (org.eclipse.jgit.patch.FormatError$Severity)
.class public final enum Lorg/eclipse/jgit/patch/FormatError$Severity;
.super Ljava/lang/Enum;
.source "FormatError.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/patch/FormatError;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Severity"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/patch/FormatError$Severity;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/patch/FormatError$Severity;

.field public static final enum ERROR:Lorg/eclipse/jgit/patch/FormatError$Severity;

.field public static final enum WARNING:Lorg/eclipse/jgit/patch/FormatError$Severity;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 25
    new-instance v0, Lorg/eclipse/jgit/patch/FormatError$Severity;

    const-string v1, "WARNING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/patch/FormatError$Severity;-><init>(Ljava/lang/String;I)V

    .line 26
    sput-object v0, Lorg/eclipse/jgit/patch/FormatError$Severity;->WARNING:Lorg/eclipse/jgit/patch/FormatError$Severity;

    .line 28
    new-instance v1, Lorg/eclipse/jgit/patch/FormatError$Severity;

    const-string v3, "ERROR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/patch/FormatError$Severity;-><init>(Ljava/lang/String;I)V

    .line 29
    sput-object v1, Lorg/eclipse/jgit/patch/FormatError$Severity;->ERROR:Lorg/eclipse/jgit/patch/FormatError$Severity;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/patch/FormatError$Severity;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 24
    sput-object v3, Lorg/eclipse/jgit/patch/FormatError$Severity;->ENUM$VALUES:[Lorg/eclipse/jgit/patch/FormatError$Severity;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/patch/FormatError$Severity;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/patch/FormatError$Severity;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/patch/FormatError$Severity;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/patch/FormatError$Severity;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/patch/FormatError$Severity;->ENUM$VALUES:[Lorg/eclipse/jgit/patch/FormatError$Severity;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/patch/FormatError$Severity;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
