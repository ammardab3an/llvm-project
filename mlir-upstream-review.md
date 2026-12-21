# Fork PRs to review (upstream order)

**21 December 2026 · 17 changes to review across 19 open drafts**

- Review #20 for both sibling fusion cases and #39 for both partial conversion cases. #49 and #40 are superseded.
- #1 and #15 add regression coverage only. The original failures no longer reproduce.
- #48 now passes the changed-line formatting check.
- Six drafts closed after upstream fixes. The separate excess-factor case from #38 still needs follow-up.

**Do not merge this PR.** It is only a checklist so review can happen
on GitHub. Skip checked entries. Tick a box and comment on the line (or on this PR) with
`submit` / `hold` / `close-on-fork`.

Re-check competition before opening an upstream PR:

```bash
gh pr list -R llvm/llvm-project --state all --search NNN
```

#27 and #31 both change `SuperVectorize.cpp`. Recheck the second patch after the first lands.

---

## A — review first

- [ ] 1. [ammardab3an#42](https://github.com/ammardab3an/llvm-project/pull/42) — [issue 222879](https://github.com/llvm/llvm-project/issues/222879) — LLVM ptr AS0 default layout
- [ ] 2. [ammardab3an#2](https://github.com/ammardab3an/llvm-project/pull/2) — [issue 197960](https://github.com/llvm/llvm-project/issues/197960) — Inliner unanalyzable symbol uses
- [x] 3. [ammardab3an#6](https://github.com/ammardab3an/llvm-project/pull/6) — [issue 205284](https://github.com/llvm/llvm-project/issues/205284) — ACCImplicitData null clause — Closed after [LLVM #250303](https://github.com/llvm/llvm-project/pull/250303)
- [ ] 4. [ammardab3an#13](https://github.com/ammardab3an/llvm-project/pull/13) — [issue 211187](https://github.com/llvm/llvm-project/issues/211187) — Sparse helpers under `llvm.func`
- [ ] 5. [ammardab3an#1](https://github.com/ammardab3an/llvm-project/pull/1) — [issue 189313](https://github.com/llvm/llvm-project/issues/189313) — Test pack destination cast folding with a dynamic tile argument
- [x] 6. [ammardab3an#45](https://github.com/ammardab3an/llvm-project/pull/45) — [issue 223332](https://github.com/llvm/llvm-project/issues/223332) — Shard duplicate fold — Closed after [LLVM #232953](https://github.com/llvm/llvm-project/pull/232953)
- [ ] 7. [ammardab3an#21](https://github.com/ammardab3an/llvm-project/pull/21) — [issue 216630](https://github.com/llvm/llvm-project/issues/216630) — affine-data-copy dominance
- [x] 8. [ammardab3an#28](https://github.com/ammardab3an/llvm-project/pull/28) — [issue 218853](https://github.com/llvm/llvm-project/issues/218853) — SPIR-V loop-control operands — Closed after [LLVM #225920](https://github.com/llvm/llvm-project/pull/225920)
- [ ] 9. [ammardab3an#27](https://github.com/ammardab3an/llvm-project/pull/27) — [issue 218120](https://github.com/llvm/llvm-project/issues/218120) — Mask one-dimensional stores at the loop bound · [LLVM #247261](https://github.com/llvm/llvm-project/pull/247261)
- [ ] 10. [ammardab3an#26](https://github.com/ammardab3an/llvm-project/pull/26) — [issue 218097](https://github.com/llvm/llvm-project/issues/218097) — Sparsifier `arith.minsi`
- [x] 11. [ammardab3an#44](https://github.com/ammardab3an/llvm-project/pull/44) — [issue 223258](https://github.com/llvm/llvm-project/issues/223258) — Negative indices OOB — Closed after [LLVM #219681](https://github.com/llvm/llvm-project/pull/219681) and [LLVM #224843](https://github.com/llvm/llvm-project/pull/224843)
- [x] 12. [ammardab3an#40](https://github.com/ammardab3an/llvm-project/pull/40) — [issue 222543](https://github.com/llvm/llvm-project/issues/222543) — Superseded by #39
- [ ] 13. [ammardab3an#39](https://github.com/ammardab3an/llvm-project/pull/39) — [issue 222539](https://github.com/llvm/llvm-project/issues/222539) — Partial conversion without rollback, including the TOSA fold from #40
- [ ] 14. [ammardab3an#14](https://github.com/ammardab3an/llvm-project/pull/14) — [issue 211591](https://github.com/llvm/llvm-project/issues/211591) — Keep unmodeled memory effects from changing fusion results · [LLVM #225250](https://github.com/llvm/llvm-project/pull/225250)

## B — later (weaker scope or bail-out risk)

- [ ] 15. [ammardab3an#31](https://github.com/ammardab3an/llvm-project/pull/31) — [issue 220566](https://github.com/llvm/llvm-project/issues/220566) — Reject incomplete transfer maps while preserving broadcasts · [LLVM #224850](https://github.com/llvm/llvm-project/pull/224850)
- [ ] 16. [ammardab3an#32](https://github.com/ammardab3an/llvm-project/pull/32) — [issue 220570](https://github.com/llvm/llvm-project/issues/220570) — test-ir-visitors cross-block uses
- [ ] 17. [ammardab3an#35](https://github.com/ammardab3an/llvm-project/pull/35) — [issue 221638](https://github.com/llvm/llvm-project/issues/221638) — Verify implicit yields without a null operand · [LLVM #222633](https://github.com/llvm/llvm-project/pull/222633)

## C — submit only if you can defend the delta

- [x] 18. [ammardab3an#38](https://github.com/ammardab3an/llvm-project/pull/38) — [issue 222535](https://github.com/llvm/llvm-project/issues/222535) — Missing unroll factors — Closed after [LLVM #222644](https://github.com/llvm/llvm-project/pull/222644)
- [x] 19. [ammardab3an#5](https://github.com/ammardab3an/llvm-project/pull/5) — [issue 205231](https://github.com/llvm/llvm-project/issues/205231) — SCF loop results — Closed after [LLVM #212409](https://github.com/llvm/llvm-project/pull/212409) and [LLVM #236046](https://github.com/llvm/llvm-project/pull/236046)
- [ ] 20. [ammardab3an#11](https://github.com/ammardab3an/llvm-project/pull/11) — [issue 206625](https://github.com/llvm/llvm-project/issues/206625) — Diagnose unsupported vector elements on loads and stores · [LLVM #206692](https://github.com/llvm/llvm-project/pull/206692)
- [ ] 21. [ammardab3an#20](https://github.com/ammardab3an/llvm-project/pull/20) — [issue 216464](https://github.com/llvm/llvm-project/issues/216464) — Keep sibling loop results, including tiled reductions from #49 · [LLVM #216564](https://github.com/llvm/llvm-project/pull/216564), [LLVM #212936](https://github.com/llvm/llvm-project/pull/212936), [LLVM #232841](https://github.com/llvm/llvm-project/pull/232841)
- [ ] 22. [ammardab3an#15](https://github.com/ammardab3an/llvm-project/pull/15) — [issue 213905](https://github.com/llvm/llvm-project/issues/213905) — Test linear copy-back in target loop translation · [LLVM #224040](https://github.com/llvm/llvm-project/pull/224040)
- [x] 23. [ammardab3an#49](https://github.com/ammardab3an/llvm-project/pull/49) — [issue 212046](https://github.com/llvm/llvm-project/issues/212046) — Superseded by #20

## D — hold while the other PR is alive

- [ ] [ammardab3an#48](https://github.com/ammardab3an/llvm-project/pull/48) — [issue 208198](https://github.com/llvm/llvm-project/issues/208198) — Preserve packed read offsets and padding · [LLVM #208873](https://github.com/llvm/llvm-project/pull/208873)
- [ ] [ammardab3an#50](https://github.com/ammardab3an/llvm-project/pull/50) — [issue 206919](https://github.com/llvm/llvm-project/issues/206919) — Check memref element types at function boundaries · [LLVM #208787](https://github.com/llvm/llvm-project/pull/208787)

---

> This list was generated by an AI agent. It is not an LLVM patch.
