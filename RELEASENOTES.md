## 0.31.0







* Creating a string from a buffer that reduces to nothing after a BOM or leading zero (via `stringWithUTF8String:`, `initWithData:encoding:`, ...) yields the empty string `@""`, not an error.




* Return an empty string when a BOM or leading zero leaves no characters, instead of producing an invalid string
* Guard Char5 tagged pointer creation with the Char5 TPS index (previously checked the Char7 index) and gate both Char5/Char7 paths on the tagged pointer mask
* Build ASCII strings from UTF16 input using the correct start pointer and utf16 length, and use utf16 length for the tagged pointer length checks in `NSString+NSData`




* MulleObjCRegexFoundation no longer depends on MulleObjCContainerFoundation
  and MulleObjCValueFoundation
* the tokenizer and token sources now carry the standard BSD license header


feature: add missing NSDate, NSData and NSMutableString APIs

* NSDate gains +dateWithTimeIntervalSinceNow: and a public -isEqualToDate: declaration
* NSData now implements -initWithCoder: and can share the coder's backing bytes instead of copying, via the new MulleObjCSharingDecoder protocol
* NSMutableString now skips zero-length strings when composing from parts, fixing bogus storage slots and incorrect -count/-length


## 0.30.0







* document the renamed/expanded constituent set (regex patterns, ordered sets, scanners, formatters, undo manager)
* correct API signatures to match headers verbatim, including class clusters and `SubclassesFuture` primitives
* note platform-independent scope, 2001 date epoch, 32-bit `unichar`, and strict UUID v4/variant 2
* expand regex docs with `MulleObjCPattern` all-match APIs, `NSScanner(Regex)` and the pattern-driven tokenizer
* add KVC container mapping and collection-operator coverage, plus updated performance and pitfall guidance



* document the renamed/expanded constituent set (regex patterns, ordered sets, scanners, formatters, undo manager)
* correct API signatures to match headers verbatim, including class clusters and `SubclassesFuture` primitives
* note platform-independent scope, 2001 date epoch, 32-bit `unichar`, and strict UUID v4/variant 2
* expand regex docs with `MulleObjCPattern` all-match APIs, `NSScanner(Regex)` and the pattern-driven tokenizer
* add KVC container mapping and collection-operator coverage, plus updated performance and pitfall guidance



feature: add ordered set, regex/tokenizer and locale support

* new NSOrderedSet and NSMutableOrderedSet classes, plus their concrete and placeholder implementations
* new regex and tokenizer classes in MulleObjCRegexFoundation: MulleObjCPattern, MulleObjCToken, MulleObjCTokenSet, MulleObjCTokenRule, MulleObjCTokenizer and NSScanner+Regex
* **BREAKING** remove MulleObjCArchiverFoundation, dropping NSArchiver/NSUnarchiver, NSCoder and NSKeyedArchiver/NSKeyedUnarchiver
* NSLocale greatly expanded with locale data, formatting and lookup behaviour
* rename the mulle-objc-list dependency to mulle-objc-tools


### 0.29.1




* container key/value callbacks now use const-qualified signatures matching the new mulle-container API (designated `describe`/`release`/`hash` casts)
* fix `removeObjectsInRange:` autoreleasing stale elements past the removed range
* `-UTF8String` for UTF-32 strings now autoreleases its backing allocation
* CMake OBJECT libraries inherit dependency usage requirements and propagate INTERFACE links, including whole-archive semantics for `add_subdirectory` consumers
* API docs renamed from `TOC.md` to per-constituent `index.md` and installed to `share/`<lib>`/dox/api/toc`
