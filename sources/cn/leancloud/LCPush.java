package cn.leancloud;

import cn.leancloud.callback.SendCallback;
import cn.leancloud.core.PaasClient;
import cn.leancloud.json.JSON;
import cn.leancloud.json.JSONObject;
import cn.leancloud.utils.LCUtils;
import cn.leancloud.utils.LogUtil;
import cn.leancloud.utils.StringUtil;
import io.reactivex.Observable;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import java.util.Collection;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class LCPush {
    private static final String APNsTeamIdTag = "apns_team_id";
    private static final String APNsTopicTag = "topic";
    private static final Set<String> DEVICE_TYPES;
    private static final int FlowControlMinValue = 1000;
    private static final String FlowControlTag = "flow_control";
    private static final LCLogger LOGGER = LogUtil.getLogger(LCPush.class);
    private static final String NotificationIdTag = "notification_id";
    private static final String RequestIdTag = "req_id";
    private static final String deviceTypeTag = "deviceType";
    public static final String iOSEnvironmentDev = "dev";
    public static final String iOSEnvironmentProd = "prod";
    private static final String iOSEnvironmentTag = "prod";
    private String cql;
    private long expirationTime;
    private long expirationTimeInterval;
    private LCObject notification;
    private Date pushDate = null;
    private int flowControl = 0;
    private String iOSEnvironment = null;
    private String APNsTopic = null;
    private String APNsTeamId = null;
    private String notificationId = null;
    private String requestId = null;
    private final Set<String> channelSet = new HashSet();
    private final Map<String, Object> pushData = new HashMap();
    private final Set<String> pushTarget = new HashSet(DEVICE_TYPES);
    private LCQuery<? extends LCInstallation> pushQuery = LCInstallation.getQuery();

    static {
        HashSet hashSet = new HashSet();
        DEVICE_TYPES = hashSet;
        hashSet.add("android");
        hashSet.add("ios");
    }

    public Set<String> getChannelSet() {
        return this.channelSet;
    }

    public LCObject getNotification() {
        return this.notification;
    }

    public LCQuery<? extends LCInstallation> getPushQuery() {
        return this.pushQuery;
    }

    public Date getPushDate() {
        return this.pushDate;
    }

    public long getExpirationTime() {
        return this.expirationTime;
    }

    public long getExpirationTimeInterval() {
        return this.expirationTimeInterval;
    }

    public Set<String> getPushTarget() {
        return this.pushTarget;
    }

    public Map<String, Object> getPushData() {
        return this.pushData;
    }

    public int getFlowControl() {
        return this.flowControl;
    }

    public void setFlowControl(int i) {
        if (i < 1000) {
            i = 1000;
        }
        this.flowControl = i;
    }

    public void setiOSEnvironment(String str) {
        this.iOSEnvironment = str;
    }

    public void setAPNsTopic(String str) {
        this.APNsTopic = str;
    }

    public void setAPNsTeamId(String str) {
        this.APNsTeamId = str;
    }

    public void setNotificationId(String str) {
        this.notificationId = str;
    }

    public void setRequestId(String str) {
        this.requestId = str;
    }

    public void setChannel(String str) {
        this.channelSet.clear();
        this.channelSet.add(str);
    }

    public void setChannels(Collection<String> collection) {
        this.channelSet.clear();
        this.channelSet.addAll(collection);
    }

    public void setData(Map<String, Object> map) {
        this.pushData.put("data", map);
    }

    public void setData(JSONObject jSONObject) {
        try {
            HashMap map = new HashMap();
            for (Map.Entry<String, Object> entry : jSONObject.entrySet()) {
                map.put(entry.getKey(), entry.getValue());
            }
            this.pushData.put("data", map);
        } catch (Exception e) {
            LOGGER.w(e);
        }
    }

    private Date expirationDateTime() {
        return new Date(this.expirationTime);
    }

    public void setPushDate(Date date) {
        this.pushDate = date;
    }

    public void setExpirationTime(long j) {
        this.expirationTime = j;
    }

    public void setExpirationTimeInterval(long j) {
        this.expirationTimeInterval = j;
    }

    public void setMessage(String str) {
        this.pushData.clear();
        this.pushData.put("data", LCUtils.createStringObjectMap("alert", str));
    }

    public void setPushToAndroid(boolean z) {
        if (z) {
            this.pushTarget.add("android");
        } else {
            this.pushTarget.remove("android");
        }
    }

    public void setPushToIOS(boolean z) {
        if (z) {
            this.pushTarget.add("ios");
        } else {
            this.pushTarget.remove("ios");
        }
    }

    public void setPushToWindowsPhone(boolean z) {
        if (z) {
            this.pushTarget.add("wp");
        } else {
            this.pushTarget.remove("wp");
        }
    }

    public void setQuery(LCQuery<? extends LCInstallation> lCQuery) {
        this.pushQuery = lCQuery;
    }

    public void setCloudQuery(String str) {
        this.cql = str;
    }

    public void clearExpiration() {
        this.expirationTime = 0L;
        this.expirationTimeInterval = 0L;
    }

    public void send() {
        sendInBackground().blockingFirst();
    }

    public Observable<JSONObject> sendInBackground() {
        try {
            return PaasClient.getPushClient().sendPushRequest(postDataMap());
        } catch (Exception e) {
            return Observable.error(e);
        }
    }

    private Map<String, Object> pushChannelsData() {
        return LCUtils.createStringObjectMap("channels", this.channelSet);
    }

    private Map<String, Object> postDataMap() throws LCException {
        HashMap map = new HashMap();
        if (this.pushQuery != null) {
            if (this.pushTarget.size() == 0) {
                this.pushQuery.whereNotContainedIn(deviceTypeTag, DEVICE_TYPES);
            } else if (this.pushTarget.size() == 1) {
                this.pushQuery.whereEqualTo(deviceTypeTag, this.pushTarget.toArray()[0]);
            }
            Map<String, String> mapAssembleParameters = this.pushQuery.assembleParameters();
            if (mapAssembleParameters.keySet().size() > 0 && !StringUtil.isEmpty(this.cql)) {
                throw new IllegalStateException("You can't use AVQuery and Cloud query at the same time.");
            }
            for (Map.Entry<String, String> entry : mapAssembleParameters.entrySet()) {
                map.put(entry.getKey(), JSON.parse(entry.getValue()));
            }
        }
        if (!StringUtil.isEmpty(this.cql)) {
            map.put("cql", this.cql);
        }
        if (this.channelSet.size() > 0) {
            map.putAll(pushChannelsData());
        }
        if (this.expirationTime > 0) {
            map.put("expiration_time", expirationDateTime());
        }
        if (this.expirationTimeInterval > 0) {
            map.put("push_time", StringUtil.stringFromDate(new Date()));
            map.put("expiration_interval", Long.valueOf(this.expirationTimeInterval));
        }
        Date date = this.pushDate;
        if (date != null) {
            map.put("push_time", StringUtil.stringFromDate(date));
        }
        int i = this.flowControl;
        if (i > 0) {
            map.put(FlowControlTag, Integer.valueOf(i));
        }
        if (!StringUtil.isEmpty(this.iOSEnvironment)) {
            map.put("prod", this.iOSEnvironment);
        }
        if (!StringUtil.isEmpty(this.APNsTopic)) {
            map.put(APNsTopicTag, this.APNsTopic);
        }
        if (!StringUtil.isEmpty(this.APNsTeamId)) {
            map.put(APNsTeamIdTag, this.APNsTeamId);
        }
        if (!StringUtil.isEmpty(this.notificationId)) {
            map.put(NotificationIdTag, this.notificationId);
        }
        map.putAll(this.pushData);
        return map;
    }

    public void sendInBackground(final SendCallback sendCallback) {
        sendInBackground().subscribe(new Observer<JSONObject>() { // from class: cn.leancloud.LCPush.1
            @Override // io.reactivex.Observer
            public void onComplete() {
            }

            @Override // io.reactivex.Observer
            public void onSubscribe(Disposable disposable) {
            }

            @Override // io.reactivex.Observer
            public void onNext(JSONObject jSONObject) {
                LCPush.this.notification = new LCObject("_Notification");
                LCPush.this.notification.resetServerData(jSONObject.getInnerMap());
                SendCallback sendCallback2 = sendCallback;
                if (sendCallback2 != null) {
                    sendCallback2.internalDone(null);
                }
            }

            @Override // io.reactivex.Observer
            public void onError(Throwable th) {
                SendCallback sendCallback2 = sendCallback;
                if (sendCallback2 != null) {
                    sendCallback2.internalDone(new LCException(th));
                }
            }
        });
    }

    public static void sendDataInBackground(JSONObject jSONObject, LCQuery<? extends LCInstallation> lCQuery, SendCallback sendCallback) {
        LCPush lCPush = new LCPush();
        lCPush.setData(jSONObject);
        lCPush.setQuery(lCQuery);
        lCPush.sendInBackground(sendCallback);
    }

    public static Observable<JSONObject> sendDataInBackground(JSONObject jSONObject, LCQuery<? extends LCInstallation> lCQuery) {
        LCPush lCPush = new LCPush();
        lCPush.setData(jSONObject);
        lCPush.setQuery(lCQuery);
        return lCPush.sendInBackground();
    }

    public static Observable<JSONObject> sendMessageInBackground(String str, LCQuery<? extends LCInstallation> lCQuery) {
        LCPush lCPush = new LCPush();
        lCPush.setMessage(str);
        lCPush.setQuery(lCQuery);
        return lCPush.sendInBackground();
    }

    public static void sendMessageInBackground(String str, LCQuery<? extends LCInstallation> lCQuery, SendCallback sendCallback) {
        LCPush lCPush = new LCPush();
        lCPush.setMessage(str);
        lCPush.setQuery(lCQuery);
        lCPush.sendInBackground(sendCallback);
    }
}
