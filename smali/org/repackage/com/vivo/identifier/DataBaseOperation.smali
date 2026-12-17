###### Class org.repackage.com.vivo.identifier.DataBaseOperation (org.repackage.com.vivo.identifier.DataBaseOperation)
.class public Lorg/repackage/com/vivo/identifier/DataBaseOperation;
.super Ljava/lang/Object;
.source "DataBaseOperation.java"


# static fields
.field private static final a:Ljava/lang/String; = "VMS_SDK_DB"

.field private static final b:Ljava/lang/String; = "content://com.vivo.vms.IdProvider/IdentifierId"

.field private static final c:Ljava/lang/String; = "content://com.vivo.abe.exidentifier/guid"

.field private static final d:Ljava/lang/String; = "value"

.field private static final e:Ljava/lang/String; = "OAID"

.field private static final f:Ljava/lang/String; = "AAID"

.field private static final g:Ljava/lang/String; = "VAID"

.field private static final h:Ljava/lang/String; = "OAIDBLACK"

.field private static final i:Ljava/lang/String; = "OAIDSTATUS"

.field private static final j:Ljava/lang/String; = "STATISTICS"

.field private static final k:I = 0x0

.field private static final l:I = 0x1

.field private static final m:I = 0x2

.field private static final n:I = 0x3

.field private static final o:I = 0x4

.field private static final p:I = 0x5

.field private static final q:I = 0x6

.field private static final r:I = 0x7

.field private static final s:Ljava/lang/String; = "UDID"


# instance fields
.field private t:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lorg/repackage/com/vivo/identifier/DataBaseOperation;->t:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method a(ILjava/lang/String;)Ljava/lang/String;
    .registers 11

    const-string v0, "VMS_SDK_DB"

    const/4 v1, 0x0

    if-eqz p1, :cond_60

    const/4 v2, 0x1

    if-eq p1, v2, :cond_4c

    const/4 v2, 0x2

    if-eq p1, v2, :cond_38

    const/4 v2, 0x3

    if-eq p1, v2, :cond_31

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1d

    const/4 p2, 0x5

    if-eq p1, p2, :cond_16

    move-object v3, v1

    goto :goto_67

    :cond_16
    const-string p1, "content://com.vivo.abe.exidentifier/guid"

    .line 87
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_66

    .line 84
    :cond_1d
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "content://com.vivo.vms.IdProvider/IdentifierId/OAIDSTATUS_"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_66

    :cond_31
    const-string p1, "content://com.vivo.vms.IdProvider/IdentifierId/UDID"

    .line 81
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_66

    .line 78
    :cond_38
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "content://com.vivo.vms.IdProvider/IdentifierId/AAID_"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_66

    .line 75
    :cond_4c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "content://com.vivo.vms.IdProvider/IdentifierId/VAID_"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_66

    :cond_60
    const-string p1, "content://com.vivo.vms.IdProvider/IdentifierId/OAID"

    .line 72
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    :goto_66
    move-object v3, p1

    :goto_67
    if-nez v3, :cond_6a

    return-object v1

    .line 97
    :cond_6a
    :try_start_6a
    iget-object p1, p0, Lorg/repackage/com/vivo/identifier/DataBaseOperation;->t:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_78} :catch_99
    .catchall {:try_start_6a .. :try_end_78} :catchall_97

    if-eqz p1, :cond_8c

    .line 99
    :try_start_7a
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_91

    const-string p2, "value"

    .line 100
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    move-object v1, p2

    goto :goto_91

    :cond_8c
    const-string p2, "return cursor is null,return"

    .line 103
    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_91} :catch_9a
    .catchall {:try_start_7a .. :try_end_91} :catchall_a3

    :cond_91
    :goto_91
    if-eqz p1, :cond_a2

    .line 110
    :goto_93
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_a2

    :catchall_97
    move-exception p2

    goto :goto_a5

    :catch_99
    move-object p1, v1

    :catch_9a
    :try_start_9a
    const-string p2, "return cursor is error"

    .line 106
    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9f
    .catchall {:try_start_9a .. :try_end_9f} :catchall_a3

    if-eqz p1, :cond_a2

    goto :goto_93

    :cond_a2
    :goto_a2
    return-object v1

    :catchall_a3
    move-exception p2

    move-object v1, p1

    :goto_a5
    if-eqz v1, :cond_aa

    .line 110
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 112
    :cond_aa
    throw p2
.end method

.method a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 10

    const-string v0, "VMS_SDK_DB"

    const-string v1, "delete:"

    const/4 v2, 0x6

    if-eq p1, v2, :cond_9

    const/4 p1, 0x0

    goto :goto_1c

    .line 121
    :cond_9
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "content://com.vivo.vms.IdProvider/IdentifierId/OAIDBLACK_"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    :goto_1c
    const/4 p2, 0x0

    if-nez p1, :cond_20

    return p2

    .line 130
    :cond_20
    :try_start_20
    iget-object v2, p0, Lorg/repackage/com/vivo/identifier/DataBaseOperation;->t:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "packageName=? and uid=?"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    aput-object p3, v4, p2

    const/4 p3, 0x1

    aput-object p4, v4, p3

    invoke-virtual {v2, p1, v3, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    .line 131
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {v0, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_44} :catch_47

    if-eqz p1, :cond_4c

    return p3

    :catch_47
    const-string p1, "return delete is error"

    .line 136
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4c
    return p2
.end method

.method a(ILjava/lang/String;[Landroid/content/ContentValues;)Z
    .registers 7

    const-string v0, "VMS_SDK_DB"

    const-string v1, "insert:"

    const/4 v2, 0x6

    if-eq p1, v2, :cond_20

    const/4 v2, 0x7

    if-eq p1, v2, :cond_c

    const/4 p1, 0x0

    goto :goto_33

    .line 46
    :cond_c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "content://com.vivo.vms.IdProvider/IdentifierId/STATISTICS_"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_33

    .line 43
    :cond_20
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "content://com.vivo.vms.IdProvider/IdentifierId/OAIDBLACK_"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    :goto_33
    const/4 p2, 0x0

    if-nez p1, :cond_37

    return p2

    .line 56
    :cond_37
    :try_start_37
    iget-object v2, p0, Lorg/repackage/com/vivo/identifier/DataBaseOperation;->t:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1, p3}, Landroid/content/ContentResolver;->bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result p1

    .line 57
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_51} :catch_55

    if-eqz p1, :cond_5a

    const/4 p1, 0x1

    return p1

    :catch_55
    const-string p1, "return insert is error"

    .line 62
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5a
    return p2
.end method
