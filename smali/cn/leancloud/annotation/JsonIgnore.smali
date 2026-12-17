###### Class cn.leancloud.annotation.JsonIgnore (cn.leancloud.annotation.JsonIgnore)
.class public interface abstract annotation Lcn/leancloud/annotation/JsonIgnore;
.super Ljava/lang/Object;
.source "JsonIgnore.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;
    }
.end annotation
