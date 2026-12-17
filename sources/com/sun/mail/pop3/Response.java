package com.sun.mail.pop3;

import java.io.InputStream;

/* JADX INFO: compiled from: Protocol.java */
/* JADX INFO: loaded from: classes.dex */
class Response {
    boolean ok = false;
    boolean cont = false;
    String data = null;
    InputStream bytes = null;

    Response() {
    }
}
