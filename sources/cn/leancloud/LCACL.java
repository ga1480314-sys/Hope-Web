package cn.leancloud;

import cn.leancloud.json.JSON;
import cn.leancloud.json.JSONObject;
import cn.leancloud.utils.StringUtil;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class LCACL {
    private static final String KEY_READ_PERMISSION = "read";
    private static final String KEY_WRITE_PERMISSION = "write";
    private static final String PUBLIC_KEY = "*";
    private static final String ROLE_PREFIX = "role:";
    private final Map<String, Permissions> permissionsById;

    public static class Permissions extends HashMap<String, Boolean> {
        public Permissions() {
        }

        public Permissions(boolean z, boolean z2) {
            if (z) {
                put(LCACL.KEY_READ_PERMISSION, Boolean.valueOf(z));
            }
            if (z2) {
                put(LCACL.KEY_WRITE_PERMISSION, Boolean.valueOf(z2));
            }
        }

        public Permissions(HashMap<String, Object> map) {
            if (map == null) {
                return;
            }
            Object obj = map.get(LCACL.KEY_READ_PERMISSION);
            Object obj2 = map.get(LCACL.KEY_WRITE_PERMISSION);
            if (obj == null || !(obj instanceof Boolean)) {
                put(LCACL.KEY_READ_PERMISSION, false);
            } else {
                put(LCACL.KEY_READ_PERMISSION, (Boolean) obj);
            }
            if (obj2 == null || !(obj2 instanceof Boolean)) {
                put(LCACL.KEY_WRITE_PERMISSION, false);
            } else {
                put(LCACL.KEY_WRITE_PERMISSION, (Boolean) obj2);
            }
        }

        public Permissions(Permissions permissions) {
            if (permissions == null) {
                return;
            }
            if (permissions.getReadPermission()) {
                put(LCACL.KEY_READ_PERMISSION, true);
            }
            if (permissions.getWritePermission()) {
                put(LCACL.KEY_WRITE_PERMISSION, true);
            }
        }

        boolean getReadPermission() {
            if (containsKey(LCACL.KEY_READ_PERMISSION)) {
                return get(LCACL.KEY_READ_PERMISSION).booleanValue();
            }
            return false;
        }

        boolean getWritePermission() {
            if (containsKey(LCACL.KEY_WRITE_PERMISSION)) {
                return get(LCACL.KEY_WRITE_PERMISSION).booleanValue();
            }
            return false;
        }
    }

    public LCACL() {
        this.permissionsById = new HashMap();
    }

    public LCACL(JSONObject jSONObject) {
        this.permissionsById = new HashMap();
        if (jSONObject != null) {
            for (Map.Entry<String, Object> entry : jSONObject.entrySet()) {
                Object value = entry.getValue();
                if (value != null && (value instanceof HashMap)) {
                    this.permissionsById.put(entry.getKey(), new Permissions((HashMap<String, Object>) entry.getValue()));
                }
            }
        }
    }

    public LCACL(HashMap map) {
        this.permissionsById = new HashMap();
        if (map != null) {
            for (Map.Entry entry : map.entrySet()) {
                Object value = entry.getValue();
                if (value != null && (value instanceof HashMap)) {
                    this.permissionsById.put((String) entry.getKey(), new Permissions((HashMap<String, Object>) entry.getValue()));
                }
            }
        }
    }

    public LCACL(LCACL lcacl) {
        HashMap map = new HashMap();
        this.permissionsById = map;
        map.putAll(lcacl.permissionsById);
    }

    public LCACL(LCUser lCUser) {
        this.permissionsById = new HashMap();
        setReadAccess(lCUser, true);
        setWriteAccess(lCUser, true);
    }

    public Map<String, Permissions> getPermissionsById() {
        return this.permissionsById;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof LCACL) {
            return Objects.equals(getPermissionsById(), ((LCACL) obj).getPermissionsById());
        }
        return false;
    }

    public int hashCode() {
        return Objects.hash(getPermissionsById());
    }

    public JSONObject toJSONObject() {
        return JSON.parseObject(JSON.toJSONString(this.permissionsById));
    }

    private void setPermissionsIfNonEmpty(String str, boolean z, boolean z2) {
        if (!z && !z2) {
            this.permissionsById.remove(str);
        } else {
            this.permissionsById.put(str, new Permissions(z, z2));
        }
    }

    public void setPublicReadAccess(boolean z) {
        setReadAccess("*", z);
    }

    public boolean getPublicReadAccess() {
        return getReadAccess("*");
    }

    public void setPublicWriteAccess(boolean z) {
        setWriteAccess("*", z);
    }

    public boolean getPublicWriteAccess() {
        return getWriteAccess("*");
    }

    public void setReadAccess(String str, boolean z) {
        if (StringUtil.isEmpty(str)) {
            throw new IllegalArgumentException("cannot setRead/WriteAccess for null userId");
        }
        setPermissionsIfNonEmpty(str, z, getWriteAccess(str));
    }

    public boolean getReadAccess(String str) {
        Permissions permissions;
        return (StringUtil.isEmpty(str) || (permissions = this.permissionsById.get(str)) == null || !permissions.getReadPermission()) ? false : true;
    }

    public void setWriteAccess(String str, boolean z) {
        if (StringUtil.isEmpty(str)) {
            throw new IllegalArgumentException("cannot setRead/WriteAccess for null userId");
        }
        setPermissionsIfNonEmpty(str, getReadAccess(str), z);
    }

    public boolean getWriteAccess(String str) {
        Permissions permissions;
        return (StringUtil.isEmpty(str) || (permissions = this.permissionsById.get(str)) == null || !permissions.getWritePermission()) ? false : true;
    }

    public void setReadAccess(LCUser lCUser, boolean z) {
        if (lCUser == null || StringUtil.isEmpty(lCUser.getObjectId())) {
            throw new IllegalArgumentException("cannot setRead/WriteAccess for a user with null id");
        }
        setReadAccess(lCUser.getObjectId(), z);
    }

    public boolean getReadAccess(LCUser lCUser) {
        if (lCUser == null || StringUtil.isEmpty(lCUser.getObjectId())) {
            return false;
        }
        return getReadAccess(lCUser.getObjectId());
    }

    public void setWriteAccess(LCUser lCUser, boolean z) {
        if (lCUser == null || StringUtil.isEmpty(lCUser.getObjectId())) {
            throw new IllegalArgumentException("cannot setRead/WriteAccess for a user with null id");
        }
        setWriteAccess(lCUser.getObjectId(), z);
    }

    public boolean getWriteAccess(LCUser lCUser) {
        if (lCUser == null || StringUtil.isEmpty(lCUser.getObjectId())) {
            return false;
        }
        return getWriteAccess(lCUser.getObjectId());
    }

    public void setRoleReadAccess(String str, boolean z) {
        if (StringUtil.isEmpty(str)) {
            throw new IllegalArgumentException("cannot setRead/WriteAccess to a empty role");
        }
        setReadAccess(ROLE_PREFIX + str, z);
    }

    public boolean getRoleReadAccess(String str) {
        if (StringUtil.isEmpty(str)) {
            return false;
        }
        return getReadAccess(ROLE_PREFIX + str);
    }

    public void setRoleWriteAccess(String str, boolean z) {
        if (StringUtil.isEmpty(str)) {
            throw new IllegalArgumentException("cannot setRead/WriteAccess to a empty role");
        }
        setWriteAccess(ROLE_PREFIX + str, z);
    }

    public boolean getRoleWriteAccess(String str) {
        if (StringUtil.isEmpty(str)) {
            return false;
        }
        return getWriteAccess(ROLE_PREFIX + str);
    }
}
