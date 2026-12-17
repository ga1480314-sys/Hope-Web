###### Class org.apache.tools.ant.attribute.IfTrueAttribute (org.apache.tools.ant.attribute.IfTrueAttribute)
.class public Lorg/apache/tools/ant/attribute/IfTrueAttribute;
.super Lorg/apache/tools/ant/attribute/BaseIfAttribute;
.source "IfTrueAttribute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/attribute/IfTrueAttribute$Unless;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Lorg/apache/tools/ant/attribute/BaseIfAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public isEnabled(Lorg/apache/tools/ant/UnknownElement;Ljava/lang/String;)Z
    .registers 3

    .line 39
    invoke-static {p2}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/attribute/IfTrueAttribute;->convertResult(Z)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.attribute.IfTrueAttribute.Unless (org.apache.tools.ant.attribute.IfTrueAttribute$Unless)
.class public Lorg/apache/tools/ant/attribute/IfTrueAttribute$Unless;
.super Lorg/apache/tools/ant/attribute/IfTrueAttribute;
.source "IfTrueAttribute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/attribute/IfTrueAttribute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Unless"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Lorg/apache/tools/ant/attribute/IfTrueAttribute;-><init>()V

    const/4 v0, 0x0

    .line 31
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/attribute/IfTrueAttribute$Unless;->setPositive(Z)V

    return-void
.end method
