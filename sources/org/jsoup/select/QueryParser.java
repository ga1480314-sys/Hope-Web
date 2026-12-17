package org.jsoup.select;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.text.Typography;
import org.eclipse.jgit.lib.BranchConfig;
import org.jsoup.helper.Validate;
import org.jsoup.internal.Normalizer;
import org.jsoup.internal.StringUtil;
import org.jsoup.parser.TokenQueue;
import org.slf4j.Marker;

/* JADX INFO: loaded from: classes3.dex */
public class QueryParser {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private final List<Evaluator> evals = new ArrayList();
    private final String query;
    private final TokenQueue tq;
    private static final char[] combinators = {',', Typography.greater, '+', '~', ' '};
    private static final String[] AttributeEvals = {"=", "!=", "^=", "$=", "*=", "~="};
    private static final Pattern NTH_AB = Pattern.compile("(([+-])?(\\d+)?)n(\\s*([+-])?\\s*\\d+)?", 2);
    private static final Pattern NTH_B = Pattern.compile("([+-])?(\\d+)");

    private QueryParser(String str) {
        Validate.notEmpty(str);
        String strTrim = str.trim();
        this.query = strTrim;
        this.tq = new TokenQueue(strTrim);
    }

    public static Evaluator parse(String str) {
        try {
            return new QueryParser(str).parse();
        } catch (IllegalArgumentException e) {
            throw new Selector.SelectorParseException(e.getMessage());
        }
    }

    Evaluator parse() {
        this.tq.consumeWhitespace();
        if (this.tq.matchesAny(combinators)) {
            this.evals.add(new StructuralEvaluator.Root());
            combinator(this.tq.consume());
        } else {
            findElements();
        }
        while (!this.tq.isEmpty()) {
            boolean zConsumeWhitespace = this.tq.consumeWhitespace();
            if (this.tq.matchesAny(combinators)) {
                combinator(this.tq.consume());
            } else if (zConsumeWhitespace) {
                combinator(' ');
            } else {
                findElements();
            }
        }
        if (this.evals.size() == 1) {
            return this.evals.get(0);
        }
        return new CombiningEvaluator.And(this.evals);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0046  */
    /* JADX WARN: Code duplicated, block: B:14:0x004a  */
    /* JADX WARN: Code duplicated, block: B:16:0x004e  */
    /* JADX WARN: Code duplicated, block: B:18:0x0052 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x0054  */
    /* JADX WARN: Code duplicated, block: B:21:0x0058  */
    /* JADX WARN: Code duplicated, block: B:22:0x005b  */
    /* JADX WARN: Code duplicated, block: B:24:0x0068  */
    /* JADX WARN: Code duplicated, block: B:26:0x0078  */
    /* JADX WARN: Code duplicated, block: B:27:0x0089  */
    /* JADX WARN: Code duplicated, block: B:28:0x009a  */
    /* JADX WARN: Code duplicated, block: B:29:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:32:0x00be  */
    /* JADX WARN: Code duplicated, block: B:33:0x00c5  */
    private void combinator(char c) {
        Evaluator and;
        Evaluator evaluator;
        boolean z;
        CombiningEvaluator.And and2;
        Evaluator evaluator2;
        Evaluator evaluator3;
        CombiningEvaluator.Or or;
        this.tq.consumeWhitespace();
        Evaluator evaluator4 = parse(consumeSubQuery());
        if (this.evals.size() == 1) {
            and = this.evals.get(0);
            if ((and instanceof CombiningEvaluator.Or) && c != ',') {
                z = true;
                evaluator = and;
                and = ((CombiningEvaluator.Or) and).rightMostEvaluator();
            }
            this.evals.clear();
            if (c != ' ') {
                and2 = new CombiningEvaluator.And(new StructuralEvaluator.Parent(and), evaluator4);
            } else if (c != '>') {
                and2 = new CombiningEvaluator.And(new StructuralEvaluator.ImmediateParent(and), evaluator4);
            } else if (c != '~') {
                and2 = new CombiningEvaluator.And(new StructuralEvaluator.PreviousSibling(and), evaluator4);
            } else {
                if (c != '+') {
                    and2 = new CombiningEvaluator.And(new StructuralEvaluator.ImmediatePreviousSibling(and), evaluator4);
                } else if (c == ',') {
                    if (and instanceof CombiningEvaluator.Or) {
                        or = (CombiningEvaluator.Or) and;
                    } else {
                        CombiningEvaluator.Or or2 = new CombiningEvaluator.Or();
                        or2.add(and);
                        or = or2;
                    }
                    or.add(evaluator4);
                    evaluator2 = or;
                } else {
                    throw new Selector.SelectorParseException("Unknown combinator '%s'", Character.valueOf(c));
                }
                if (z) {
                    ((CombiningEvaluator.Or) evaluator).replaceRightMostEvaluator(evaluator2);
                    evaluator3 = evaluator;
                } else {
                    evaluator3 = evaluator2;
                }
                this.evals.add(evaluator3);
            }
            evaluator2 = and2;
            if (z) {
                ((CombiningEvaluator.Or) evaluator).replaceRightMostEvaluator(evaluator2);
                evaluator3 = evaluator;
            } else {
                evaluator3 = evaluator2;
            }
            this.evals.add(evaluator3);
        }
        and = new CombiningEvaluator.And(this.evals);
        evaluator = and;
        z = false;
        this.evals.clear();
        if (c != ' ') {
            and2 = new CombiningEvaluator.And(new StructuralEvaluator.Parent(and), evaluator4);
        } else if (c != '>') {
            and2 = new CombiningEvaluator.And(new StructuralEvaluator.ImmediateParent(and), evaluator4);
        } else if (c != '~') {
            and2 = new CombiningEvaluator.And(new StructuralEvaluator.PreviousSibling(and), evaluator4);
        } else {
            if (c != '+') {
                and2 = new CombiningEvaluator.And(new StructuralEvaluator.ImmediatePreviousSibling(and), evaluator4);
            } else if (c == ',') {
                if (and instanceof CombiningEvaluator.Or) {
                    or = (CombiningEvaluator.Or) and;
                } else {
                    CombiningEvaluator.Or or3 = new CombiningEvaluator.Or();
                    or3.add(and);
                    or = or3;
                }
                or.add(evaluator4);
                evaluator2 = or;
            } else {
                throw new Selector.SelectorParseException("Unknown combinator '%s'", Character.valueOf(c));
            }
            if (z) {
                ((CombiningEvaluator.Or) evaluator).replaceRightMostEvaluator(evaluator2);
                evaluator3 = evaluator;
            } else {
                evaluator3 = evaluator2;
            }
            this.evals.add(evaluator3);
        }
        evaluator2 = and2;
        if (z) {
            ((CombiningEvaluator.Or) evaluator).replaceRightMostEvaluator(evaluator2);
            evaluator3 = evaluator;
        } else {
            evaluator3 = evaluator2;
        }
        this.evals.add(evaluator3);
    }

    private String consumeSubQuery() {
        StringBuilder sbBorrowBuilder = StringUtil.borrowBuilder();
        while (!this.tq.isEmpty()) {
            if (this.tq.matches("(")) {
                sbBorrowBuilder.append("(").append(this.tq.chompBalanced('(', ')')).append(")");
            } else if (this.tq.matches("[")) {
                sbBorrowBuilder.append("[").append(this.tq.chompBalanced('[', ']')).append("]");
            } else if (this.tq.matchesAny(combinators)) {
                if (sbBorrowBuilder.length() > 0) {
                    break;
                }
                this.tq.consume();
            } else {
                sbBorrowBuilder.append(this.tq.consume());
            }
        }
        return StringUtil.releaseBuilder(sbBorrowBuilder);
    }

    private void findElements() {
        if (this.tq.matchChomp("#")) {
            byId();
            return;
        }
        if (this.tq.matchChomp(BranchConfig.LOCAL_REPOSITORY)) {
            byClass();
            return;
        }
        if (this.tq.matchesWord() || this.tq.matches("*|")) {
            byTag();
            return;
        }
        if (this.tq.matches("[")) {
            byAttribute();
            return;
        }
        if (this.tq.matchChomp(Marker.ANY_MARKER)) {
            allElements();
            return;
        }
        if (this.tq.matchChomp(":lt(")) {
            indexLessThan();
            return;
        }
        if (this.tq.matchChomp(":gt(")) {
            indexGreaterThan();
            return;
        }
        if (this.tq.matchChomp(":eq(")) {
            indexEquals();
            return;
        }
        if (this.tq.matches(":has(")) {
            has();
            return;
        }
        if (this.tq.matches(":contains(")) {
            contains(false);
            return;
        }
        if (this.tq.matches(":containsOwn(")) {
            contains(true);
            return;
        }
        if (this.tq.matches(":containsWholeText(")) {
            containsWholeText(false);
            return;
        }
        if (this.tq.matches(":containsWholeOwnText(")) {
            containsWholeText(true);
            return;
        }
        if (this.tq.matches(":containsData(")) {
            containsData();
            return;
        }
        if (this.tq.matches(":matches(")) {
            matches(false);
            return;
        }
        if (this.tq.matches(":matchesOwn(")) {
            matches(true);
            return;
        }
        if (this.tq.matches(":matchesWholeText(")) {
            matchesWholeText(false);
            return;
        }
        if (this.tq.matches(":matchesWholeOwnText(")) {
            matchesWholeText(true);
            return;
        }
        if (this.tq.matches(":not(")) {
            not();
            return;
        }
        if (this.tq.matchChomp(":nth-child(")) {
            cssNthChild(false, false);
            return;
        }
        if (this.tq.matchChomp(":nth-last-child(")) {
            cssNthChild(true, false);
            return;
        }
        if (this.tq.matchChomp(":nth-of-type(")) {
            cssNthChild(false, true);
            return;
        }
        if (this.tq.matchChomp(":nth-last-of-type(")) {
            cssNthChild(true, true);
            return;
        }
        if (this.tq.matchChomp(":first-child")) {
            this.evals.add(new Evaluator.IsFirstChild());
            return;
        }
        if (this.tq.matchChomp(":last-child")) {
            this.evals.add(new Evaluator.IsLastChild());
            return;
        }
        if (this.tq.matchChomp(":first-of-type")) {
            this.evals.add(new Evaluator.IsFirstOfType());
            return;
        }
        if (this.tq.matchChomp(":last-of-type")) {
            this.evals.add(new Evaluator.IsLastOfType());
            return;
        }
        if (this.tq.matchChomp(":only-child")) {
            this.evals.add(new Evaluator.IsOnlyChild());
            return;
        }
        if (this.tq.matchChomp(":only-of-type")) {
            this.evals.add(new Evaluator.IsOnlyOfType());
            return;
        }
        if (this.tq.matchChomp(":empty")) {
            this.evals.add(new Evaluator.IsEmpty());
        } else if (this.tq.matchChomp(":root")) {
            this.evals.add(new Evaluator.IsRoot());
        } else {
            if (this.tq.matchChomp(":matchText")) {
                this.evals.add(new Evaluator.MatchText());
                return;
            }
            throw new Selector.SelectorParseException("Could not parse query '%s': unexpected token at '%s'", this.query, this.tq.remainder());
        }
    }

    private void byId() {
        String strConsumeCssIdentifier = this.tq.consumeCssIdentifier();
        Validate.notEmpty(strConsumeCssIdentifier);
        this.evals.add(new Evaluator.Id(strConsumeCssIdentifier));
    }

    private void byClass() {
        String strConsumeCssIdentifier = this.tq.consumeCssIdentifier();
        Validate.notEmpty(strConsumeCssIdentifier);
        this.evals.add(new Evaluator.Class(strConsumeCssIdentifier.trim()));
    }

    private void byTag() {
        String strNormalize = Normalizer.normalize(this.tq.consumeElementSelector());
        Validate.notEmpty(strNormalize);
        if (strNormalize.startsWith("*|")) {
            this.evals.add(new CombiningEvaluator.Or(new Evaluator.Tag(strNormalize.substring(2)), new Evaluator.TagEndsWith(strNormalize.replace("*|", ":"))));
        } else {
            if (strNormalize.contains("|")) {
                strNormalize = strNormalize.replace("|", ":");
            }
            this.evals.add(new Evaluator.Tag(strNormalize));
        }
    }

    private void byAttribute() {
        TokenQueue tokenQueue = new TokenQueue(this.tq.chompBalanced('[', ']'));
        String strConsumeToAny = tokenQueue.consumeToAny(AttributeEvals);
        Validate.notEmpty(strConsumeToAny);
        tokenQueue.consumeWhitespace();
        if (tokenQueue.isEmpty()) {
            if (strConsumeToAny.startsWith("^")) {
                this.evals.add(new Evaluator.AttributeStarting(strConsumeToAny.substring(1)));
                return;
            } else {
                this.evals.add(new Evaluator.Attribute(strConsumeToAny));
                return;
            }
        }
        if (tokenQueue.matchChomp("=")) {
            this.evals.add(new Evaluator.AttributeWithValue(strConsumeToAny, tokenQueue.remainder()));
            return;
        }
        if (tokenQueue.matchChomp("!=")) {
            this.evals.add(new Evaluator.AttributeWithValueNot(strConsumeToAny, tokenQueue.remainder()));
            return;
        }
        if (tokenQueue.matchChomp("^=")) {
            this.evals.add(new Evaluator.AttributeWithValueStarting(strConsumeToAny, tokenQueue.remainder()));
            return;
        }
        if (tokenQueue.matchChomp("$=")) {
            this.evals.add(new Evaluator.AttributeWithValueEnding(strConsumeToAny, tokenQueue.remainder()));
        } else if (tokenQueue.matchChomp("*=")) {
            this.evals.add(new Evaluator.AttributeWithValueContaining(strConsumeToAny, tokenQueue.remainder()));
        } else {
            if (tokenQueue.matchChomp("~=")) {
                this.evals.add(new Evaluator.AttributeWithValueMatching(strConsumeToAny, Pattern.compile(tokenQueue.remainder())));
                return;
            }
            throw new Selector.SelectorParseException("Could not parse attribute query '%s': unexpected token at '%s'", this.query, tokenQueue.remainder());
        }
    }

    private void allElements() {
        this.evals.add(new Evaluator.AllElements());
    }

    private void indexLessThan() {
        this.evals.add(new Evaluator.IndexLessThan(consumeIndex()));
    }

    private void indexGreaterThan() {
        this.evals.add(new Evaluator.IndexGreaterThan(consumeIndex()));
    }

    private void indexEquals() {
        this.evals.add(new Evaluator.IndexEquals(consumeIndex()));
    }

    private void cssNthChild(boolean z, boolean z2) {
        String strNormalize = Normalizer.normalize(this.tq.chompTo(")"));
        Matcher matcher = NTH_AB.matcher(strNormalize);
        Matcher matcher2 = NTH_B.matcher(strNormalize);
        int i = 2;
        int i2 = 1;
        if (!"odd".equals(strNormalize)) {
            if ("even".equals(strNormalize)) {
                i2 = 0;
            } else if (matcher.matches()) {
                int i3 = matcher.group(3) != null ? Integer.parseInt(matcher.group(1).replaceFirst("^\\+", "")) : 1;
                i2 = matcher.group(4) != null ? Integer.parseInt(matcher.group(4).replaceFirst("^\\+", "")) : 0;
                i = i3;
            } else if (matcher2.matches()) {
                i2 = Integer.parseInt(matcher2.group().replaceFirst("^\\+", ""));
                i = 0;
            } else {
                throw new Selector.SelectorParseException("Could not parse nth-index '%s': unexpected format", strNormalize);
            }
        }
        if (z2) {
            if (z) {
                this.evals.add(new Evaluator.IsNthLastOfType(i, i2));
                return;
            } else {
                this.evals.add(new Evaluator.IsNthOfType(i, i2));
                return;
            }
        }
        if (z) {
            this.evals.add(new Evaluator.IsNthLastChild(i, i2));
        } else {
            this.evals.add(new Evaluator.IsNthChild(i, i2));
        }
    }

    private int consumeIndex() {
        String strTrim = this.tq.chompTo(")").trim();
        Validate.isTrue(StringUtil.isNumeric(strTrim), "Index must be numeric");
        return Integer.parseInt(strTrim);
    }

    private void has() {
        this.tq.consume(":has");
        String strChompBalanced = this.tq.chompBalanced('(', ')');
        Validate.notEmpty(strChompBalanced, ":has(selector) sub-select must not be empty");
        this.evals.add(new StructuralEvaluator.Has(parse(strChompBalanced)));
    }

    private void contains(boolean z) {
        Evaluator containsText;
        String str = z ? ":containsOwn" : ":contains";
        this.tq.consume(str);
        String strUnescape = TokenQueue.unescape(this.tq.chompBalanced('(', ')'));
        Validate.notEmpty(strUnescape, str.concat("(text) query must not be empty"));
        List<Evaluator> list = this.evals;
        if (z) {
            containsText = new Evaluator.ContainsOwnText(strUnescape);
        } else {
            containsText = new Evaluator.ContainsText(strUnescape);
        }
        list.add(containsText);
    }

    private void containsWholeText(boolean z) {
        Evaluator containsWholeText;
        String str = z ? ":containsWholeOwnText" : ":containsWholeText";
        this.tq.consume(str);
        String strUnescape = TokenQueue.unescape(this.tq.chompBalanced('(', ')'));
        Validate.notEmpty(strUnescape, str.concat("(text) query must not be empty"));
        List<Evaluator> list = this.evals;
        if (z) {
            containsWholeText = new Evaluator.ContainsWholeOwnText(strUnescape);
        } else {
            containsWholeText = new Evaluator.ContainsWholeText(strUnescape);
        }
        list.add(containsWholeText);
    }

    private void containsData() {
        this.tq.consume(":containsData");
        String strUnescape = TokenQueue.unescape(this.tq.chompBalanced('(', ')'));
        Validate.notEmpty(strUnescape, ":containsData(text) query must not be empty");
        this.evals.add(new Evaluator.ContainsData(strUnescape));
    }

    private void matches(boolean z) {
        Evaluator matches;
        String str = z ? ":matchesOwn" : ":matches";
        this.tq.consume(str);
        String strChompBalanced = this.tq.chompBalanced('(', ')');
        Validate.notEmpty(strChompBalanced, str.concat("(regex) query must not be empty"));
        List<Evaluator> list = this.evals;
        if (z) {
            matches = new Evaluator.MatchesOwn(Pattern.compile(strChompBalanced));
        } else {
            matches = new Evaluator.Matches(Pattern.compile(strChompBalanced));
        }
        list.add(matches);
    }

    private void matchesWholeText(boolean z) {
        Evaluator matchesWholeText;
        String str = z ? ":matchesWholeOwnText" : ":matchesWholeText";
        this.tq.consume(str);
        String strChompBalanced = this.tq.chompBalanced('(', ')');
        Validate.notEmpty(strChompBalanced, str.concat("(regex) query must not be empty"));
        List<Evaluator> list = this.evals;
        if (z) {
            matchesWholeText = new Evaluator.MatchesWholeOwnText(Pattern.compile(strChompBalanced));
        } else {
            matchesWholeText = new Evaluator.MatchesWholeText(Pattern.compile(strChompBalanced));
        }
        list.add(matchesWholeText);
    }

    private void not() {
        this.tq.consume(":not");
        String strChompBalanced = this.tq.chompBalanced('(', ')');
        Validate.notEmpty(strChompBalanced, ":not(selector) subselect must not be empty");
        this.evals.add(new StructuralEvaluator.Not(parse(strChompBalanced)));
    }

    public String toString() {
        return this.query;
    }
}
