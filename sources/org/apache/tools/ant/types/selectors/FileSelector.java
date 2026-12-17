package org.apache.tools.ant.types.selectors;

import java.io.File;
import java.util.function.Function;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.taskdefs.ImportTask$$ExternalSyntheticLambda0;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.selectors.ResourceSelector;

/* JADX INFO: loaded from: classes2.dex */
public interface FileSelector extends ResourceSelector {
    boolean isSelected(File file, String str, File file2) throws BuildException;

    @Override // org.apache.tools.ant.types.resources.selectors.ResourceSelector
    default boolean isSelected(Resource resource) {
        return ((Boolean) resource.asOptional(FileProvider.class).map(new ImportTask$$ExternalSyntheticLambda0()).map(new Function() { // from class: org.apache.tools.ant.types.selectors.FileSelector$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Boolean.valueOf(this.f$0.isSelected(null, null, (File) obj));
            }
        }).orElse(false)).booleanValue();
    }
}
