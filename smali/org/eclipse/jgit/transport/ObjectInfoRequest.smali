###### Class org.eclipse.jgit.transport.ObjectInfoRequest (org.eclipse.jgit.transport.ObjectInfoRequest)
.class public final Lorg/eclipse/jgit/transport/ObjectInfoRequest;
.super Ljava/lang/Object;
.source "ObjectInfoRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;
    }
.end annotation


# instance fields
.field private final objectIDs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ObjectInfoRequest;->objectIDs:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Lorg/eclipse/jgit/transport/ObjectInfoRequest;)V
    .registers 3

    .line 33
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/ObjectInfoRequest;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static builder()Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;
    .registers 2

    .line 44
    new-instance v0, Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;-><init>(Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;)V

    return-object v0
.end method


# virtual methods
.method public getObjectIDs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ObjectInfoRequest;->objectIDs:Ljava/util/List;

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.ObjectInfoRequest.Builder (org.eclipse.jgit.transport.ObjectInfoRequest$Builder)
.class public final Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;
.super Ljava/lang/Object;
.source "ObjectInfoRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ObjectInfoRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private objectIDs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;->objectIDs:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;)V
    .registers 2

    .line 51
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lorg/eclipse/jgit/transport/ObjectInfoRequest;
    .registers 4

    .line 65
    new-instance v0, Lorg/eclipse/jgit/transport/ObjectInfoRequest;

    .line 66
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;->objectIDs:Ljava/util/List;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    .line 65
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/ObjectInfoRequest;-><init>(Ljava/util/List;Lorg/eclipse/jgit/transport/ObjectInfoRequest;)V

    return-object v0
.end method

.method public setObjectIDs(Ljava/util/List;)Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)",
            "Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;->objectIDs:Ljava/util/List;

    return-object p0
.end method
