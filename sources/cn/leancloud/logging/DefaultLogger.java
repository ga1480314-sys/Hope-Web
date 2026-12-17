package cn.leancloud.logging;

import android.util.Log;
import cn.leancloud.LCLogger;

/* JADX INFO: loaded from: classes.dex */
public class DefaultLogger extends InternalLogger {
    private String tag;

    public DefaultLogger(String str) {
        this.tag = str;
    }

    /* JADX INFO: renamed from: cn.leancloud.logging.DefaultLogger$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$cn$leancloud$LCLogger$Level;

        static {
            int[] iArr = new int[LCLogger.Level.values().length];
            $SwitchMap$cn$leancloud$LCLogger$Level = iArr;
            try {
                iArr[LCLogger.Level.ALL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$cn$leancloud$LCLogger$Level[LCLogger.Level.VERBOSE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$cn$leancloud$LCLogger$Level[LCLogger.Level.DEBUG.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$cn$leancloud$LCLogger$Level[LCLogger.Level.INFO.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$cn$leancloud$LCLogger$Level[LCLogger.Level.WARNING.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$cn$leancloud$LCLogger$Level[LCLogger.Level.ERROR.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }

    @Override // cn.leancloud.logging.InternalLogger
    protected void internalWriteLog(LCLogger.Level level, String str) {
        switch (AnonymousClass1.$SwitchMap$cn$leancloud$LCLogger$Level[level.ordinal()]) {
            case 1:
            case 2:
                Log.v(this.tag, str);
                break;
            case 3:
                Log.d(this.tag, str);
                break;
            case 4:
                Log.i(this.tag, str);
                break;
            case 5:
                Log.w(this.tag, str);
                break;
            case 6:
                Log.e(this.tag, str);
                break;
        }
    }

    @Override // cn.leancloud.logging.InternalLogger
    protected void internalWriteLog(LCLogger.Level level, String str, Throwable th) {
        switch (AnonymousClass1.$SwitchMap$cn$leancloud$LCLogger$Level[level.ordinal()]) {
            case 1:
            case 2:
                Log.v(this.tag, str, th);
                break;
            case 3:
                Log.d(this.tag, str, th);
                break;
            case 4:
                Log.i(this.tag, str, th);
                break;
            case 5:
                Log.w(this.tag, str, th);
                break;
            case 6:
                Log.e(this.tag, str, th);
                break;
        }
    }

    @Override // cn.leancloud.logging.InternalLogger
    protected void internalWriteLog(LCLogger.Level level, Throwable th) {
        if (AnonymousClass1.$SwitchMap$cn$leancloud$LCLogger$Level[level.ordinal()] != 5) {
            return;
        }
        Log.w(this.tag, th);
    }
}
