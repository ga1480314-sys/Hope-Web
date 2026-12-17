###### Class org.eclipse.jgit.api.VerificationResult (org.eclipse.jgit.api.VerificationResult)
.class public interface abstract Lorg/eclipse/jgit/api/VerificationResult;
.super Ljava/lang/Object;
.source "VerificationResult.java"


# virtual methods
.method public abstract getException()Ljava/lang/Throwable;
.end method

.method public abstract getObject()Lorg/eclipse/jgit/revwalk/RevObject;
.end method

.method public abstract getVerification()Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;
.end method
