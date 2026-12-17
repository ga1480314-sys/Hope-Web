###### Class org.eclipse.jgit.errors.StopWalkException (org.eclipse.jgit.errors.StopWalkException)
.class public Lorg/eclipse/jgit/errors/StopWalkException;
.super Ljava/lang/RuntimeException;
.source "StopWalkException.java"


# static fields
.field public static final INSTANCE:Lorg/eclipse/jgit/errors/StopWalkException;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    new-instance v0, Lorg/eclipse/jgit/errors/StopWalkException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/StopWalkException;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/errors/StopWalkException;->INSTANCE:Lorg/eclipse/jgit/errors/StopWalkException;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    return-void
.end method
