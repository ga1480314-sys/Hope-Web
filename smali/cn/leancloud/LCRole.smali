###### Class cn.leancloud.LCRole (cn.leancloud.LCRole)
.class public Lcn/leancloud/LCRole;
.super Lcn/leancloud/LCObject;
.source "LCRole.java"


# annotations
.annotation runtime Lcn/leancloud/annotation/LCClassName;
    value = "_Role"
.end annotation


# static fields
.field private static final ATTR_NAME:Ljava/lang/String; = "name"

.field public static final CLASS_NAME:Ljava/lang/String; = "_Role"

.field private static final RELATION_ROLE_NAME:Ljava/lang/String; = "roles"

.field private static final RELATION_USER_NAME:Ljava/lang/String; = "users"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "_Role"

    .line 13
    invoke-direct {p0, v0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const-string v0, "_Role"

    .line 16
    invoke-direct {p0, v0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    const-string v0, "name"

    .line 17
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCRole;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcn/leancloud/LCACL;)V
    .registers 3

    .line 20
    invoke-direct {p0, p1}, Lcn/leancloud/LCRole;-><init>(Ljava/lang/String;)V

    .line 21
    iput-object p2, p0, Lcn/leancloud/LCRole;->acl:Lcn/leancloud/LCACL;

    return-void
.end method

.method public static getQuery()Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/leancloud/LCQuery<",
            "Lcn/leancloud/LCRole;",
            ">;"
        }
    .end annotation

    .line 33
    new-instance v0, Lcn/leancloud/LCQuery;

    const-string v1, "_Role"

    invoke-direct {v0, v1}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "name"

    .line 29
    invoke-virtual {p0, v0}, Lcn/leancloud/LCRole;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRoles()Lcn/leancloud/LCRelation;
    .registers 2

    const-string v0, "roles"

    .line 37
    invoke-super {p0, v0}, Lcn/leancloud/LCObject;->getRelation(Ljava/lang/String;)Lcn/leancloud/LCRelation;

    move-result-object v0

    return-object v0
.end method

.method public getUsers()Lcn/leancloud/LCRelation;
    .registers 2

    const-string/jumbo v0, "users"

    .line 41
    invoke-super {p0, v0}, Lcn/leancloud/LCObject;->getRelation(Ljava/lang/String;)Lcn/leancloud/LCRelation;

    move-result-object v0

    return-object v0
.end method

.method public setName(Ljava/lang/String;)V
    .registers 3

    const-string v0, "name"

    .line 25
    invoke-super {p0, v0, p1}, Lcn/leancloud/LCObject;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
