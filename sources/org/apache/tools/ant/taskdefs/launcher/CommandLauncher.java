package org.apache.tools.ant.taskdefs.launcher;

import java.io.File;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.util.Optional;
import java.util.function.Function;
import java.util.function.Supplier;
import org.apache.tools.ant.MagicNames;
import org.apache.tools.ant.Project;
import org.apache.tools.ant.taskdefs.condition.Os;
import org.apache.tools.ant.types.Commandline;
import org.apache.tools.ant.util.FileUtils;

/* JADX INFO: loaded from: classes2.dex */
public class CommandLauncher {
    protected static final FileUtils FILE_UTILS = FileUtils.getFileUtils();
    private static CommandLauncher shellLauncher;
    private static CommandLauncher vmLauncher;

    static {
        vmLauncher = null;
        shellLauncher = null;
        if (!Os.isFamily(Os.FAMILY_OS2)) {
            vmLauncher = new Java13CommandLauncher();
        }
        if (Os.isFamily(Os.FAMILY_MAC) && !Os.isFamily(Os.FAMILY_UNIX)) {
            shellLauncher = new MacCommandLauncher(new CommandLauncher());
            return;
        }
        if (Os.isFamily(Os.FAMILY_OS2)) {
            shellLauncher = new OS2CommandLauncher(new CommandLauncher());
            return;
        }
        if (Os.isFamily(Os.FAMILY_WINDOWS)) {
            CommandLauncher commandLauncher = new CommandLauncher();
            if (!Os.isFamily(Os.FAMILY_9X)) {
                shellLauncher = new WinNTCommandLauncher(commandLauncher);
                return;
            } else {
                shellLauncher = new ScriptCommandLauncher("bin/antRun.bat", commandLauncher);
                return;
            }
        }
        if (Os.isFamily(Os.FAMILY_NETWARE)) {
            shellLauncher = new PerlScriptCommandLauncher("bin/antRun.pl", new CommandLauncher());
        } else if (Os.isFamily(Os.FAMILY_VMS)) {
            shellLauncher = new VmsCommandLauncher();
        } else {
            shellLauncher = new ScriptCommandLauncher("bin/antRun", new CommandLauncher());
        }
    }

    public Process exec(Project project, String[] strArr, String[] strArr2) throws IOException {
        if (project != null) {
            project.log("Execute:CommandLauncher: " + Commandline.describeCommand(strArr), 4);
        }
        return Runtime.getRuntime().exec(strArr, strArr2);
    }

    public Process exec(Project project, String[] strArr, String[] strArr2, File file) throws IOException {
        if (file == null) {
            return exec(project, strArr, strArr2);
        }
        throw new IOException("Cannot execute a process in different directory under this JVM");
    }

    public static CommandLauncher getShellLauncher(Project project) {
        CommandLauncher commandLauncherExtractLauncher = extractLauncher(MagicNames.ANT_SHELL_LAUNCHER_REF_ID, project);
        return commandLauncherExtractLauncher == null ? shellLauncher : commandLauncherExtractLauncher;
    }

    public static CommandLauncher getVMLauncher(Project project) {
        CommandLauncher commandLauncherExtractLauncher = extractLauncher(MagicNames.ANT_VM_LAUNCHER_REF_ID, project);
        return commandLauncherExtractLauncher == null ? vmLauncher : commandLauncherExtractLauncher;
    }

    private static CommandLauncher extractLauncher(final String str, Project project) {
        return (CommandLauncher) Optional.ofNullable(project).map(new Function() { // from class: org.apache.tools.ant.taskdefs.launcher.CommandLauncher$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return CommandLauncher.lambda$extractLauncher$0(str, (Project) obj);
            }
        }).orElseGet(new Supplier() { // from class: org.apache.tools.ant.taskdefs.launcher.CommandLauncher$$ExternalSyntheticLambda1
            @Override // java.util.function.Supplier
            public final Object get() {
                return CommandLauncher.getSystemLauncher(str);
            }
        });
    }

    static /* synthetic */ CommandLauncher lambda$extractLauncher$0(String str, Project project) {
        return (CommandLauncher) project.getReference(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static CommandLauncher getSystemLauncher(String str) {
        String property = System.getProperty(str);
        if (property == null) {
            return null;
        }
        try {
            return (CommandLauncher) Class.forName(property).asSubclass(CommandLauncher.class).getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoSuchMethodException | InvocationTargetException e) {
            System.err.println("Could not instantiate launcher class " + property + ": " + e.getMessage());
            return null;
        }
    }

    public static void setVMLauncher(Project project, CommandLauncher commandLauncher) {
        if (project != null) {
            project.addReference(MagicNames.ANT_VM_LAUNCHER_REF_ID, commandLauncher);
        }
    }

    public static void setShellLauncher(Project project, CommandLauncher commandLauncher) {
        if (project != null) {
            project.addReference(MagicNames.ANT_SHELL_LAUNCHER_REF_ID, commandLauncher);
        }
    }
}
