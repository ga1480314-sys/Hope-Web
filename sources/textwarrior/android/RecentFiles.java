package textwarrior.android;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.SQLException;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.util.Log;
import java.util.LinkedList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class RecentFiles {
    private static final String DATABASE_CREATE = "create table recent (_id integer primary key autoincrement, filename text unique not null, rank integer unique not null);";
    private static final String DATABASE_DELETE = "DROP TABLE IF EXISTS recent";
    private static final String DATABASE_NAME = "simpleC";
    private static final String DATABASE_TABLE = "recent";
    private static final int DATABASE_VERSION = 1;
    private static final String KEY_FILENAME = "filename";
    private static final String KEY_RECENT_RANK = "rank";
    private static final String KEY_ROW_ID = "_id";
    public static final int MAX_HISTORY_SIZE = 10;
    private static final String TAG = "RecentFiles";
    private final Context _ctx;
    private LinkedList<String> _recentFiles = new LinkedList<>();

    public RecentFiles(Context context) {
        this._ctx = context;
        loadFromPersistentStore();
    }

    public List<String> getRecentFiles() {
        return this._recentFiles;
    }

    public void addRecentFile(String str) {
        this._recentFiles.remove(str);
        this._recentFiles.addFirst(str);
        if (this._recentFiles.size() > 10) {
            this._recentFiles.removeLast();
        }
    }

    private void loadFromPersistentStore() throws SQLException {
        RecentFilesDbHelper recentFilesDbHelper = new RecentFilesDbHelper(this._ctx);
        Cursor cursorQuery = recentFilesDbHelper.getWritableDatabase().query(DATABASE_TABLE, new String[]{KEY_FILENAME}, null, null, null, null, KEY_RECENT_RANK);
        int columnIndexOrThrow = cursorQuery.getColumnIndexOrThrow(KEY_FILENAME);
        while (cursorQuery.moveToNext()) {
            this._recentFiles.add(cursorQuery.getString(columnIndexOrThrow));
        }
        cursorQuery.close();
        recentFilesDbHelper.close();
    }

    public void save() {
        RecentFilesDbHelper recentFilesDbHelper = new RecentFilesDbHelper(this._ctx);
        SQLiteDatabase writableDatabase = recentFilesDbHelper.getWritableDatabase();
        writableDatabase.delete(DATABASE_TABLE, null, null);
        ContentValues contentValues = new ContentValues();
        for (int i = 0; i < this._recentFiles.size(); i++) {
            contentValues.put(KEY_FILENAME, this._recentFiles.get(i));
            contentValues.put(KEY_RECENT_RANK, Integer.valueOf(i));
            writableDatabase.insert(DATABASE_TABLE, null, contentValues);
        }
        recentFilesDbHelper.close();
    }

    private static class RecentFilesDbHelper extends SQLiteOpenHelper {
        RecentFilesDbHelper(Context context) {
            super(context, RecentFiles.DATABASE_NAME, (SQLiteDatabase.CursorFactory) null, 1);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL(RecentFiles.DATABASE_CREATE);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.w(RecentFiles.TAG, "Upgrading database from version " + i + " to " + i2 + ", which will destroy all old data");
            sQLiteDatabase.execSQL(RecentFiles.DATABASE_DELETE);
            onCreate(sQLiteDatabase);
        }
    }
}
