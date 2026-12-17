###### Class org.apache.tools.ant.types.Assertions (org.apache.tools.ant.types.Assertions)
.class public Lorg/apache/tools/ant/types/Assertions;
.super Lorg/apache/tools/ant/types/DataType;
.source "Assertions.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/Assertions$BaseAssertion;,
        Lorg/apache/tools/ant/types/Assertions$DisabledAssertion;,
        Lorg/apache/tools/ant/types/Assertions$EnabledAssertion;
    }
.end annotation


# instance fields
.field private assertionList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/apache/tools/ant/types/Assertions$BaseAssertion;",
            ">;"
        }
    .end annotation
.end field

.field private enableSystemAssertions:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 68
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    return-void
.end method

.method private static addVmArgument(Lorg/apache/tools/ant/types/CommandlineJava;Ljava/lang/String;)V
    .registers 2

    .line 236
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/CommandlineJava;->createVmArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object p0

    .line 237
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method private getFinalReference()Lorg/apache/tools/ant/types/Assertions;
    .registers 3

    .line 131
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getRefid()Lorg/apache/tools/ant/types/Reference;

    move-result-object v0

    if-nez v0, :cond_7

    return-object p0

    .line 134
    :cond_7
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getRefid()Lorg/apache/tools/ant/types/Reference;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v0

    .line 135
    instance-of v1, v0, Lorg/apache/tools/ant/types/Assertions;

    if-eqz v1, :cond_1a

    .line 138
    check-cast v0, Lorg/apache/tools/ant/types/Assertions;

    return-object v0

    .line 136
    :cond_1a
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "reference is of wrong type"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getFinalSize()I
    .registers 3

    .line 156
    iget-object v0, p0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Lorg/apache/tools/ant/types/Assertions;->enableSystemAssertions:Ljava/lang/Boolean;

    if-eqz v1, :cond_c

    const/4 v1, 0x1

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    add-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public addDisable(Lorg/apache/tools/ant/types/Assertions$DisabledAssertion;)V
    .registers 3

    .line 95
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->checkChildrenAllowed()V

    .line 96
    iget-object v0, p0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addEnable(Lorg/apache/tools/ant/types/Assertions$EnabledAssertion;)V
    .registers 3

    .line 86
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->checkChildrenAllowed()V

    .line 87
    iget-object v0, p0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public applyAssertions(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    const-string v1, "Applying assertions"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 166
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Assertions;->getFinalReference()Lorg/apache/tools/ant/types/Assertions;

    move-result-object v0

    .line 168
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v3, v0, Lorg/apache/tools/ant/types/Assertions;->enableSystemAssertions:Ljava/lang/Boolean;

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 169
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    const-string v3, "Enabling system assertions"

    invoke-virtual {v1, v3, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    const-string v1, "-enablesystemassertions"

    .line 170
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 171
    :cond_27
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v3, v0, Lorg/apache/tools/ant/types/Assertions;->enableSystemAssertions:Ljava/lang/Boolean;

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 172
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    const-string v3, "disabling system assertions"

    invoke-virtual {v1, v3, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    const-string v1, "-disablesystemassertions"

    .line 173
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    :cond_3f
    :goto_3f
    iget-object v0, v0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_45
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;

    .line 178
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->toCommand()Ljava/lang/String;

    move-result-object v1

    .line 179
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "adding assertion "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 180
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_45

    :cond_6f
    return-void
.end method

.method public applyAssertions(Ljava/util/ListIterator;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ListIterator<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 210
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    const-string v1, "Applying assertions"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 211
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Assertions;->getFinalReference()Lorg/apache/tools/ant/types/Assertions;

    move-result-object v0

    .line 213
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v3, v0, Lorg/apache/tools/ant/types/Assertions;->enableSystemAssertions:Ljava/lang/Boolean;

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 214
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    const-string v3, "Enabling system assertions"

    invoke-virtual {v1, v3, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    const-string v1, "-enablesystemassertions"

    .line 215
    invoke-interface {p1, v1}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    goto :goto_3f

    .line 216
    :cond_27
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v3, v0, Lorg/apache/tools/ant/types/Assertions;->enableSystemAssertions:Ljava/lang/Boolean;

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 217
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    const-string v3, "disabling system assertions"

    invoke-virtual {v1, v3, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    const-string v1, "-disablesystemassertions"

    .line 218
    invoke-interface {p1, v1}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 222
    :cond_3f
    :goto_3f
    iget-object v0, v0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_45
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;

    .line 223
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->toCommand()Ljava/lang/String;

    move-result-object v1

    .line 224
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "adding assertion "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 225
    invoke-interface {p1, v1}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    goto :goto_45

    :cond_6f
    return-void
.end method

.method public applyAssertions(Lorg/apache/tools/ant/types/CommandlineJava;)V
    .registers 5

    .line 189
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Assertions;->getFinalReference()Lorg/apache/tools/ant/types/Assertions;

    move-result-object v0

    .line 191
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, v0, Lorg/apache/tools/ant/types/Assertions;->enableSystemAssertions:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "-enablesystemassertions"

    .line 192
    invoke-static {p1, v1}, Lorg/apache/tools/ant/types/Assertions;->addVmArgument(Lorg/apache/tools/ant/types/CommandlineJava;Ljava/lang/String;)V

    goto :goto_23

    .line 193
    :cond_14
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, v0, Lorg/apache/tools/ant/types/Assertions;->enableSystemAssertions:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v1, "-disablesystemassertions"

    .line 194
    invoke-static {p1, v1}, Lorg/apache/tools/ant/types/Assertions;->addVmArgument(Lorg/apache/tools/ant/types/CommandlineJava;Ljava/lang/String;)V

    .line 198
    :cond_23
    :goto_23
    iget-object v0, v0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;

    .line 199
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->toCommand()Ljava/lang/String;

    move-result-object v1

    .line 200
    invoke-static {p1, v1}, Lorg/apache/tools/ant/types/Assertions;->addVmArgument(Lorg/apache/tools/ant/types/CommandlineJava;Ljava/lang/String;)V

    goto :goto_29

    :cond_3d
    return-void
.end method

.method public clone()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 249
    invoke-super {p0}, Lorg/apache/tools/ant/types/DataType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Assertions;

    .line 250
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setEnableSystemAssertions(Ljava/lang/Boolean;)V
    .registers 2

    .line 106
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->checkAttributesAllowed()V

    .line 107
    iput-object p1, p0, Lorg/apache/tools/ant/types/Assertions;->enableSystemAssertions:Ljava/lang/Boolean;

    return-void
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 120
    iget-object v0, p0, Lorg/apache/tools/ant/types/Assertions;->assertionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lorg/apache/tools/ant/types/Assertions;->enableSystemAssertions:Ljava/lang/Boolean;

    if-nez v0, :cond_10

    .line 123
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/DataType;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 121
    :cond_10
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public size()I
    .registers 2

    .line 146
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Assertions;->getFinalReference()Lorg/apache/tools/ant/types/Assertions;

    move-result-object v0

    .line 147
    invoke-direct {v0}, Lorg/apache/tools/ant/types/Assertions;->getFinalSize()I

    move-result v0

    return v0
.end method

###### Class org.apache.tools.ant.types.Assertions.BaseAssertion (org.apache.tools.ant.types.Assertions$BaseAssertion)
.class public abstract Lorg/apache/tools/ant/types/Assertions$BaseAssertion;
.super Ljava/lang/Object;
.source "Assertions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Assertions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "BaseAssertion"
.end annotation


# instance fields
.field private className:Ljava/lang/String;

.field private packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected getClassName()Ljava/lang/String;
    .registers 2

    .line 283
    iget-object v0, p0, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->className:Ljava/lang/String;

    return-object v0
.end method

.method public abstract getCommandPrefix()Ljava/lang/String;
.end method

.method protected getPackageName()Ljava/lang/String;
    .registers 2

    .line 292
    iget-object v0, p0, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public setClass(Ljava/lang/String;)V
    .registers 2

    .line 266
    iput-object p1, p0, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->className:Ljava/lang/String;

    return-void
.end method

.method public setPackage(Ljava/lang/String;)V
    .registers 2

    .line 274
    iput-object p1, p0, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->packageName:Ljava/lang/String;

    return-void
.end method

.method public toCommand()Ljava/lang/String;
    .registers 4

    .line 308
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->getClassName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_15

    .line 309
    :cond_d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Both package and class have been set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 311
    :cond_15
    :goto_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->getCommandPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 313
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3a

    if-eqz v1, :cond_40

    .line 315
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 316
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 319
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_50

    .line 321
    :cond_40
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->getClassName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_50

    .line 323
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 324
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    :cond_50
    :goto_50
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.types.Assertions.DisabledAssertion (org.apache.tools.ant.types.Assertions$DisabledAssertion)
.class public Lorg/apache/tools/ant/types/Assertions$DisabledAssertion;
.super Lorg/apache/tools/ant/types/Assertions$BaseAssertion;
.source "Assertions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Assertions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DisabledAssertion"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 349
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommandPrefix()Ljava/lang/String;
    .registers 2

    const-string v0, "-da"

    return-object v0
.end method

###### Class org.apache.tools.ant.types.Assertions.EnabledAssertion (org.apache.tools.ant.types.Assertions$EnabledAssertion)
.class public Lorg/apache/tools/ant/types/Assertions$EnabledAssertion;
.super Lorg/apache/tools/ant/types/Assertions$BaseAssertion;
.source "Assertions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Assertions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EnabledAssertion"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 334
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Assertions$BaseAssertion;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommandPrefix()Ljava/lang/String;
    .registers 2

    const-string v0, "-ea"

    return-object v0
.end method
