###### Class org.eclipse.jgit.util.io.DisabledOutputStream (org.eclipse.jgit.util.io.DisabledOutputStream)
.class public final Lorg/eclipse/jgit/util/io/DisabledOutputStream;
.super Ljava/io/OutputStream;
.source "DisabledOutputStream.java"


# static fields
.field public static final INSTANCE:Lorg/eclipse/jgit/util/io/DisabledOutputStream;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    new-instance v0, Lorg/eclipse/jgit/util/io/DisabledOutputStream;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/io/DisabledOutputStream;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/io/DisabledOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/DisabledOutputStream;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public write(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->writingNotPermitted:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
