package org.apache.tools.ant.taskdefs;

import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedList;
import java.util.List;
import java.util.function.Consumer;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Task;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes2.dex */
public class HostInfo extends Task {
    private static final String ADDR4 = "ADDR4";
    private static final String ADDR6 = "ADDR6";
    private static final String DEF_DOMAIN = "localdomain";
    private static final String DEF_LOCAL_ADDR4 = "127.0.0.1";
    private static final String DEF_LOCAL_ADDR6 = "::1";
    private static final String DEF_LOCAL_NAME = "localhost";
    private static final String DEF_REM_ADDR4 = "0.0.0.0";
    private static final String DEF_REM_ADDR6 = "::";
    private static final String DOMAIN = "DOMAIN";
    private static final String NAME = "NAME";
    private InetAddress best4;
    private InetAddress best6;
    private String host;
    private List<InetAddress> inetAddrs;
    private InetAddress nameAddr;
    private String prefix = "";

    public void setPrefix(String str) {
        this.prefix = str;
        if (str.endsWith(BranchConfig.LOCAL_REPOSITORY)) {
            return;
        }
        this.prefix += BranchConfig.LOCAL_REPOSITORY;
    }

    public void setHost(String str) {
        this.host = str;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        String str = this.host;
        if (str == null || str.isEmpty()) {
            executeLocal();
        } else {
            executeRemote();
        }
    }

    private void executeLocal() {
        try {
            this.inetAddrs = new LinkedList();
            Collections.list(NetworkInterface.getNetworkInterfaces()).forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.HostInfo$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.m2067lambda$executeLocal$0$orgapachetoolsanttaskdefsHostInfo((NetworkInterface) obj);
                }
            });
            selectAddresses();
            InetAddress inetAddress = this.nameAddr;
            if (inetAddress != null && hasHostName(inetAddress)) {
                setDomainAndName(this.nameAddr.getCanonicalHostName());
            } else {
                setProperty(DOMAIN, DEF_DOMAIN);
                setProperty(NAME, "localhost");
            }
            InetAddress inetAddress2 = this.best4;
            if (inetAddress2 != null) {
                setProperty(ADDR4, inetAddress2.getHostAddress());
            } else {
                setProperty(ADDR4, DEF_LOCAL_ADDR4);
            }
            InetAddress inetAddress3 = this.best6;
            if (inetAddress3 != null) {
                setProperty(ADDR6, inetAddress3.getHostAddress());
            } else {
                setProperty(ADDR6, DEF_LOCAL_ADDR6);
            }
        } catch (Exception e) {
            log("Error retrieving local host information", e, 1);
            setProperty(DOMAIN, DEF_DOMAIN);
            setProperty(NAME, "localhost");
            setProperty(ADDR4, DEF_LOCAL_ADDR4);
            setProperty(ADDR6, DEF_LOCAL_ADDR6);
        }
    }

    /* JADX INFO: renamed from: lambda$executeLocal$0$org-apache-tools-ant-taskdefs-HostInfo, reason: not valid java name */
    /* synthetic */ void m2067lambda$executeLocal$0$orgapachetoolsanttaskdefsHostInfo(NetworkInterface networkInterface) {
        this.inetAddrs.addAll(Collections.list(networkInterface.getInetAddresses()));
    }

    private boolean hasHostName(InetAddress inetAddress) {
        return !inetAddress.getHostAddress().equals(inetAddress.getCanonicalHostName());
    }

    private void selectAddresses() {
        for (InetAddress inetAddress : this.inetAddrs) {
            if (!inetAddress.isMulticastAddress()) {
                if (inetAddress instanceof Inet4Address) {
                    this.best4 = selectBestAddress(this.best4, inetAddress);
                } else if (inetAddress instanceof Inet6Address) {
                    this.best6 = selectBestAddress(this.best6, inetAddress);
                }
            }
        }
        this.nameAddr = selectBestAddress(this.best4, this.best6);
    }

    private InetAddress selectBestAddress(InetAddress inetAddress, InetAddress inetAddress2) {
        if (inetAddress != null) {
            if (inetAddress2 == null || inetAddress2.isLoopbackAddress()) {
                return inetAddress;
            }
            if (inetAddress2.isLinkLocalAddress()) {
                if (!inetAddress.isLoopbackAddress()) {
                    return inetAddress;
                }
            } else if (inetAddress2.isSiteLocalAddress()) {
                if (!inetAddress.isLoopbackAddress() && !inetAddress.isLinkLocalAddress() && (!inetAddress.isSiteLocalAddress() || hasHostName(inetAddress))) {
                    return inetAddress;
                }
            } else if (!inetAddress.isLoopbackAddress() && !inetAddress.isLinkLocalAddress() && !inetAddress.isSiteLocalAddress() && hasHostName(inetAddress)) {
                return inetAddress;
            }
        }
        return inetAddress2;
    }

    private void executeRemote() {
        try {
            this.inetAddrs = Arrays.asList(InetAddress.getAllByName(this.host));
            selectAddresses();
            InetAddress inetAddress = this.nameAddr;
            if (inetAddress != null && hasHostName(inetAddress)) {
                setDomainAndName(this.nameAddr.getCanonicalHostName());
            } else {
                setDomainAndName(this.host);
            }
            InetAddress inetAddress2 = this.best4;
            if (inetAddress2 != null) {
                setProperty(ADDR4, inetAddress2.getHostAddress());
            } else {
                setProperty(ADDR4, DEF_REM_ADDR4);
            }
            InetAddress inetAddress3 = this.best6;
            if (inetAddress3 != null) {
                setProperty(ADDR6, inetAddress3.getHostAddress());
            } else {
                setProperty(ADDR6, DEF_REM_ADDR6);
            }
        } catch (Exception e) {
            log("Error retrieving remote host information for host:" + this.host + BranchConfig.LOCAL_REPOSITORY, e, 1);
            setDomainAndName(this.host);
            setProperty(ADDR4, DEF_REM_ADDR4);
            setProperty(ADDR6, DEF_REM_ADDR6);
        }
    }

    private void setDomainAndName(String str) {
        int iIndexOf = str.indexOf(46);
        if (iIndexOf > 0) {
            setProperty(NAME, str.substring(0, iIndexOf));
            setProperty(DOMAIN, str.substring(iIndexOf + 1));
        } else {
            setProperty(NAME, str);
            setProperty(DOMAIN, DEF_DOMAIN);
        }
    }

    private void setProperty(String str, String str2) {
        getProject().setNewProperty(this.prefix + str, str2);
    }
}
