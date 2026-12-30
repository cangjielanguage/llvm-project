; RUN: split-file %s %t
; RUN: opt -passes=obf-data -obf-const=true -S < %t/input.ll | FileCheck %s --check-prefix=NO-CFG
; RUN: opt -passes=obf-data -obf-const=true -obf-config-file=%t/owner.cfg -S < %t/input.ll | FileCheck %s --check-prefix=RULE
; RUN: opt -passes=obf-data -obf-const=true -obf-config-file=%t/wildcard.cfg -S < %t/input.ll | FileCheck %s --check-prefix=RULE
; RUN: opt -passes=obf-data -obf-const=true -obf-config-file=%t/nonmatching.cfg -S < %t/input.ll | FileCheck %s --check-prefix=NO-CFG
;
; Matching owner rules must actually suppress constant obfuscation; a
; non-matching wildcard rule must be accepted but must not suppress it.
;
; NO-CFG: @ConstZero
; NO-CFG-NOT: ret i64 123456789
; RULE: define i64 @_CN7default6nestedHv()
; RULE-NEXT: entry:
; RULE-NEXT: ret i64 123456789

;--- input.ll
define i64 @_CN7default6nestedHv() {
entry:
  ret i64 123456789
}

;--- owner.cfg
obf-const default.nested()

;--- wildcard.cfg
obf-* default.nested()

;--- nonmatching.cfg
obf-layout? default.nested()
