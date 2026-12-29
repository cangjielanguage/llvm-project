; RUN: opt -passes=obf-controlflow -control-flow-bogus=true -obf-seed=0 -S < %s > %t.0
; RUN: opt -passes=obf-controlflow -control-flow-bogus=true -obf-seed=1 -S < %s > %t.1
; RUN: opt -passes=obf-controlflow -control-flow-bogus=true -obf-seed=2 -S < %s > %t.2
; RUN: opt -passes=obf-controlflow -control-flow-bogus=true -obf-seed=3 -S < %s > %t.3
; RUN: opt -passes=obf-controlflow -control-flow-bogus=true -obf-seed=4 -S < %s > %t.4
; RUN: opt -passes=obf-controlflow -control-flow-bogus=true -obf-seed=5 -S < %s > %t.5
; RUN: opt -passes=obf-controlflow -control-flow-bogus=true -obf-seed=6 -S < %s > %t.6
; RUN: opt -passes=obf-controlflow -control-flow-bogus=true -obf-seed=7 -S < %s > %t.7
; RUN: %python -c "import re,sys; lab=lambda p: re.findall(r'^([A-Za-z0-9_]+):', open(p).read(), re.M); src=lab(sys.argv[1]); outs=[lab(p) for p in sys.argv[2:]]; sys.exit(0 if all(sorted(o)==sorted(src) for o in outs) and any(o!=src for o in outs) else 1)" %s %t.0 %t.1 %t.2 %t.3 %t.4 %t.5 %t.6 %t.7
;
; --fobf-cf-bogus must shuffle the existing basic blocks instead of stopping
; after the first block. The divides keep insertBranches from adding blocks, so
; any order change comes from sortBasicBlock.

define i64 @f(i64 %x) {
entry:
  %a = sdiv i64 %x, 7
  br label %bb1
bb1:
  %b = sdiv i64 %a, 7
  br label %bb2
bb2:
  %c = sdiv i64 %b, 7
  br label %bb3
bb3:
  %d = sdiv i64 %c, 7
  br label %bb4
bb4:
  %e = sdiv i64 %d, 7
  br label %bb5
bb5:
  %f = sdiv i64 %e, 7
  ret i64 %f
}
