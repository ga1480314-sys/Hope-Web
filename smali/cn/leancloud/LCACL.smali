###### Class cn.leancloud.LCACL (cn.leancloud.LCACL)
.class public Lcn/leancloud/LCACL;
.super Ljava/lang/Object;
.source "LCACL.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCACL$Permissions;
    }
.end annotation


# static fields
.field private static final KEY_READ_PERMISSION:Ljava/lang/String; = "read"

.field private static final KEY_WRITE_PERMISSION:Ljava/lang/String; = "write"

.field private static final PUBLIC_KEY:Ljava/lang/String; = "*"

.field private static final ROLE_PREFIX:Ljava/lang/String; = "role:"


# instance fields
.field private final permissionsById:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCACL$Permissions;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCACL;)V
    .registers 3

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    .line 115
    iget-object p1, p1, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCUser;)V
    .registers 3

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    const/4 v0, 0x1

    .line 123
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCACL;->setReadAccess(Lcn/leancloud/LCUser;Z)V

    .line 124
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCACL;->setWriteAccess(Lcn/leancloud/LCUser;Z)V

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/json/JSONObject;)V
    .registers 6

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    if-eqz p1, :cond_3f

    .line 84
    invoke-virtual {p1}, Lcn/leancloud/json/JSONObject;->entrySet()Ljava/util/Set;

    move-result-object p1

    .line 85
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_14
    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 86
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_14

    .line 87
    instance-of v1, v1, Ljava/util/HashMap;

    if-eqz v1, :cond_14

    .line 88
    iget-object v1, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    new-instance v3, Lcn/leancloud/LCACL$Permissions;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-direct {v3, v0}, Lcn/leancloud/LCACL$Permissions;-><init>(Ljava/util/HashMap;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    :cond_3f
    return-void
.end method

.method public constructor <init>(Ljava/util/HashMap;)V
    .registers 6

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    if-eqz p1, :cond_3f

    .line 100
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    .line 101
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_14
    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 102
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_14

    .line 103
    instance-of v1, v1, Ljava/util/HashMap;

    if-eqz v1, :cond_14

    .line 104
    iget-object v1, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    new-instance v3, Lcn/leancloud/LCACL$Permissions;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-direct {v3, v0}, Lcn/leancloud/LCACL$Permissions;-><init>(Ljava/util/HashMap;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    :cond_3f
    return-void
.end method

.method private setPermissionsIfNonEmpty(Ljava/lang/String;ZZ)V
    .registers 6

    if-nez p2, :cond_a

    if-nez p3, :cond_a

    .line 159
    iget-object p2, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    .line 161
    :cond_a
    iget-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    new-instance v1, Lcn/leancloud/LCACL$Permissions;

    invoke-direct {v1, p2, p3}, Lcn/leancloud/LCACL$Permissions;-><init>(ZZ)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_14
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    .line 138
    :cond_4
    instance-of v0, p1, Lcn/leancloud/LCACL;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 139
    :cond_a
    check-cast p1, Lcn/leancloud/LCACL;

    .line 140
    invoke-virtual {p0}, Lcn/leancloud/LCACL;->getPermissionsById()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lcn/leancloud/LCACL;->getPermissionsById()Ljava/util/Map;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getPermissionsById()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCACL$Permissions;",
            ">;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    return-object v0
.end method

.method public getPublicReadAccess()Z
    .registers 2

    const-string v0, "*"

    .line 178
    invoke-virtual {p0, v0}, Lcn/leancloud/LCACL;->getReadAccess(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getPublicWriteAccess()Z
    .registers 2

    const-string v0, "*"

    .line 194
    invoke-virtual {p0, v0}, Lcn/leancloud/LCACL;->getWriteAccess(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getReadAccess(Lcn/leancloud/LCUser;)Z
    .registers 3

    if-eqz p1, :cond_16

    .line 274
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_16

    .line 277
    :cond_d
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/LCACL;->getReadAccess(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_16
    :goto_16
    const/4 p1, 0x0

    return p1
.end method

.method public getReadAccess(Ljava/lang/String;)Z
    .registers 4

    .line 218
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 221
    :cond_8
    iget-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCACL$Permissions;

    if-eqz p1, :cond_19

    .line 222
    invoke-virtual {p1}, Lcn/leancloud/LCACL$Permissions;->getReadPermission()Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 v1, 0x1

    :cond_19
    return v1
.end method

.method public getRoleReadAccess(Ljava/lang/String;)Z
    .registers 4

    .line 327
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    .line 330
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "role:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/LCACL;->getReadAccess(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getRoleWriteAccess(Ljava/lang/String;)Z
    .registers 4

    .line 353
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    .line 356
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "role:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/LCACL;->getWriteAccess(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getWriteAccess(Lcn/leancloud/LCUser;)Z
    .registers 3

    if-eqz p1, :cond_16

    .line 301
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_16

    .line 304
    :cond_d
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/LCACL;->getWriteAccess(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_16
    :goto_16
    const/4 p1, 0x0

    return p1
.end method

.method public getWriteAccess(Ljava/lang/String;)Z
    .registers 4

    .line 246
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 249
    :cond_8
    iget-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCACL$Permissions;

    if-eqz p1, :cond_19

    .line 250
    invoke-virtual {p1}, Lcn/leancloud/LCACL$Permissions;->getWritePermission()Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 v1, 0x1

    :cond_19
    return v1
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 145
    invoke-virtual {p0}, Lcn/leancloud/LCACL;->getPermissionsById()Ljava/util/Map;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public setPublicReadAccess(Z)V
    .registers 3

    const-string v0, "*"

    .line 170
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCACL;->setReadAccess(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPublicWriteAccess(Z)V
    .registers 3

    const-string v0, "*"

    .line 186
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCACL;->setWriteAccess(Ljava/lang/String;Z)V

    return-void
.end method

.method public setReadAccess(Lcn/leancloud/LCUser;Z)V
    .registers 4

    if-eqz p1, :cond_14

    .line 259
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 262
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCACL;->setReadAccess(Ljava/lang/String;Z)V

    return-void

    .line 260
    :cond_14
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "cannot setRead/WriteAccess for a user with null id"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setReadAccess(Ljava/lang/String;Z)V
    .registers 4

    .line 203
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 206
    invoke-virtual {p0, p1}, Lcn/leancloud/LCACL;->getWriteAccess(Ljava/lang/String;)Z

    move-result v0

    .line 207
    invoke-direct {p0, p1, p2, v0}, Lcn/leancloud/LCACL;->setPermissionsIfNonEmpty(Ljava/lang/String;ZZ)V

    return-void

    .line 204
    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "cannot setRead/WriteAccess for null userId"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRoleReadAccess(Ljava/lang/String;Z)V
    .registers 5

    .line 313
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "role:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCACL;->setReadAccess(Ljava/lang/String;Z)V

    return-void

    .line 314
    :cond_19
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "cannot setRead/WriteAccess to a empty role"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRoleWriteAccess(Ljava/lang/String;Z)V
    .registers 5

    .line 339
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "role:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCACL;->setWriteAccess(Ljava/lang/String;Z)V

    return-void

    .line 340
    :cond_19
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "cannot setRead/WriteAccess to a empty role"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setWriteAccess(Lcn/leancloud/LCUser;Z)V
    .registers 4

    if-eqz p1, :cond_14

    .line 286
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 289
    invoke-virtual {p1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCACL;->setWriteAccess(Ljava/lang/String;Z)V

    return-void

    .line 287
    :cond_14
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "cannot setRead/WriteAccess for a user with null id"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setWriteAccess(Ljava/lang/String;Z)V
    .registers 4

    .line 231
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 234
    invoke-virtual {p0, p1}, Lcn/leancloud/LCACL;->getReadAccess(Ljava/lang/String;)Z

    move-result v0

    .line 235
    invoke-direct {p0, p1, v0, p2}, Lcn/leancloud/LCACL;->setPermissionsIfNonEmpty(Ljava/lang/String;ZZ)V

    return-void

    .line 232
    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "cannot setRead/WriteAccess for null userId"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toJSONObject()Lcn/leancloud/json/JSONObject;
    .registers 2

    .line 153
    iget-object v0, p0, Lcn/leancloud/LCACL;->permissionsById:Ljava/util/Map;

    invoke-static {v0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-static {v0}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.LCACL.Permissions (cn.leancloud.LCACL$Permissions)
.class public Lcn/leancloud/LCACL$Permissions;
.super Ljava/util/HashMap;
.source "LCACL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCACL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Permissions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCACL$Permissions;)V
    .registers 5

    .line 51
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_6

    return-void

    .line 55
    :cond_6
    invoke-virtual {p1}, Lcn/leancloud/LCACL$Permissions;->getReadPermission()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_16

    const-string v0, "read"

    .line 56
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcn/leancloud/LCACL$Permissions;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    :cond_16
    invoke-virtual {p1}, Lcn/leancloud/LCACL$Permissions;->getWritePermission()Z

    move-result p1

    if-eqz p1, :cond_26

    const-string/jumbo p1, "write"

    .line 59
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCACL$Permissions;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26
    return-void
.end method

.method public constructor <init>(Ljava/util/HashMap;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_6

    return-void

    :cond_6
    const-string v0, "read"

    .line 36
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string/jumbo v2, "write"

    .line 37
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x0

    if-eqz v1, :cond_21

    .line 38
    instance-of v4, v1, Ljava/lang/Boolean;

    if-nez v4, :cond_1b

    goto :goto_21

    .line 41
    :cond_1b
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Lcn/leancloud/LCACL$Permissions;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    .line 39
    :cond_21
    :goto_21
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcn/leancloud/LCACL$Permissions;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_28
    if-eqz p1, :cond_35

    .line 43
    instance-of v0, p1, Ljava/lang/Boolean;

    if-nez v0, :cond_2f

    goto :goto_35

    .line 46
    :cond_2f
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, v2, p1}, Lcn/leancloud/LCACL$Permissions;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3c

    .line 44
    :cond_35
    :goto_35
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcn/leancloud/LCACL$Permissions;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3c
    return-void
.end method

.method public constructor <init>(ZZ)V
    .registers 4

    .line 22
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_e

    const-string v0, "read"

    .line 24
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCACL$Permissions;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e
    if-eqz p2, :cond_1a

    const-string/jumbo p1, "write"

    .line 27
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCACL$Permissions;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a
    return-void
.end method


# virtual methods
.method getReadPermission()Z
    .registers 3

    const-string v0, "read"

    .line 64
    invoke-virtual {p0, v0}, Lcn/leancloud/LCACL$Permissions;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 65
    invoke-virtual {p0, v0}, Lcn/leancloud/LCACL$Permissions;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method getWritePermission()Z
    .registers 3

    const-string/jumbo v0, "write"

    .line 71
    invoke-virtual {p0, v0}, Lcn/leancloud/LCACL$Permissions;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 72
    invoke-virtual {p0, v0}, Lcn/leancloud/LCACL$Permissions;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method
