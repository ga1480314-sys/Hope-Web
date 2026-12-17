package org.apache.tools.ant.filters.util;

import java.io.FilterReader;
import java.io.IOException;
import java.io.Reader;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.Vector;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.apache.tools.ant.AntClassLoader;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.filters.BaseFilterReader;
import org.apache.tools.ant.filters.ChainableReader;
import org.apache.tools.ant.types.AntFilterReader;
import org.apache.tools.ant.types.FilterChain;
import org.apache.tools.ant.types.Parameterizable;
import org.apache.tools.ant.types.Path;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public final class ChainReaderHelper {
    private static final int DEFAULT_BUFFER_SIZE = 8192;
    public Reader primaryReader;
    public int bufferSize = 8192;
    public Vector<FilterChain> filterChains = new Vector<>();
    private Project project = null;

    public class ChainReader extends FilterReader {
        private List<AntClassLoader> cleanupLoaders;

        private ChainReader(Reader reader, List<AntClassLoader> list) {
            super(reader);
            this.cleanupLoaders = list;
        }

        public String readFully() throws IOException {
            return ChainReaderHelper.this.readFully(this);
        }

        @Override // java.io.FilterReader, java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            ChainReaderHelper.cleanUpClassLoaders(this.cleanupLoaders);
            super.close();
        }

        protected void finalize() throws Throwable {
            try {
                close();
            } finally {
                super.finalize();
            }
        }
    }

    public ChainReaderHelper() {
    }

    public ChainReaderHelper(Project project, Reader reader, Iterable<FilterChain> iterable) {
        withProject(project).withPrimaryReader(reader).withFilterChains(iterable);
    }

    public void setPrimaryReader(Reader reader) {
        this.primaryReader = reader;
    }

    public ChainReaderHelper withPrimaryReader(Reader reader) {
        setPrimaryReader(reader);
        return this;
    }

    public void setProject(Project project) {
        this.project = project;
    }

    public ChainReaderHelper withProject(Project project) {
        setProject(project);
        return this;
    }

    public Project getProject() {
        return this.project;
    }

    public void setBufferSize(int i) {
        this.bufferSize = i;
    }

    public ChainReaderHelper withBufferSize(int i) {
        setBufferSize(i);
        return this;
    }

    public void setFilterChains(Vector<FilterChain> vector) {
        this.filterChains = vector;
    }

    public ChainReaderHelper withFilterChains(Iterable<FilterChain> iterable) {
        Vector<FilterChain> vector;
        if (iterable instanceof Vector) {
            vector = (Vector) iterable;
        } else {
            final Vector<FilterChain> vector2 = new Vector<>();
            Objects.requireNonNull(vector2);
            iterable.forEach(new Consumer() { // from class: org.apache.tools.ant.filters.util.ChainReaderHelper$$ExternalSyntheticLambda4
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    vector2.add((FilterChain) obj);
                }
            });
            vector = vector2;
        }
        setFilterChains(vector);
        return this;
    }

    public ChainReaderHelper with(Consumer<ChainReaderHelper> consumer) {
        consumer.accept(this);
        return this;
    }

    public ChainReader getAssembledReader() throws BuildException {
        Reader readerExpandReader = this.primaryReader;
        if (readerExpandReader == null) {
            throw new BuildException("primaryReader must not be null.");
        }
        ArrayList arrayList = new ArrayList();
        List list = (List) this.filterChains.stream().map(new Function() { // from class: org.apache.tools.ant.filters.util.ChainReaderHelper$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((FilterChain) obj).getFilterReaders();
            }
        }).flatMap(new Function() { // from class: org.apache.tools.ant.filters.util.ChainReaderHelper$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Vector) obj).stream();
            }
        }).collect(Collectors.toList());
        if (!list.isEmpty()) {
            try {
                for (Object obj : list) {
                    if (obj instanceof AntFilterReader) {
                        readerExpandReader = expandReader((AntFilterReader) obj, readerExpandReader, arrayList);
                    } else if (obj instanceof ChainableReader) {
                        setProjectOnObject(obj);
                        readerExpandReader = ((ChainableReader) obj).chain(readerExpandReader);
                        setProjectOnObject(readerExpandReader);
                    }
                }
            } catch (Throwable th) {
                if (!arrayList.isEmpty()) {
                    cleanUpClassLoaders(arrayList);
                }
                throw th;
            }
        }
        return new ChainReader(readerExpandReader, arrayList);
    }

    private void setProjectOnObject(Object obj) {
        Project project = this.project;
        if (project == null) {
            return;
        }
        if (obj instanceof BaseFilterReader) {
            ((BaseFilterReader) obj).setProject(project);
        } else {
            project.setProjectReference(obj);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void cleanUpClassLoaders(List<AntClassLoader> list) {
        list.forEach(new Consumer() { // from class: org.apache.tools.ant.filters.util.ChainReaderHelper$$ExternalSyntheticLambda5
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ((AntClassLoader) obj).cleanup();
            }
        });
    }

    public String readFully(Reader reader) throws IOException {
        return FileUtils.readFully(reader, this.bufferSize);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v6, types: [java.lang.Class, java.lang.Class<org.apache.tools.ant.types.Parameterizable>] */
    /* JADX WARN: Type inference failed for: r8v2, types: [java.lang.Object[]] */
    private Reader expandReader(AntFilterReader antFilterReader, Reader reader, List<AntClassLoader> list) {
        Class clsAsSubclass;
        final ?? className = antFilterReader.getClassName();
        Path classpath = antFilterReader.getClasspath();
        if (className == 0) {
            return reader;
        }
        try {
            try {
                if (classpath == null) {
                    clsAsSubclass = Class.forName(className).asSubclass(FilterReader.class);
                } else {
                    AntClassLoader antClassLoaderCreateClassLoader = antFilterReader.getProject().createClassLoader(classpath);
                    list.add(antClassLoaderCreateClassLoader);
                    clsAsSubclass = Class.forName(className, true, antClassLoaderCreateClassLoader).asSubclass(FilterReader.class);
                }
                Object objNewInstance = ((Constructor) Stream.of((Object[]) clsAsSubclass.getConstructors()).filter(new Predicate() { // from class: org.apache.tools.ant.filters.util.ChainReaderHelper$$ExternalSyntheticLambda2
                    @Override // java.util.function.Predicate
                    public final boolean test(Object obj) {
                        return ChainReaderHelper.lambda$expandReader$0((Constructor) obj);
                    }
                }).findFirst().orElseThrow(new Supplier() { // from class: org.apache.tools.ant.filters.util.ChainReaderHelper$$ExternalSyntheticLambda3
                    @Override // java.util.function.Supplier
                    public final Object get() {
                        return ChainReaderHelper.lambda$expandReader$1(className);
                    }
                })).newInstance(reader);
                setProjectOnObject(objNewInstance);
                className = Parameterizable.class;
                if (className.isAssignableFrom(clsAsSubclass)) {
                    ((Parameterizable) objNewInstance).setParameters(antFilterReader.getParams());
                }
                return (Reader) objNewInstance;
            } catch (ClassCastException unused) {
                throw new BuildException("%s does not extend %s", (Object[]) new Object[]{className, FilterReader.class.getName()});
            }
        } catch (ClassNotFoundException e) {
            e = e;
            throw new BuildException(e);
        } catch (IllegalAccessException e2) {
            e = e2;
            throw new BuildException(e);
        } catch (InstantiationException e3) {
            e = e3;
            throw new BuildException(e);
        } catch (InvocationTargetException e4) {
            e = e4;
            throw new BuildException(e);
        }
    }

    static /* synthetic */ boolean lambda$expandReader$0(Constructor constructor) {
        return constructor.getParameterCount() == 1 && constructor.getParameterTypes()[0].isAssignableFrom(Reader.class);
    }

    static /* synthetic */ BuildException lambda$expandReader$1(String str) {
        return new BuildException("%s does not define a public constructor that takes in a %s as its single argument.", str, Reader.class.getSimpleName());
    }
}
