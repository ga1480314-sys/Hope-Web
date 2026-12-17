###### Class org.eclipse.jgit.internal.storage.pack.CachedPackUriProvider (org.eclipse.jgit.internal.storage.pack.CachedPackUriProvider)
.class public interface abstract Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;
.super Ljava/lang/Object;
.source "CachedPackUriProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;
    }
.end annotation


# virtual methods
.method public abstract getInfo(Lorg/eclipse/jgit/internal/storage/pack/CachedPack;Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPack;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end method

###### Class org.eclipse.jgit.internal.storage.pack.CachedPackUriProvider.PackInfo (org.eclipse.jgit.internal.storage.pack.CachedPackUriProvider$PackInfo)
.class public Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;
.super Ljava/lang/Object;
.source "CachedPackUriProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PackInfo"
.end annotation


# instance fields
.field private final hash:Ljava/lang/String;

.field private final size:J

.field private final uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 5

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;->hash:Ljava/lang/String;

    .line 60
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;->uri:Ljava/lang/String;

    .line 61
    iput-wide p3, p0, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;->size:J

    return-void
.end method


# virtual methods
.method public getHash()Ljava/lang/String;
    .registers 2

    .line 68
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;->hash:Ljava/lang/String;

    return-object v0
.end method

.method public getSize()J
    .registers 3

    .line 82
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;->size:J

    return-wide v0
.end method

.method public getUri()Ljava/lang/String;
    .registers 2

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider$PackInfo;->uri:Ljava/lang/String;

    return-object v0
.end method
