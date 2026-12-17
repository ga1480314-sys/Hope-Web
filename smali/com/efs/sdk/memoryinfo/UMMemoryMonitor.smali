###### Class com.efs.sdk.memoryinfo.UMMemoryMonitor (com.efs.sdk.memoryinfo.UMMemoryMonitor)
.class public Lcom/efs/sdk/memoryinfo/UMMemoryMonitor;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final F:Lcom/efs/sdk/memoryinfo/d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 10
    new-instance v0, Lcom/efs/sdk/memoryinfo/d;

    invoke-direct {v0}, Lcom/efs/sdk/memoryinfo/d;-><init>()V

    sput-object v0, Lcom/efs/sdk/memoryinfo/UMMemoryMonitor;->F:Lcom/efs/sdk/memoryinfo/d;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Lcom/efs/sdk/memoryinfo/UMMemoryMonitorApi;
    .registers 1

    .line 13
    sget-object v0, Lcom/efs/sdk/memoryinfo/UMMemoryMonitor;->F:Lcom/efs/sdk/memoryinfo/d;

    return-object v0
.end method
