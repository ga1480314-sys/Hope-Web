package org.apache.tools.ant.taskdefs;

import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintStream;
import java.io.Reader;
import java.io.StringReader;
import java.nio.charset.Charset;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.sql.SQLWarning;
import java.sql.Statement;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.StringTokenizer;
import java.util.Vector;
import org.apache.commons.lang3.StringUtils;
import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.types.EnumeratedAttribute;
import org.apache.tools.ant.types.FileSet;
import org.apache.tools.ant.types.Resource;
import org.apache.tools.ant.types.ResourceCollection;
import org.apache.tools.ant.types.resources.Appendable;
import org.apache.tools.ant.types.resources.FileProvider;
import org.apache.tools.ant.types.resources.FileResource;
import org.apache.tools.ant.types.resources.Union;
import org.apache.tools.ant.util.FileUtils;
import org.apache.tools.ant.util.KeepAliveOutputStream;

/* JADX INFO: loaded from: classes2.dex */
public class SQLExec extends JDBCTask {
    private boolean rawBlobs;
    private Union resources;
    private int goodSql = 0;
    private int totalSql = 0;
    private Connection conn = null;
    private Statement statement = null;
    private File srcFile = null;
    private String sqlCommand = "";
    private List<Transaction> transactions = new Vector();
    private String delimiter = ";";
    private String delimiterType = DelimiterType.NORMAL;
    private boolean print = false;
    private boolean showheaders = true;
    private boolean showtrailers = true;
    private Resource output = null;
    private String outputEncoding = null;
    private String onError = "abort";
    private String encoding = null;
    private boolean append = false;
    private boolean keepformat = false;
    private boolean escapeProcessing = true;
    private boolean expandProperties = true;
    private boolean strictDelimiterMatching = true;
    private boolean showWarnings = false;
    private String csvColumnSep = ",";
    private String csvQuoteChar = null;
    private boolean treatWarningsAsErrors = false;
    private String errorProperty = null;
    private String warningProperty = null;
    private String rowCountProperty = null;
    private boolean forceCsvQuoteChar = false;

    public static class DelimiterType extends EnumeratedAttribute {
        public static final String NORMAL = "normal";
        public static final String ROW = "row";

        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{NORMAL, ROW};
        }
    }

    public void setSrc(File file) {
        this.srcFile = file;
    }

    public void setExpandProperties(boolean z) {
        this.expandProperties = z;
    }

    public boolean getExpandProperties() {
        return this.expandProperties;
    }

    public void addText(String str) {
        this.sqlCommand += str;
    }

    public void addFileset(FileSet fileSet) {
        add(fileSet);
    }

    public void add(ResourceCollection resourceCollection) {
        if (resourceCollection == null) {
            throw new BuildException("Cannot add null ResourceCollection");
        }
        synchronized (this) {
            if (this.resources == null) {
                this.resources = new Union();
            }
        }
        this.resources.add(resourceCollection);
    }

    public Transaction createTransaction() {
        Transaction transaction = new Transaction();
        this.transactions.add(transaction);
        return transaction;
    }

    public void setEncoding(String str) {
        this.encoding = str;
    }

    public void setDelimiter(String str) {
        this.delimiter = str;
    }

    public void setDelimiterType(DelimiterType delimiterType) {
        this.delimiterType = delimiterType.getValue();
    }

    public void setPrint(boolean z) {
        this.print = z;
    }

    public void setShowheaders(boolean z) {
        this.showheaders = z;
    }

    public void setShowtrailers(boolean z) {
        this.showtrailers = z;
    }

    public void setOutput(File file) {
        setOutput(new FileResource(getProject(), file));
    }

    public void setOutput(Resource resource) {
        this.output = resource;
    }

    public void setOutputEncoding(String str) {
        this.outputEncoding = str;
    }

    public void setAppend(boolean z) {
        this.append = z;
    }

    public void setOnerror(OnError onError) {
        this.onError = onError.getValue();
    }

    public void setKeepformat(boolean z) {
        this.keepformat = z;
    }

    public void setEscapeProcessing(boolean z) {
        this.escapeProcessing = z;
    }

    public void setRawBlobs(boolean z) {
        this.rawBlobs = z;
    }

    public void setStrictDelimiterMatching(boolean z) {
        this.strictDelimiterMatching = z;
    }

    public void setShowWarnings(boolean z) {
        this.showWarnings = z;
    }

    public void setTreatWarningsAsErrors(boolean z) {
        this.treatWarningsAsErrors = z;
    }

    public void setCsvColumnSeparator(String str) {
        this.csvColumnSep = str;
    }

    public void setCsvQuoteCharacter(String str) {
        if (str != null && str.length() > 1) {
            throw new BuildException("The quote character must be a single character.");
        }
        this.csvQuoteChar = str;
    }

    public void setErrorProperty(String str) {
        this.errorProperty = str;
    }

    public void setWarningProperty(String str) {
        this.warningProperty = str;
    }

    public void setRowCountProperty(String str) {
        this.rowCountProperty = str;
    }

    public void setForceCsvQuoteChar(boolean z) {
        this.forceCsvQuoteChar = z;
    }

    @Override // org.apache.tools.ant.Task
    public void execute() throws BuildException {
        Connection connection;
        OutputStream appendOutputStream;
        Appendable appendable;
        PrintStream printStream;
        Vector vector = new Vector(this.transactions);
        String str = this.sqlCommand;
        String strTrim = str.trim();
        this.sqlCommand = strTrim;
        try {
            if (this.srcFile == null && strTrim.isEmpty() && this.resources == null && this.transactions.isEmpty()) {
                throw new BuildException("Source file or resource collection, transactions or sql statement must be set!", getLocation());
            }
            File file = this.srcFile;
            if (file != null && !file.isFile()) {
                throw new BuildException("Source file " + this.srcFile + " is not a file!", getLocation());
            }
            Union union = this.resources;
            if (union != null) {
                Iterator<Resource> it = union.iterator();
                while (it.hasNext()) {
                    createTransaction().setSrcResource(it.next());
                }
            }
            Transaction transactionCreateTransaction = createTransaction();
            transactionCreateTransaction.setSrc(this.srcFile);
            transactionCreateTransaction.addText(this.sqlCommand);
            try {
                if (getConnection() != null) {
                    try {
                        PrintStream printStreamWrapSystemOut = KeepAliveOutputStream.wrapSystemOut();
                        try {
                            if (this.output != null) {
                                log("Opening PrintStream to output Resource " + this.output, 3);
                                FileProvider fileProvider = (FileProvider) this.output.as(FileProvider.class);
                                if (fileProvider != null) {
                                    appendOutputStream = FileUtils.newOutputStream(fileProvider.getFile().toPath(), this.append);
                                } else {
                                    appendOutputStream = (!this.append || (appendable = (Appendable) this.output.as(Appendable.class)) == null) ? null : appendable.getAppendOutputStream();
                                    if (appendOutputStream == null) {
                                        appendOutputStream = this.output.getOutputStream();
                                        if (this.append) {
                                            log("Ignoring append=true for non-appendable resource " + this.output, 1);
                                        }
                                    }
                                }
                                if (this.outputEncoding != null) {
                                    printStream = new PrintStream((OutputStream) new BufferedOutputStream(appendOutputStream), false, this.outputEncoding);
                                } else {
                                    printStream = new PrintStream(new BufferedOutputStream(appendOutputStream));
                                }
                                printStreamWrapSystemOut = printStream;
                            }
                            Iterator<Transaction> it2 = this.transactions.iterator();
                            while (it2.hasNext()) {
                                it2.next().runTransaction(printStreamWrapSystemOut);
                                if (!isAutocommit()) {
                                    log("Committing transaction", 3);
                                    getConnection().commit();
                                }
                            }
                            FileUtils.close((OutputStream) printStreamWrapSystemOut);
                            try {
                                FileUtils.close(getStatement());
                            } catch (SQLException unused) {
                            }
                            connection = getConnection();
                        } catch (Throwable th) {
                            FileUtils.close((OutputStream) printStreamWrapSystemOut);
                            throw th;
                        }
                    } catch (IOException | SQLException e) {
                        closeQuietly();
                        setErrorProperty();
                        if ("abort".equals(this.onError)) {
                            throw new BuildException(e, getLocation());
                        }
                        try {
                            FileUtils.close(getStatement());
                        } catch (SQLException unused2) {
                        }
                        connection = getConnection();
                    }
                    FileUtils.close(connection);
                    log(this.goodSql + " of " + this.totalSql + " SQL statements executed successfully");
                    this.transactions = vector;
                    this.sqlCommand = str;
                    return;
                }
                this.transactions = vector;
                this.sqlCommand = str;
            } catch (Throwable th2) {
                try {
                    FileUtils.close(getStatement());
                } catch (SQLException unused3) {
                }
                FileUtils.close(getConnection());
                throw th2;
            }
        } catch (Throwable th3) {
            this.transactions = vector;
            this.sqlCommand = str;
            throw th3;
        }
    }

    protected void runStatements(Reader reader, PrintStream printStream) throws SQLException, IOException {
        StringBuffer stringBuffer = new StringBuffer();
        BufferedReader bufferedReader = new BufferedReader(reader);
        while (true) {
            String line = bufferedReader.readLine();
            if (line == null) {
                break;
            }
            if (!this.keepformat) {
                line = line.trim();
            }
            if (this.expandProperties) {
                line = getProject().replaceProperties(line);
            }
            if (!this.keepformat) {
                if (!line.startsWith("//") && !line.startsWith("--")) {
                    StringTokenizer stringTokenizer = new StringTokenizer(line);
                    if (!stringTokenizer.hasMoreTokens() || !"REM".equalsIgnoreCase(stringTokenizer.nextToken())) {
                    }
                }
            }
            stringBuffer.append(this.keepformat ? "\n" : StringUtils.SPACE).append(line);
            if (!this.keepformat && line.contains("--")) {
                stringBuffer.append("\n");
            }
            int iLastDelimiterPosition = lastDelimiterPosition(stringBuffer, line);
            if (iLastDelimiterPosition > -1) {
                execSQL(stringBuffer.substring(0, iLastDelimiterPosition), printStream);
                stringBuffer.replace(0, stringBuffer.length(), "");
            }
        }
        if (stringBuffer.length() > 0) {
            execSQL(stringBuffer.toString(), printStream);
        }
    }

    protected void execSQL(String str, PrintStream printStream) throws SQLException {
        if (str.trim().isEmpty()) {
            return;
        }
        ResultSet resultSet = null;
        try {
            try {
                this.totalSql++;
                log("SQL: " + str, 3);
                boolean zExecute = getStatement().execute(str);
                int updateCount = getStatement().getUpdateCount();
                int i = 0;
                while (true) {
                    if (updateCount != -1) {
                        i += updateCount;
                    }
                    if (zExecute) {
                        resultSet = getStatement().getResultSet();
                        printWarnings(resultSet.getWarnings(), false);
                        resultSet.clearWarnings();
                        if (this.print) {
                            printResults(resultSet, printStream);
                        }
                    }
                    zExecute = getStatement().getMoreResults();
                    updateCount = getStatement().getUpdateCount();
                    if (!zExecute && updateCount == -1) {
                        break;
                    }
                }
                printWarnings(getStatement().getWarnings(), false);
                getStatement().clearWarnings();
                log(i + " rows affected", 3);
                if (i != -1) {
                    setRowCountProperty(i);
                }
                if (this.print && this.showtrailers) {
                    printStream.println(i + " rows affected");
                }
                printWarnings(getConnection().getWarnings(), true);
                getConnection().clearWarnings();
                this.goodSql++;
            } catch (SQLException e) {
                log("Failed to execute: " + str, 0);
                setErrorProperty();
                if (!"abort".equals(this.onError)) {
                    log(e.toString(), 0);
                }
                if (!"continue".equals(this.onError)) {
                    throw e;
                }
            }
            FileUtils.close(resultSet);
        } catch (Throwable th) {
            FileUtils.close(resultSet);
            throw th;
        }
    }

    @Deprecated
    protected void printResults(PrintStream printStream) throws SQLException {
        ResultSet resultSet = getStatement().getResultSet();
        try {
            printResults(resultSet, printStream);
            if (resultSet != null) {
                resultSet.close();
            }
        } catch (Throwable th) {
            if (resultSet != null) {
                try {
                    resultSet.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    protected void printResults(ResultSet resultSet, PrintStream printStream) throws SQLException {
        if (resultSet != null) {
            log("Processing new result set.", 3);
            ResultSetMetaData metaData = resultSet.getMetaData();
            int columnCount = metaData.getColumnCount();
            if (columnCount > 0) {
                if (this.showheaders) {
                    printStream.print(maybeQuote(metaData.getColumnName(1)));
                    for (int i = 2; i <= columnCount; i++) {
                        printStream.print(this.csvColumnSep);
                        printStream.print(maybeQuote(metaData.getColumnName(i)));
                    }
                    printStream.println();
                }
                while (resultSet.next()) {
                    printValue(resultSet, 1, printStream);
                    for (int i2 = 2; i2 <= columnCount; i2++) {
                        printStream.print(this.csvColumnSep);
                        printValue(resultSet, i2, printStream);
                    }
                    printStream.println();
                    printWarnings(resultSet.getWarnings(), false);
                }
            }
        }
        printStream.println();
    }

    private void printValue(ResultSet resultSet, int i, PrintStream printStream) throws SQLException {
        if (this.rawBlobs && resultSet.getMetaData().getColumnType(i) == 2004) {
            if (resultSet.getBlob(i) != null) {
                new StreamPumper(resultSet.getBlob(i).getBinaryStream(), printStream).run();
                return;
            }
            return;
        }
        printStream.print(maybeQuote(resultSet.getString(i)));
    }

    private String maybeQuote(String str) {
        if (this.csvQuoteChar == null || str == null) {
            return str;
        }
        if (!this.forceCsvQuoteChar && !str.contains(this.csvColumnSep) && !str.contains(this.csvQuoteChar)) {
            return str;
        }
        StringBuilder sb = new StringBuilder(this.csvQuoteChar);
        char cCharAt = this.csvQuoteChar.charAt(0);
        for (char c : str.toCharArray()) {
            if (c == cCharAt) {
                sb.append(cCharAt);
            }
            sb.append(c);
        }
        return sb.append(this.csvQuoteChar).toString();
    }

    private void closeQuietly() {
        if (isAutocommit() || getConnection() == null || !"abort".equals(this.onError)) {
            return;
        }
        try {
            getConnection().rollback();
        } catch (SQLException unused) {
        }
    }

    @Override // org.apache.tools.ant.taskdefs.JDBCTask
    protected Connection getConnection() {
        if (this.conn == null) {
            Connection connection = super.getConnection();
            this.conn = connection;
            if (!isValidRdbms(connection)) {
                this.conn = null;
            }
        }
        return this.conn;
    }

    protected Statement getStatement() throws SQLException {
        if (this.statement == null) {
            Statement statementCreateStatement = getConnection().createStatement();
            this.statement = statementCreateStatement;
            statementCreateStatement.setEscapeProcessing(this.escapeProcessing);
        }
        return this.statement;
    }

    public static class OnError extends EnumeratedAttribute {
        @Override // org.apache.tools.ant.types.EnumeratedAttribute
        public String[] getValues() {
            return new String[]{"continue", "stop", "abort"};
        }
    }

    public class Transaction {
        private Resource tSrcResource = null;
        private String tSqlCommand = "";

        public Transaction() {
        }

        public void setSrc(File file) {
            if (file != null) {
                setSrcResource(new FileResource(file));
            }
        }

        public void setSrcResource(Resource resource) {
            if (this.tSrcResource != null) {
                throw new BuildException("only one resource per transaction");
            }
            this.tSrcResource = resource;
        }

        public void addText(String str) {
            if (str != null) {
                this.tSqlCommand += str;
            }
        }

        public void addConfigured(ResourceCollection resourceCollection) {
            if (resourceCollection.size() != 1) {
                throw new BuildException("only single argument resource collections are supported.");
            }
            setSrcResource(resourceCollection.iterator().next());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void runTransaction(PrintStream printStream) throws SQLException, IOException {
            if (!this.tSqlCommand.isEmpty()) {
                SQLExec.this.log("Executing commands", 2);
                SQLExec.this.runStatements(new StringReader(this.tSqlCommand), printStream);
            }
            if (this.tSrcResource != null) {
                SQLExec.this.log("Executing resource: " + this.tSrcResource.toString(), 2);
                InputStreamReader inputStreamReader = new InputStreamReader(this.tSrcResource.getInputStream(), SQLExec.this.encoding == null ? Charset.defaultCharset() : Charset.forName(SQLExec.this.encoding));
                try {
                    SQLExec.this.runStatements(inputStreamReader, printStream);
                    inputStreamReader.close();
                } catch (Throwable th) {
                    try {
                        inputStreamReader.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            }
        }
    }

    public int lastDelimiterPosition(StringBuffer stringBuffer, String str) {
        if (this.strictDelimiterMatching) {
            if ((this.delimiterType.equals(DelimiterType.NORMAL) && org.apache.tools.ant.util.StringUtils.endsWith(stringBuffer, this.delimiter)) || (this.delimiterType.equals(DelimiterType.ROW) && str.equals(this.delimiter))) {
                return stringBuffer.length() - this.delimiter.length();
            }
            return -1;
        }
        String lowerCase = this.delimiter.trim().toLowerCase(Locale.ENGLISH);
        if (DelimiterType.NORMAL.equals(this.delimiterType)) {
            int length = this.delimiter.length() - 1;
            int length2 = stringBuffer.length() - 1;
            while (length2 >= 0 && Character.isWhitespace(stringBuffer.charAt(length2))) {
                length2--;
            }
            if (length2 < length) {
                return -1;
            }
            while (length >= 0) {
                if (stringBuffer.substring(length2, length2 + 1).toLowerCase(Locale.ENGLISH).charAt(0) != lowerCase.charAt(length)) {
                    return -1;
                }
                length2--;
                length--;
            }
            return length2 + 1;
        }
        if (str.trim().toLowerCase(Locale.ENGLISH).equals(lowerCase)) {
            return stringBuffer.length() - str.length();
        }
        return -1;
    }

    private void printWarnings(SQLWarning sQLWarning, boolean z) throws SQLException {
        if (this.showWarnings || z) {
            for (SQLWarning nextWarning = sQLWarning; nextWarning != null; nextWarning = nextWarning.getNextWarning()) {
                log(nextWarning + " sql warning", this.showWarnings ? 1 : 3);
            }
        }
        if (sQLWarning != null) {
            setWarningProperty();
        }
        if (this.treatWarningsAsErrors && sQLWarning != null) {
            throw sQLWarning;
        }
    }

    protected final void setErrorProperty() {
        setProperty(this.errorProperty, "true");
    }

    protected final void setWarningProperty() {
        setProperty(this.warningProperty, "true");
    }

    protected final void setRowCountProperty(int i) {
        setProperty(this.rowCountProperty, Integer.toString(i));
    }

    private void setProperty(String str, String str2) {
        if (str != null) {
            getProject().setNewProperty(str, str2);
        }
    }
}
