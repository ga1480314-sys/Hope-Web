package org.apache.tools.ant.types;

import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;

/* JADX INFO: loaded from: classes2.dex */
public class Reference {
    private Project project;
    private String refid;

    @Deprecated
    public Reference() {
    }

    @Deprecated
    public Reference(String str) {
        setRefId(str);
    }

    public Reference(Project project, String str) {
        setRefId(str);
        setProject(project);
    }

    public void setRefId(String str) {
        this.refid = str;
    }

    public String getRefId() {
        return this.refid;
    }

    public void setProject(Project project) {
        this.project = project;
    }

    public Project getProject() {
        return this.project;
    }

    public <T> T getReferencedObject(Project project) throws BuildException {
        String str = this.refid;
        if (str == null) {
            throw new BuildException("No reference specified");
        }
        Project project2 = this.project;
        T t = project2 == null ? (T) project.getReference(str) : (T) project2.getReference(str);
        if (t != null) {
            return t;
        }
        throw new BuildException("Reference " + this.refid + " not found.");
    }

    public <T> T getReferencedObject() throws BuildException {
        Project project = this.project;
        if (project == null) {
            throw new BuildException("No project set on reference to " + this.refid);
        }
        return (T) getReferencedObject(project);
    }
}
