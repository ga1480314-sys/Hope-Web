###### Class textwarrior.android.RecentFiles (textwarrior.android.RecentFiles)
.class public Ltextwarrior/android/RecentFiles;
.super Ljava/lang/Object;
.source "RecentFiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;
    }
.end annotation


# static fields
.field private static final DATABASE_CREATE:Ljava/lang/String; = "create table recent (_id integer primary key autoincrement, filename text unique not null, rank integer unique not null);"

.field private static final DATABASE_DELETE:Ljava/lang/String; = "DROP TABLE IF EXISTS recent"

.field private static final DATABASE_NAME:Ljava/lang/String; = "simpleC"

.field private static final DATABASE_TABLE:Ljava/lang/String; = "recent"

.field private static final DATABASE_VERSION:I = 0x1

.field private static final KEY_FILENAME:Ljava/lang/String; = "filename"

.field private static final KEY_RECENT_RANK:Ljava/lang/String; = "rank"

.field private static final KEY_ROW_ID:Ljava/lang/String; = "_id"

.field public static final MAX_HISTORY_SIZE:I = 0xa

.field private static final TAG:Ljava/lang/String; = "RecentFiles"


# instance fields
.field private final _ctx:Landroid/content/Context;

.field private _recentFiles:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Ltextwarrior/android/RecentFiles;->_recentFiles:Ljava/util/LinkedList;

    .line 29
    iput-object p1, p0, Ltextwarrior/android/RecentFiles;->_ctx:Landroid/content/Context;

    .line 30
    invoke-direct {p0}, Ltextwarrior/android/RecentFiles;->loadFromPersistentStore()V

    return-void
.end method

.method private loadFromPersistentStore()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/SQLException;
        }
    .end annotation

    .line 64
    new-instance v0, Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;

    iget-object v1, p0, Ltextwarrior/android/RecentFiles;->_ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v0}, Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "recent"

    const-string v1, "filename"

    .line 67
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, "rank"

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 69
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 70
    :goto_21
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_31

    .line 71
    iget-object v3, p0, Ltextwarrior/android/RecentFiles;->_recentFiles:Ljava/util/LinkedList;

    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_21

    .line 73
    :cond_31
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 74
    invoke-virtual {v0}, Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;->close()V

    return-void
.end method


# virtual methods
.method public addRecentFile(Ljava/lang/String;)V
    .registers 3

    .line 46
    iget-object v0, p0, Ltextwarrior/android/RecentFiles;->_recentFiles:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 49
    iget-object v0, p0, Ltextwarrior/android/RecentFiles;->_recentFiles:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 52
    iget-object p1, p0, Ltextwarrior/android/RecentFiles;->_recentFiles:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    const/16 v0, 0xa

    if-le p1, v0, :cond_19

    .line 53
    iget-object p1, p0, Ltextwarrior/android/RecentFiles;->_recentFiles:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    :cond_19
    return-void
.end method

.method public getRecentFiles()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Ltextwarrior/android/RecentFiles;->_recentFiles:Ljava/util/LinkedList;

    return-object v0
.end method

.method public save()V
    .registers 9

    .line 78
    new-instance v0, Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;

    iget-object v1, p0, Ltextwarrior/android/RecentFiles;->_ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;-><init>(Landroid/content/Context;)V

    .line 79
    invoke-virtual {v0}, Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "recent"

    const/4 v3, 0x0

    .line 84
    invoke-virtual {v1, v2, v3, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 86
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const/4 v5, 0x0

    .line 87
    :goto_17
    iget-object v6, p0, Ltextwarrior/android/RecentFiles;->_recentFiles:Ljava/util/LinkedList;

    invoke-virtual {v6}, Ljava/util/LinkedList;->size()I

    move-result v6

    if-ge v5, v6, :cond_3b

    .line 88
    iget-object v6, p0, Ltextwarrior/android/RecentFiles;->_recentFiles:Ljava/util/LinkedList;

    invoke-virtual {v6, v5}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v7, "filename"

    invoke-virtual {v4, v7, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "rank"

    .line 89
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 90
    invoke-virtual {v1, v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    .line 92
    :cond_3b
    invoke-virtual {v0}, Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;->close()V

    return-void
.end method

###### Class textwarrior.android.RecentFiles.RecentFilesDbHelper (textwarrior.android.RecentFiles$RecentFilesDbHelper)
.class Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "RecentFiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/RecentFiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecentFilesDbHelper"
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "simpleC"

    .line 117
    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    const-string v0, "create table recent (_id integer primary key autoincrement, filename text unique not null, rank integer unique not null);"

    .line 122
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 6

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Upgrading database from version "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " to "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ", which will destroy all old data"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "RecentFiles"

    invoke-static {p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string p2, "DROP TABLE IF EXISTS recent"

    .line 129
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 130
    invoke-virtual {p0, p1}, Ltextwarrior/android/RecentFiles$RecentFilesDbHelper;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method
