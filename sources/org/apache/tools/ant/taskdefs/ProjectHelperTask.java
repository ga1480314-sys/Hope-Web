package org.apache.tools.ant.taskdefs;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Stream;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.ProjectHelper;
import org.apache.tools.ant.ProjectHelperRepository;
import org.apache.tools.ant.Task;

/* JADX INFO: loaded from: classes2.dex */
public class ProjectHelperTask extends Task {
    private List<ProjectHelper> projectHelpers = new ArrayList();

    public synchronized void addConfigured(ProjectHelper projectHelper) {
        this.projectHelpers.add(projectHelper);
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        Stream<R> map = this.projectHelpers.stream().map(new Function() { // from class: org.apache.tools.ant.taskdefs.ProjectHelperTask$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((ProjectHelper) obj).getClass();
            }
        });
        final ProjectHelperRepository projectHelperRepository = ProjectHelperRepository.getInstance();
        Objects.requireNonNull(projectHelperRepository);
        map.forEach(new Consumer() { // from class: org.apache.tools.ant.taskdefs.ProjectHelperTask$$ExternalSyntheticLambda1
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                projectHelperRepository.registerProjectHelper((Class<? extends ProjectHelper>) obj);
            }
        });
    }
}
