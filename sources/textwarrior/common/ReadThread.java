package textwarrior.common;

import android.os.Handler;
import android.os.Message;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;

/* JADX INFO: loaded from: classes3.dex */
public class ReadThread extends Thread {
    public static final int MSG_READ_FAIL = 258;
    public static final int MSG_READ_OK = 257;
    private Handler handler;
    private String path;

    public ReadThread(String str, Handler handler) {
        this.path = str;
        this.handler = handler;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        synchronized (this.handler) {
            readFile(this.path);
        }
    }

    /* JADX WARN: Code duplicated, block: B:48:0x006c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v2, types: [java.io.InputStreamReader] */
    /* JADX WARN: Type inference failed for: r2v3 */
    private void readFile(String str) throws Throwable {
        IOException e;
        InputStreamReader inputStreamReader;
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        ?? r2 = 0;
        try {
            try {
                inputStreamReader = new InputStreamReader(new FileInputStream(str), "utf-8");
                try {
                    char[] cArr = new char[1024];
                    while (true) {
                        int i = inputStreamReader.read(cArr);
                        if (i != -1) {
                            sb.append(new String(cArr, 0, i));
                        } else {
                            try {
                                break;
                            } catch (IOException e2) {
                                e2.printStackTrace();
                            }
                        }
                    }
                    inputStreamReader.close();
                    z = true;
                } catch (IOException e3) {
                    e = e3;
                    e.printStackTrace();
                    if (inputStreamReader != null) {
                        try {
                            inputStreamReader.close();
                        } catch (IOException e4) {
                            e4.printStackTrace();
                        }
                    }
                }
            } catch (Throwable th) {
                th = th;
                r2 = str;
                if (r2 != 0) {
                    try {
                        r2.close();
                    } catch (IOException e5) {
                        e5.printStackTrace();
                    }
                }
                throw th;
            }
        } catch (IOException e6) {
            e = e6;
            inputStreamReader = null;
        } catch (Throwable th2) {
            th = th2;
            if (r2 != 0) {
                r2.close();
            }
            throw th;
        }
        if (z) {
            Handler handler = this.handler;
            if (handler != null) {
                handler.sendMessage(Message.obtain(handler, 257, sb.toString()));
                return;
            }
            return;
        }
        Handler handler2 = this.handler;
        if (handler2 != null) {
            handler2.sendMessage(Message.obtain(handler2, 258));
        }
    }
}
