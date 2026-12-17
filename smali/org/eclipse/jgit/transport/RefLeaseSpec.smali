###### Class org.eclipse.jgit.transport.RefLeaseSpec (org.eclipse.jgit.transport.RefLeaseSpec)
.class public Lorg/eclipse/jgit/transport/RefLeaseSpec;
.super Ljava/lang/Object;
.source "RefLeaseSpec.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final expected:Ljava/lang/String;

.field private final ref:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RefLeaseSpec;->ref:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lorg/eclipse/jgit/transport/RefLeaseSpec;->expected:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getExpected()Ljava/lang/String;
    .registers 2

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefLeaseSpec;->expected:Ljava/lang/String;

    return-object v0
.end method

.method public getRef()Ljava/lang/String;
    .registers 2

    .line 48
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RefLeaseSpec;->ref:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 65
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefLeaseSpec;->getRef()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    .line 66
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 67
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefLeaseSpec;->getExpected()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
