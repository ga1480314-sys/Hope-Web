###### Class org.eclipse.jgit.lib.NullProgressMonitor (org.eclipse.jgit.lib.NullProgressMonitor)
.class public Lorg/eclipse/jgit/lib/NullProgressMonitor;
.super Ljava/lang/Object;
.source "NullProgressMonitor.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/ProgressMonitor;


# static fields
.field public static final INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    new-instance v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/NullProgressMonitor;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public beginTask(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public endTask()V
    .registers 1

    return-void
.end method

.method public isCancelled()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public start(I)V
    .registers 2

    return-void
.end method

.method public update(I)V
    .registers 2

    return-void
.end method
