###### Class org.apache.tools.ant.attribute.IfBlankAttribute (org.apache.tools.ant.attribute.IfBlankAttribute)
.class public Lorg/apache/tools/ant/attribute/IfBlankAttribute;
.super Lorg/apache/tools/ant/attribute/BaseIfAttribute;
.source "IfBlankAttribute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/attribute/IfBlankAttribute$Unless;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Lorg/apache/tools/ant/attribute/BaseIfAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public isEnabled(Lorg/apache/tools/ant/UnknownElement;Ljava/lang/String;)Z
    .registers 3

    if-eqz p2, :cond_b

    .line 37
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_b

    :cond_9
    const/4 p1, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 p1, 0x1

    :goto_c
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/attribute/IfBlankAttribute;->convertResult(Z)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.attribute.IfBlankAttribute.Unless (org.apache.tools.ant.attribute.IfBlankAttribute$Unless)
.class public Lorg/apache/tools/ant/attribute/IfBlankAttribute$Unless;
.super Lorg/apache/tools/ant/attribute/IfBlankAttribute;
.source "IfBlankAttribute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/attribute/IfBlankAttribute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Unless"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Lorg/apache/tools/ant/attribute/IfBlankAttribute;-><init>()V

    const/4 v0, 0x0

    .line 30
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/attribute/IfBlankAttribute$Unless;->setPositive(Z)V

    return-void
.end method
