###### Class com.sun.mail.imap.Utility (com.sun.mail.imap.Utility)
.class public final Lcom/sun/mail/imap/Utility;
.super Ljava/lang/Object;
.source "Utility.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sun/mail/imap/Utility$Condition;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getResyncUIDSet(Lcom/sun/mail/imap/ResyncData;)[Lcom/sun/mail/imap/protocol/UIDSet;
    .registers 1

    .line 204
    invoke-virtual {p0}, Lcom/sun/mail/imap/ResyncData;->getUIDSet()[Lcom/sun/mail/imap/protocol/UIDSet;

    move-result-object p0

    return-object p0
.end method

.method public static toMessageSet([Ljavax/mail/Message;Lcom/sun/mail/imap/Utility$Condition;)[Lcom/sun/mail/imap/protocol/MessageSet;
    .registers 9

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    .line 60
    :goto_7
    array-length v3, p0

    if-ge v2, v3, :cond_55

    .line 61
    aget-object v3, p0, v2

    check-cast v3, Lcom/sun/mail/imap/IMAPMessage;

    .line 62
    invoke-virtual {v3}, Lcom/sun/mail/imap/IMAPMessage;->isExpunged()Z

    move-result v4

    if-eqz v4, :cond_15

    goto :goto_53

    .line 65
    :cond_15
    invoke-virtual {v3}, Lcom/sun/mail/imap/IMAPMessage;->getSequenceNumber()I

    move-result v4

    if-eqz p1, :cond_22

    .line 67
    invoke-interface {p1, v3}, Lcom/sun/mail/imap/Utility$Condition;->test(Lcom/sun/mail/imap/IMAPMessage;)Z

    move-result v3

    if-nez v3, :cond_22

    goto :goto_53

    .line 70
    :cond_22
    new-instance v3, Lcom/sun/mail/imap/protocol/MessageSet;

    invoke-direct {v3}, Lcom/sun/mail/imap/protocol/MessageSet;-><init>()V

    .line 71
    iput v4, v3, Lcom/sun/mail/imap/protocol/MessageSet;->start:I

    :goto_29
    add-int/lit8 v2, v2, 0x1

    .line 74
    array-length v5, p0

    if-ge v2, v5, :cond_4e

    .line 76
    aget-object v5, p0, v2

    check-cast v5, Lcom/sun/mail/imap/IMAPMessage;

    .line 78
    invoke-virtual {v5}, Lcom/sun/mail/imap/IMAPMessage;->isExpunged()Z

    move-result v6

    if-eqz v6, :cond_39

    goto :goto_29

    .line 80
    :cond_39
    invoke-virtual {v5}, Lcom/sun/mail/imap/IMAPMessage;->getSequenceNumber()I

    move-result v6

    if-eqz p1, :cond_46

    .line 83
    invoke-interface {p1, v5}, Lcom/sun/mail/imap/Utility$Condition;->test(Lcom/sun/mail/imap/IMAPMessage;)Z

    move-result v5

    if-nez v5, :cond_46

    goto :goto_29

    :cond_46
    add-int/lit8 v5, v4, 0x1

    if-ne v6, v5, :cond_4c

    move v4, v6

    goto :goto_29

    :cond_4c
    add-int/lit8 v2, v2, -0x1

    .line 96
    :cond_4e
    iput v4, v3, Lcom/sun/mail/imap/protocol/MessageSet;->end:I

    .line 97
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_53
    add-int/2addr v2, v1

    goto :goto_7

    .line 100
    :cond_55
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5d

    const/4 p0, 0x0

    return-object p0

    .line 103
    :cond_5d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Lcom/sun/mail/imap/protocol/MessageSet;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sun/mail/imap/protocol/MessageSet;

    return-object p0
.end method

.method public static toMessageSetSorted([Ljavax/mail/Message;Lcom/sun/mail/imap/Utility$Condition;)[Lcom/sun/mail/imap/protocol/MessageSet;
    .registers 3

    .line 130
    invoke-virtual {p0}, [Ljavax/mail/Message;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljavax/mail/Message;

    .line 131
    new-instance v0, Lcom/sun/mail/imap/Utility$1;

    invoke-direct {v0}, Lcom/sun/mail/imap/Utility$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 138
    invoke-static {p0, p1}, Lcom/sun/mail/imap/Utility;->toMessageSet([Ljavax/mail/Message;Lcom/sun/mail/imap/Utility$Condition;)[Lcom/sun/mail/imap/protocol/MessageSet;

    move-result-object p0

    return-object p0
.end method

.method public static toUIDSet([Ljavax/mail/Message;)[Lcom/sun/mail/imap/protocol/UIDSet;
    .registers 11

    .line 149
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    .line 153
    :goto_7
    array-length v3, p0

    if-ge v2, v3, :cond_46

    .line 154
    aget-object v3, p0, v2

    check-cast v3, Lcom/sun/mail/imap/IMAPMessage;

    .line 155
    invoke-virtual {v3}, Lcom/sun/mail/imap/IMAPMessage;->isExpunged()Z

    move-result v4

    if-eqz v4, :cond_15

    goto :goto_44

    .line 158
    :cond_15
    invoke-virtual {v3}, Lcom/sun/mail/imap/IMAPMessage;->getUID()J

    move-result-wide v3

    .line 160
    new-instance v5, Lcom/sun/mail/imap/protocol/UIDSet;

    invoke-direct {v5}, Lcom/sun/mail/imap/protocol/UIDSet;-><init>()V

    .line 161
    iput-wide v3, v5, Lcom/sun/mail/imap/protocol/UIDSet;->start:J

    :goto_20
    add-int/lit8 v2, v2, 0x1

    .line 164
    array-length v6, p0

    if-ge v2, v6, :cond_3f

    .line 166
    aget-object v6, p0, v2

    check-cast v6, Lcom/sun/mail/imap/IMAPMessage;

    .line 168
    invoke-virtual {v6}, Lcom/sun/mail/imap/IMAPMessage;->isExpunged()Z

    move-result v7

    if-eqz v7, :cond_30

    goto :goto_20

    .line 170
    :cond_30
    invoke-virtual {v6}, Lcom/sun/mail/imap/IMAPMessage;->getUID()J

    move-result-wide v6

    const-wide/16 v8, 0x1

    add-long/2addr v8, v3

    cmp-long v8, v6, v8

    if-nez v8, :cond_3d

    move-wide v3, v6

    goto :goto_20

    :cond_3d
    add-int/lit8 v2, v2, -0x1

    .line 182
    :cond_3f
    iput-wide v3, v5, Lcom/sun/mail/imap/protocol/UIDSet;->end:J

    .line 183
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_44
    add-int/2addr v2, v1

    goto :goto_7

    .line 186
    :cond_46
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4e

    const/4 p0, 0x0

    return-object p0

    .line 189
    :cond_4e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Lcom/sun/mail/imap/protocol/UIDSet;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sun/mail/imap/protocol/UIDSet;

    return-object p0
.end method

###### Class com.sun.mail.imap.Utility.AnonymousClass1 (com.sun.mail.imap.Utility$1)
.class Lcom/sun/mail/imap/Utility$1;
.super Ljava/lang/Object;
.source "Utility.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sun/mail/imap/Utility;->toMessageSetSorted([Ljavax/mail/Message;Lcom/sun/mail/imap/Utility$Condition;)[Lcom/sun/mail/imap/protocol/MessageSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljavax/mail/Message;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 132
    check-cast p1, Ljavax/mail/Message;

    check-cast p2, Ljavax/mail/Message;

    invoke-virtual {p0, p1, p2}, Lcom/sun/mail/imap/Utility$1;->compare(Ljavax/mail/Message;Ljavax/mail/Message;)I

    move-result p1

    return p1
.end method

.method public compare(Ljavax/mail/Message;Ljavax/mail/Message;)I
    .registers 3

    .line 135
    invoke-virtual {p1}, Ljavax/mail/Message;->getMessageNumber()I

    move-result p1

    invoke-virtual {p2}, Ljavax/mail/Message;->getMessageNumber()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

###### Class com.sun.mail.imap.Utility.Condition (com.sun.mail.imap.Utility$Condition)
.class public interface abstract Lcom/sun/mail/imap/Utility$Condition;
.super Ljava/lang/Object;
.source "Utility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sun/mail/imap/Utility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Condition"
.end annotation


# virtual methods
.method public abstract test(Lcom/sun/mail/imap/IMAPMessage;)Z
.end method
