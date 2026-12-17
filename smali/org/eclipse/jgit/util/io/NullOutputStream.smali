###### Class org.eclipse.jgit.util.io.NullOutputStream (org.eclipse.jgit.util.io.NullOutputStream)
.class public Lorg/eclipse/jgit/util/io/NullOutputStream;
.super Ljava/io/OutputStream;
.source "NullOutputStream.java"


# static fields
.field public static final INSTANCE:Lorg/eclipse/jgit/util/io/NullOutputStream;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    new-instance v0, Lorg/eclipse/jgit/util/io/NullOutputStream;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/io/NullOutputStream;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/io/NullOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/NullOutputStream;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public write(I)V
    .registers 2

    return-void
.end method

.method public write([B)V
    .registers 2

    return-void
.end method

.method public write([BII)V
    .registers 4

    return-void
.end method
