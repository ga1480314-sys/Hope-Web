package org.eclipse.jgit.internal.storage.file;

import org.eclipse.jgit.lib.Config;
import org.eclipse.jgit.lib.ConfigConstants;
import org.eclipse.jgit.lib.CoreConfig;

/* JADX INFO: loaded from: classes3.dex */
class WriteConfig {
    static final Config.SectionParser<WriteConfig> KEY = new Config.SectionParser() { // from class: org.eclipse.jgit.internal.storage.file.WriteConfig$$ExternalSyntheticLambda0
        @Override // org.eclipse.jgit.lib.Config.SectionParser
        public final Object parse(Config config) {
            return WriteConfig.$r8$lambda$WzFlZiRvupL_T86zQGSKjdmgdmU(config);
        }
    };
    private final int compression;
    private final boolean fsyncObjectFiles;
    private final boolean fsyncRefFiles;

    public static /* synthetic */ WriteConfig $r8$lambda$WzFlZiRvupL_T86zQGSKjdmgdmU(Config config) {
        return new WriteConfig(config);
    }

    private WriteConfig(Config config) {
        this.compression = ((CoreConfig) config.get(CoreConfig.KEY)).getCompression();
        this.fsyncObjectFiles = config.getBoolean(ConfigConstants.CONFIG_CORE_SECTION, "fsyncobjectfiles", false);
        this.fsyncRefFiles = config.getBoolean(ConfigConstants.CONFIG_CORE_SECTION, "fsyncreffiles", false);
    }

    int getCompression() {
        return this.compression;
    }

    boolean getFSyncObjectFiles() {
        return this.fsyncObjectFiles;
    }

    boolean getFSyncRefFiles() {
        return this.fsyncRefFiles;
    }
}
