###### Class org.eclipse.jgit.revwalk.FooterKey (org.eclipse.jgit.revwalk.FooterKey)
.class public final Lorg/eclipse/jgit/revwalk/FooterKey;
.super Ljava/lang/Object;
.source "FooterKey.java"


# static fields
.field public static final ACKED_BY:Lorg/eclipse/jgit/revwalk/FooterKey;

.field public static final CC:Lorg/eclipse/jgit/revwalk/FooterKey;

.field public static final SIGNED_OFF_BY:Lorg/eclipse/jgit/revwalk/FooterKey;


# instance fields
.field private final name:Ljava/lang/String;

.field final raw:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 22
    new-instance v0, Lorg/eclipse/jgit/revwalk/FooterKey;

    const-string v1, "Signed-off-by"

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/FooterKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/FooterKey;->SIGNED_OFF_BY:Lorg/eclipse/jgit/revwalk/FooterKey;

    .line 25
    new-instance v0, Lorg/eclipse/jgit/revwalk/FooterKey;

    const-string v1, "Acked-by"

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/FooterKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/FooterKey;->ACKED_BY:Lorg/eclipse/jgit/revwalk/FooterKey;

    .line 28
    new-instance v0, Lorg/eclipse/jgit/revwalk/FooterKey;

    const-string v1, "CC"

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/FooterKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/FooterKey;->CC:Lorg/eclipse/jgit/revwalk/FooterKey;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/FooterKey;->name:Ljava/lang/String;

    .line 42
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/FooterKey;->raw:[B

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 51
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FooterKey;->name:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FooterKey["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/FooterKey;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
