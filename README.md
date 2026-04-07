# pre-trade-gate

9-check AI trading risk gate. Catches revenge trades, FOMO, over-leverage, and missing stop-losses before you click buy.

Ghost warnings from history's greatest blowups: SBF, Do Kwon, 3AC, LTCM, Lehman Brothers, Enron, SVB, BitMEX, Archegos.

Works as a [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skill. Say "run the pre-trade gate" before any trade and Claude walks through all 9 checks against your live positions.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/VictorVVedtion/pre-trade-gate/main/install.sh | bash
```

Or manually:

```bash
mkdir -p ~/.claude/skills/pre-trade-gate
curl -fsSL https://raw.githubusercontent.com/VictorVVedtion/pre-trade-gate/main/skills/pre-trade-gate/SKILL.md \
  > ~/.claude/skills/pre-trade-gate/SKILL.md
```

## The 9 Checks

| # | Check | PASS | FAIL |
|---|-------|------|------|
| 1 | **Portfolio Heat** | < 60% allocated | > 80% allocated |
| 2 | **Position Size** | < 10% of equity | > 25% of equity |
| 3 | **Concentration** | No asset > 35% | One asset > 60% |
| 4 | **Regime Alignment** | Trade matches trend | Counter-trend, no thesis |
| 5 | **Volume Confirmation** | Volume confirms move | Price on declining volume |
| 6 | **Stop-Loss Defined** | Stop set, loss < 2% | No stop-loss defined |
| 7 | **Risk:Reward** | Better than 2:1 | Worse than 1.5:1 |
| 8 | **Revenge Trade** | No recent losses | Trading within 5min of loss |
| 9 | **Daily Loss Limit** | Daily loss < 3% | Daily loss > 5% |

Any single FAIL = **DO NOT PROCEED**. Fix the issue before trading.

## Ghost Warnings

When the gate detects dangerous patterns, ghosts from history's greatest blowups appear:

| Pattern | Ghost | They said... |
|---------|-------|-------------|
| No stop-loss | **SBF** | "I used to think risk management was optional too." |
| Warnings ignored | **Do Kwon** | "I don't debate the poor." |
| Leverage > 3x | **Su Zhu (3AC)** | "The supercycle never ends." |
| Buying a 20%+ pump | **Isaac Newton** | "I can calculate the motion of heavenly bodies, but not the madness of people." |
| Correlated + margin | **LTCM** | "We thought diversification would save us. It didn't." |
| Leverage + falling market | **Lehman Brothers** | "The music stopped. We were still dancing." |
| 50%+ position, 30%+ loss | **Enron** | "We believed our own story too deeply." |
| Holding underwater | **SVB** | "We held too long, hoping rates would turn." |
| Margin ratio > 95% | **BitMEX Rekt** | "REKT. 100x felt invincible until the wick." |
| Concentrated leverage | **Bill Hwang** | "Total return swaps hide nothing from the liquidation engine." |

## Example Output

```
PRE-TRADE GATE: BTC/USDT LONG 15000 USDT
═══════════════════════════════════════
[1] Portfolio Heat      PASS   42% allocated
[2] Position Size       WARN   15% of equity — concentrated bet
[3] Concentration       WARN   BTC would be 48% of portfolio
[4] Regime Alignment    PASS   Uptrend confirmed on daily
[5] Volume Confirm      PASS   Volume rising on breakout
[6] Stop-Loss           PASS   Stop at 62,400 — 1.8% equity risk
[7] Risk:Reward         PASS   Target 71,200 — R:R 2.4:1
[8] Revenge Trade       PASS   No recent losses
[9] Daily Loss Limit    PASS   Daily PnL +1.2%
───────────────────────────────────────
Result: 7/9 PASS | 2 WARN | 0 FAIL

Recommendation: PROCEED WITH CAUTION
Two concentration warnings — consider reducing size to 10,000 USDT
to keep BTC below 40% of portfolio.
```

## How It Works

This is a Claude Code skill — a markdown file that teaches Claude structured reasoning. When you say "run the pre-trade gate" before a trade, Claude:

1. Pulls your current positions and balance
2. Walks through all 9 checks with specific thresholds
3. Scans for ghost warning patterns
4. Gives a PROCEED / CAUTION / DO NOT PROCEED verdict

No API keys needed. No external dependencies. Just a skill file that makes Claude a better trading copilot.

## Full Experience

This is the standalone risk gate extracted from **[Vibe Sensei](https://github.com/VictorVVedtion/vibe-sensei)** — an AI trading terminal with 68 master guardians, paper trading sandbox, and TradingView charts.

For more trading skills (position sizer, ATR stop advisor, circuit breakers, master consultations), see **[trading-skills](https://github.com/VictorVVedtion/trading-skills)**.

## License

MIT
