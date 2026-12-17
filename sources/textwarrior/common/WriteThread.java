package textwarrior.common;

import android.os.Handler;
import android.os.Message;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;

/* JADX INFO: loaded from: classes3.dex */
public class WriteThread extends Thread {
    public static final int MSG_WRITE_FAIL = 514;
    public static final int MSG_WRITE_OK = 513;
    private Handler handler;
    private String outputPath;
    private String text;

    public WriteThread(String str, String str2, Handler handler) {
        this.outputPath = str2;
        this.text = str;
        this.handler = handler;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        synchronized (this.handler) {
            writeFile(this.text, new File(this.outputPath));
        }
    }

    private void writeFile(String str, File file) throws Throwable {
        boolean z;
        if (!file.getParentFile().exists()) {
            file.getParentFile().mkdirs();
        }
        OutputStreamWriter outputStreamWriter = null;
        try {
            try {
                OutputStreamWriter outputStreamWriter2 = new OutputStreamWriter(new FileOutputStream(file), "utf-8");
                try {
                    outputStreamWriter2.write(str);
                    outputStreamWriter2.flush();
                    try {
                        outputStreamWriter2.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                    z = true;
                } catch (IOException e2) {
                    e = e2;
                    outputStreamWriter = outputStreamWriter2;
                    e.printStackTrace();
                    if (outputStreamWriter != null) {
                        try {
                            outputStreamWriter.close();
                        } catch (IOException e3) {
                            e3.printStackTrace();
                        }
                    }
                    z = false;
                } catch (Throwable th) {
                    th = th;
                    outputStreamWriter = outputStreamWriter2;
                    if (outputStreamWriter != null) {
                        try {
                            outputStreamWriter.close();
                        } catch (IOException e4) {
                            e4.printStackTrace();
                        }
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (IOException e5) {
            e = e5;
        }
        if (z) {
            Handler handler = this.handler;
            if (handler != null) {
                handler.sendMessage(Message.obtain(handler, 513));
                return;
            }
            return;
        }
        Handler handler2 = this.handler;
        if (handler2 != null) {
            handler2.sendMessage(Message.obtain(handler2, MSG_WRITE_FAIL));
        }
    }
}
