; RUN: split-file %s %t
; RUN: opt -passes=obf-data -obf-string -obf-config-file=%t/alias.cfg -disable-output < %t/input.ll
; RUN: opt -passes=obf-data -obf-string -obf-config-file=%t/string.cfg -disable-output < %t/input.ll
; RUN: opt -passes=obf-data -obf-string -obf-config-file=%t/wildcard.cfg -disable-output < %t/input.ll
; RUN: not --crash opt -passes=obf-data -obf-string -obf-config-file=%t/bad.cfg -disable-output < %t/input.ll 2>&1 | FileCheck %s --check-prefix=BAD
;
; The -obf shorthand is accepted and unknown owner names are rejected.
;
; BAD: Invalid obfuscator in config file: bad

;--- alias.cfg
-obf default.secret(Int64)

;--- string.cfg
obf-string default.secret(Int64)

;--- wildcard.cfg
obf-* default.helper(Int64)

;--- bad.cfg
bad line here

;--- input.ll
%strbuf = type { i8*, i64, [4 x i8] }
@const_cjstring_data.x = internal constant %strbuf { i8* null, i64 4, [4 x i8] c"ABCD" }
