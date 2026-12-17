package org.apache.tools.ant.taskdefs.condition;

import java.util.Collections;
import java.util.Enumeration;
import java.util.List;
import java.util.Vector;
import org.apache.tools.ant.ProjectComponent;
import org.apache.tools.ant.taskdefs.Available;
import org.apache.tools.ant.taskdefs.Checksum;
import org.apache.tools.ant.taskdefs.UpToDate;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ConditionBase extends ProjectComponent {
    private List<Condition> conditions = new Vector();
    private String taskName;

    protected ConditionBase() {
        this.taskName = "condition";
        this.taskName = "component";
    }

    protected ConditionBase(String str) {
        this.taskName = "condition";
        this.taskName = str;
    }

    protected int countConditions() {
        return this.conditions.size();
    }

    protected final Enumeration<Condition> getConditions() {
        return Collections.enumeration(this.conditions);
    }

    public void setTaskName(String str) {
        this.taskName = str;
    }

    public String getTaskName() {
        return this.taskName;
    }

    public void addAvailable(Available available) {
        this.conditions.add(available);
    }

    public void addChecksum(Checksum checksum) {
        this.conditions.add(checksum);
    }

    public void addUptodate(UpToDate upToDate) {
        this.conditions.add(upToDate);
    }

    public void addNot(Not not) {
        this.conditions.add(not);
    }

    public void addAnd(And and) {
        this.conditions.add(and);
    }

    public void addOr(Or or) {
        this.conditions.add(or);
    }

    public void addEquals(Equals equals) {
        this.conditions.add(equals);
    }

    public void addOs(Os os) {
        this.conditions.add(os);
    }

    public void addIsSet(IsSet isSet) {
        this.conditions.add(isSet);
    }

    public void addHttp(Http http) {
        this.conditions.add(http);
    }

    public void addSocket(Socket socket) {
        this.conditions.add(socket);
    }

    public void addFilesMatch(FilesMatch filesMatch) {
        this.conditions.add(filesMatch);
    }

    public void addContains(Contains contains) {
        this.conditions.add(contains);
    }

    public void addIsTrue(IsTrue isTrue) {
        this.conditions.add(isTrue);
    }

    public void addIsFalse(IsFalse isFalse) {
        this.conditions.add(isFalse);
    }

    public void addIsReference(IsReference isReference) {
        this.conditions.add(isReference);
    }

    public void addIsFileSelected(IsFileSelected isFileSelected) {
        this.conditions.add(isFileSelected);
    }

    public void add(Condition condition) {
        this.conditions.add(condition);
    }
}
