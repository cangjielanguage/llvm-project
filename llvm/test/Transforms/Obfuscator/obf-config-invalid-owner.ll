; RUN: split-file %s %t
; RUN: not --crash opt -passes=obf-data -obf-string -obf-config-file=%t/legacy.cfg -disable-output < %t/input.ll 2>&1 | FileCheck %s --check-prefix=LEGACY
; RUN: opt -passes=obf-data -obf-string -obf-config-file=%t/string.cfg -disable-output < %t/input.ll
; RUN: opt -passes=obf-data -obf-string -obf-config-file=%t/wildcard.cfg -disable-output < %t/input.ll
; RUN: opt -passes=obf-data -obf-string -obf-config-file=%t/nonmatching.cfg -disable-output < %t/input.ll
; RUN: opt -passes=obf-data -obf-string -obf-config-file=%t/whitespace.cfg -disable-output < %t/input.ll
; RUN: not --crash opt -passes=obf-data -obf-string -obf-config-file=%t/indented.cfg -disable-output < %t/input.ll 2>&1 | FileCheck %s --check-prefix=EMPTY
; RUN: not --crash opt -passes=obf-data -obf-string -obf-config-file=%t/zero-match-wildcard.cfg -disable-output < %t/input.ll 2>&1 | FileCheck %s --check-prefix=ZERO
; RUN: not --crash opt -passes=obf-data -obf-string -obf-config-file=%t/bad.cfg -disable-output < %t/input.ll 2>&1 | FileCheck %s --check-prefix=BAD
;
; Wildcard patterns that match a known owner are accepted; unknown literal
; owner names, including the legacy -obf spelling, are rejected.
;
; EMPTY: Invalid obfuscator in config file:
; LEGACY: Invalid obfuscator in config file: -obf
; ZERO: Invalid obfuscator in config file: obf-layout?
; BAD: Invalid obfuscator in config file: bad

;--- legacy.cfg
-obf default.secret(Int64)

;--- string.cfg
obf-string default.secret(Int64)

;--- wildcard.cfg
obf-* default.helper(Int64)

;--- nonmatching.cfg
obf-cf-* default.secret(Int64)

;--- whitespace.cfg
   # indented comment

;--- indented.cfg
  obf-const default.helper(Int64)

;--- zero-match-wildcard.cfg
obf-layout? default.secret(Int64)

;--- bad.cfg
bad line here

;--- input.ll
%strbuf = type { i8*, i64, [4 x i8] }
@const_cjstring_data.x = internal constant %strbuf { i8* null, i64 4, [4 x i8] c"ABCD" }
