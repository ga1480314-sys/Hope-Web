package cn.leancloud;

import cn.leancloud.core.AppConfiguration;
import cn.leancloud.logging.InternalLogger;
import cn.leancloud.utils.StringUtil;

/* JADX INFO: loaded from: classes.dex */
public class LCLogger {
    private InternalLogger internalLogger = null;
    private String tag;

    public enum Level {
        OFF(0),
        ERROR(1),
        WARNING(2),
        INFO(3),
        DEBUG(4),
        VERBOSE(5),
        ALL(6);

        private int intLevel;

        Level(int i) {
            this.intLevel = i;
        }

        public int intLevel() {
            return this.intLevel;
        }
    }

    public LCLogger(String str) {
        this.tag = str;
    }

    public void v(String str) {
        writeLog(Level.VERBOSE, str);
    }

    public void v(String str, Throwable th) {
        writeLog(Level.VERBOSE, str, th);
    }

    public void d(String str) {
        writeLog(Level.DEBUG, str);
    }

    public void d(String str, Throwable th) {
        writeLog(Level.DEBUG, str, th);
    }

    public void i(String str) {
        writeLog(Level.INFO, str);
    }

    public void i(String str, Throwable th) {
        writeLog(Level.INFO, str, th);
    }

    public void w(String str) {
        writeLog(Level.WARNING, str);
    }

    public void w(String str, Throwable th) {
        writeLog(Level.WARNING, str, th);
    }

    public void w(Throwable th) {
        writeLog(Level.WARNING, th);
    }

    public void e(String str) {
        writeLog(Level.ERROR, str);
    }

    public void e(String str, Throwable th) {
        writeLog(Level.ERROR, str, th);
    }

    private synchronized InternalLogger getInternalLogger() {
        if (this.internalLogger == null) {
            this.internalLogger = AppConfiguration.getLogAdapter().getLogger(this.tag);
        }
        return this.internalLogger;
    }

    protected boolean isEnabled(Level level) {
        return cn.leancloud.core.LeanCloud.getLogLevel().intLevel() >= level.intLevel();
    }

    protected void writeLog(Level level, String str) {
        if (isEnabled(level)) {
            if (str == null) {
                str = "";
            }
            getInternalLogger().writeLog(level, str);
        }
    }

    protected void writeLog(Level level, String str, Throwable th) {
        if (th == null) {
            writeLog(level, str);
        } else if (StringUtil.isEmpty(str)) {
            writeLog(level, th);
        } else if (isEnabled(level)) {
            getInternalLogger().writeLog(level, str, th);
        }
    }

    protected void writeLog(Level level, Throwable th) {
        if (isEnabled(level) && th != null) {
            getInternalLogger().writeLog(level, th);
        }
    }
}
