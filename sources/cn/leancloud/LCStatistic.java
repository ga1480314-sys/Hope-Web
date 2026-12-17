package cn.leancloud;

/* JADX INFO: loaded from: classes.dex */
public class LCStatistic {
    private String statisticName = null;
    private double statisticValue = 0.0d;
    private int version = 0;
    private LCUser user = null;
    private LCObject object = null;
    private String entity = null;

    public String getStatisticName() {
        return this.statisticName;
    }

    public String getName() {
        return getStatisticName();
    }

    public void setStatisticName(String str) {
        this.statisticName = str;
    }

    public double getStatisticValue() {
        return this.statisticValue;
    }

    public double getValue() {
        return getStatisticValue();
    }

    public void setStatisticValue(double d) {
        this.statisticValue = d;
    }

    public int getVersion() {
        return this.version;
    }

    public void setVersion(int i) {
        this.version = i;
    }

    public LCUser getUser() {
        return this.user;
    }

    public void setUser(LCUser lCUser) {
        this.user = lCUser;
    }

    public LCObject getObject() {
        return this.object;
    }

    public void setObject(LCObject lCObject) {
        this.object = lCObject;
    }

    public String getEntity() {
        return this.entity;
    }

    public void setEntity(String str) {
        this.entity = str;
    }

    public String toString() {
        return "LCStatistic{statisticName='" + this.statisticName + "', statisticValue=" + this.statisticValue + ", version=" + this.version + ", user=" + this.user + ", object=" + this.object + ", entity='" + this.entity + "'}";
    }
}
