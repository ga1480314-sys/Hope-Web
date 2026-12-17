###### Class org.eclipse.jgit.attributes.AttributesNodeProvider (org.eclipse.jgit.attributes.AttributesNodeProvider)
.class public interface abstract Lorg/eclipse/jgit/attributes/AttributesNodeProvider;
.super Ljava/lang/Object;
.source "AttributesNodeProvider.java"


# virtual methods
.method public abstract getGlobalAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getInfoAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
