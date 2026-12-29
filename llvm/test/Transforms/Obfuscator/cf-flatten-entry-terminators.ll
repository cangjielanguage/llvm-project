; RUN: opt -passes=obf-controlflow -control-flow-flatten=true -obf-level=9 -S < %s > %t
; RUN: opt -passes=verify -disable-output < %t
; RUN: FileCheck %s --check-prefix=SW < %t
; RUN: FileCheck %s --check-prefix=BR < %t
;
; The entry block may terminate in a switch or in a branch that is the only
; instruction of the block. Flattening must preserve the original control flow.

; SW: switch i64 %x, label %default [
; BR: zext i1 %cond to i32

define i64 @sw(i64 %x) {
entry:
  switch i64 %x, label %default [
    i64 1, label %bb1
    i64 7, label %bb2
    i64 19, label %bb3
    i64 42, label %bb4
  ]
default:
  %d = add i64 %x, 1
  ret i64 %d
bb1:
  %a = add i64 %x, 2
  ret i64 %a
bb2:
  %b = add i64 %x, 3
  ret i64 %b
bb3:
  %c = add i64 %x, 4
  ret i64 %c
bb4:
  %e = add i64 %x, 5
  ret i64 %e
}

define i64 @br(i1 %cond, i64 %x) {
entry:
  br i1 %cond, label %t, label %f
t:
  %a = add i64 %x, 1
  br label %t2
t2:
  %a2 = add i64 %a, 1
  ret i64 %a2
f:
  %b = add i64 %x, 2
  br label %f2
f2:
  %b2 = add i64 %b, 2
  ret i64 %b2
}
