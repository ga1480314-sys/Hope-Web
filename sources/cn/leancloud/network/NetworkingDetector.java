package cn.leancloud.network;

/* JADX INFO: loaded from: classes.dex */
public interface NetworkingDetector {

    public enum NetworkType {
        WIFI,
        Mobile,
        None
    }

    NetworkType getNetworkType();

    boolean isConnected();
}
