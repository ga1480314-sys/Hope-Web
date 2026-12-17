package org.apache.tools.ant.util;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import org.apache.tools.ant.types.Mapper;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ContainerMapper implements FileNameMapper {
    private List<FileNameMapper> mappers = new ArrayList();

    @Override // org.apache.tools.ant.util.FileNameMapper
    public void setFrom(String str) {
    }

    @Override // org.apache.tools.ant.util.FileNameMapper
    public void setTo(String str) {
    }

    public void addConfiguredMapper(Mapper mapper) {
        add(mapper.getImplementation());
    }

    public void addConfigured(FileNameMapper fileNameMapper) {
        add(fileNameMapper);
    }

    public synchronized void add(FileNameMapper fileNameMapper) {
        if (this != fileNameMapper) {
            if (!(fileNameMapper instanceof ContainerMapper) || !((ContainerMapper) fileNameMapper).contains(this)) {
                this.mappers.add(fileNameMapper);
            }
        }
        throw new IllegalArgumentException("Circular mapper containment condition detected");
    }

    protected synchronized boolean contains(FileNameMapper fileNameMapper) {
        Iterator<FileNameMapper> it = this.mappers.iterator();
        while (true) {
            if (!it.hasNext()) {
                return false;
            }
            FileNameMapper next = it.next();
            if (next == fileNameMapper) {
                return true;
            }
            if ((next instanceof ContainerMapper) && ((ContainerMapper) next).contains(fileNameMapper)) {
                return true;
            }
        }
    }

    public synchronized List<FileNameMapper> getMappers() {
        return Collections.unmodifiableList(this.mappers);
    }
}
