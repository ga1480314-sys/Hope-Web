###### Class org.eclipse.jgit.transport.CredentialItem (org.eclipse.jgit.transport.CredentialItem)
.class public abstract Lorg/eclipse/jgit/transport/CredentialItem;
.super Ljava/lang/Object;
.source "CredentialItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;,
        Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;,
        Lorg/eclipse/jgit/transport/CredentialItem$Password;,
        Lorg/eclipse/jgit/transport/CredentialItem$StringType;,
        Lorg/eclipse/jgit/transport/CredentialItem$Username;,
        Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;
    }
.end annotation


# instance fields
.field private final promptText:Ljava/lang/String;

.field private final valueSecure:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lorg/eclipse/jgit/transport/CredentialItem;->promptText:Ljava/lang/String;

    .line 55
    iput-boolean p2, p0, Lorg/eclipse/jgit/transport/CredentialItem;->valueSecure:Z

    return-void
.end method


# virtual methods
.method public abstract clear()V
.end method

.method public getPromptText()Ljava/lang/String;
    .registers 2

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/transport/CredentialItem;->promptText:Ljava/lang/String;

    return-object v0
.end method

.method public isValueSecure()Z
    .registers 2

    .line 73
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/CredentialItem;->valueSecure:Z

    return v0
.end method

###### Class org.eclipse.jgit.transport.CredentialItem.CharArrayType (org.eclipse.jgit.transport.CredentialItem$CharArrayType)
.class public Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;
.super Lorg/eclipse/jgit/transport/CredentialItem;
.source "CredentialItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/CredentialItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CharArrayType"
.end annotation


# instance fields
.field private value:[C


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .line 143
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/CredentialItem;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 3

    .line 149
    iget-object v0, p0, Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;->value:[C

    if-eqz v0, :cond_b

    const/4 v1, 0x0

    .line 150
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([CC)V

    const/4 v0, 0x0

    .line 151
    iput-object v0, p0, Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;->value:[C

    :cond_b
    return-void
.end method

.method public getValue()[C
    .registers 2

    .line 166
    iget-object v0, p0, Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;->value:[C

    return-object v0
.end method

.method public setValue([C)V
    .registers 5

    .line 176
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;->clear()V

    if-eqz p1, :cond_f

    .line 179
    array-length v0, p1

    new-array v0, v0, [C

    iput-object v0, p0, Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;->value:[C

    .line 180
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_f
    return-void
.end method

.method public setValueNoCopy([C)V
    .registers 2

    .line 191
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;->clear()V

    .line 192
    iput-object p1, p0, Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;->value:[C

    return-void
.end method

###### Class org.eclipse.jgit.transport.CredentialItem.InformationalMessage (org.eclipse.jgit.transport.CredentialItem$InformationalMessage)
.class public Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;
.super Lorg/eclipse/jgit/transport/CredentialItem;
.source "CredentialItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/CredentialItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InformationalMessage"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 241
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/CredentialItem;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    return-void
.end method

###### Class org.eclipse.jgit.transport.CredentialItem.Password (org.eclipse.jgit.transport.CredentialItem$Password)
.class public Lorg/eclipse/jgit/transport/CredentialItem$Password;
.super Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;
.source "CredentialItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/CredentialItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Password"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 262
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->credentialPassword:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x1

    .line 272
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/CredentialItem$CharArrayType;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.CredentialItem.StringType (org.eclipse.jgit.transport.CredentialItem$StringType)
.class public Lorg/eclipse/jgit/transport/CredentialItem$StringType;
.super Lorg/eclipse/jgit/transport/CredentialItem;
.source "CredentialItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/CredentialItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StringType"
.end annotation


# instance fields
.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .line 104
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/CredentialItem;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 109
    iput-object v0, p0, Lorg/eclipse/jgit/transport/CredentialItem$StringType;->value:Ljava/lang/String;

    return-void
.end method

.method public getValue()Ljava/lang/String;
    .registers 2

    .line 114
    iget-object v0, p0, Lorg/eclipse/jgit/transport/CredentialItem$StringType;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 2

    .line 122
    iput-object p1, p0, Lorg/eclipse/jgit/transport/CredentialItem$StringType;->value:Ljava/lang/String;

    return-void
.end method

###### Class org.eclipse.jgit.transport.CredentialItem.Username (org.eclipse.jgit.transport.CredentialItem$Username)
.class public Lorg/eclipse/jgit/transport/CredentialItem$Username;
.super Lorg/eclipse/jgit/transport/CredentialItem$StringType;
.source "CredentialItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/CredentialItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Username"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 254
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->credentialUsername:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/transport/CredentialItem$StringType;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.CredentialItem.YesNoType (org.eclipse.jgit.transport.CredentialItem$YesNoType)
.class public Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;
.super Lorg/eclipse/jgit/transport/CredentialItem;
.source "CredentialItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/CredentialItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "YesNoType"
.end annotation


# instance fields
.field private value:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 209
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/CredentialItem;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 214
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;->value:Z

    return-void
.end method

.method public getValue()Z
    .registers 2

    .line 219
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;->value:Z

    return v0
.end method

.method public setValue(Z)V
    .registers 2

    .line 228
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/CredentialItem$YesNoType;->value:Z

    return-void
.end method
