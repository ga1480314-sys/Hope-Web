###### Class org.eclipse.jgit.util.SignatureUtils (org.eclipse.jgit.util.SignatureUtils)
.class public final Lorg/eclipse/jgit/util/SignatureUtils;
.super Ljava/lang/Object;
.source "SignatureUtils.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static toString(Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/util/GitDateFormatter;)Ljava/lang/String;
    .registers 9

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 47
    new-instance v1, Lorg/eclipse/jgit/lib/PersonIdent;

    .line 48
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->getCreationDate()Ljava/util/Date;

    move-result-object v2

    .line 47
    invoke-direct {v1, p1, v2}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/PersonIdent;Ljava/util/Date;)V

    .line 49
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->verifySignatureMade:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    .line 50
    invoke-virtual {p2, v1}, Lorg/eclipse/jgit/util/GitDateFormatter;->formatDate(Lorg/eclipse/jgit/lib/PersonIdent;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    aput-object p2, v3, v1

    .line 49
    invoke-static {p1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    .line 51
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 53
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->verifySignatureKey:Ljava/lang/String;

    new-array v3, v2, [Ljava/lang/Object;

    .line 54
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->getKeyFingerprint()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    .line 52
    invoke-static {p2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 56
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->getSigner()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_6a

    .line 58
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->verifySignatureIssuer:Ljava/lang/String;

    new-array v3, v2, [Ljava/lang/Object;

    .line 59
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->getSigner()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    .line 58
    invoke-static {p2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 57
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 63
    :cond_6a
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->getVerified()Z

    move-result p2

    if-eqz p2, :cond_84

    .line 64
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->isExpired()Z

    move-result p2

    if-eqz p2, :cond_7d

    .line 65
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->verifySignatureExpired:Ljava/lang/String;

    goto :goto_8a

    .line 67
    :cond_7d
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->verifySignatureGood:Ljava/lang/String;

    goto :goto_8a

    .line 70
    :cond_84
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->verifySignatureBad:Ljava/lang/String;

    :goto_8a
    new-array v3, v2, [Ljava/lang/Object;

    .line 72
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->getKeyUser()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {p2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    sget-object p2, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->UNKNOWN:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->getTrustLevel()Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    move-result-object v3

    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_d7

    .line 74
    new-instance p2, Ljava/lang/StringBuilder;

    const/16 v3, 0x20

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->verifySignatureTrust:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 76
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->getTrustLevel()Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$TrustLevel;->name()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v1

    .line 75
    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 74
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    :cond_d7
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 79
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 80
    invoke-static {p0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_ea

    .line 81
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 84
    :cond_ea
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
