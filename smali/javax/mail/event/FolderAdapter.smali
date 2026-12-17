###### Class javax.mail.event.FolderAdapter (javax.mail.event.FolderAdapter)
.class public abstract Ljavax/mail/event/FolderAdapter;
.super Ljava/lang/Object;
.source "FolderAdapter.java"

# interfaces
.implements Ljavax/mail/event/FolderListener;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public folderCreated(Ljavax/mail/event/FolderEvent;)V
    .registers 2

    return-void
.end method

.method public folderDeleted(Ljavax/mail/event/FolderEvent;)V
    .registers 2

    return-void
.end method

.method public folderRenamed(Ljavax/mail/event/FolderEvent;)V
    .registers 2

    return-void
.end method
