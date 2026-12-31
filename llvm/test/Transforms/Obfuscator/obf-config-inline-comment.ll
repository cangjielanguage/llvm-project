; RUN: split-file %s %t
; RUN: opt -passes=obf-data -obf-string -obf-config-file=%t/obf.cfg -disable-output < %t/input.ll
;
; Inline comments in an obfuscator config file must be stripped before the
; rule is parsed.

;--- obf.cfg
# full-line comment
   # indented full-line comment

obf-layout default.secret(Int64) # inline comment

;--- input.ll
%strbuf = type { i8*, i64, [4 x i8] }
@const_cjstring_data.x = internal constant %strbuf { i8* null, i64 4, [4 x i8] c"ABCD" }
