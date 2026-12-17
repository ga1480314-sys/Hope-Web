package cn.leancloud.network;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import cn.leancloud.LCLogger;
import cn.leancloud.util.AndroidUtil;
import cn.leancloud.utils.LogUtil;

/* JADX INFO: loaded from: classes.dex */
public class AndroidNetworkingDetector implements NetworkingDetector {
    private static LCLogger LOGGER = LogUtil.getLogger(AndroidNetworkingDetector.class);
    private Context context;

    public AndroidNetworkingDetector(Context context) {
        this.context = context;
    }

    @Override // cn.leancloud.network.NetworkingDetector
    public boolean isConnected() {
        try {
            if (AndroidUtil.checkPermission(this.context, "android.permission.ACCESS_NETWORK_STATE") != 0) {
                LOGGER.w("android.Manifest.permission.ACCESS_NETWORK_STATE is not granted.");
            } else {
                NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.context.getSystemService("connectivity")).getActiveNetworkInfo();
                if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
                    return true;
                }
            }
            return false;
        } catch (Exception e) {
            LOGGER.w("failed to detect networking status.", e);
            return false;
        }
    }

    @Override // cn.leancloud.network.NetworkingDetector
    public NetworkingDetector.NetworkType getNetworkType() {
        NetworkingDetector.NetworkType networkType = NetworkingDetector.NetworkType.None;
        if (AndroidUtil.checkPermission(this.context, "android.permission.ACCESS_NETWORK_STATE") != 0) {
            LOGGER.w("android.Manifest.permission.ACCESS_NETWORK_STATE is not granted.");
            return networkType;
        }
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.context.getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo == null) {
            return networkType;
        }
        int type = activeNetworkInfo.getType();
        if (type != 0) {
            return type != 1 ? networkType : NetworkingDetector.NetworkType.WIFI;
        }
        return NetworkingDetector.NetworkType.Mobile;
    }
}
