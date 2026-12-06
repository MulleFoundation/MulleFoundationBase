//
//  MulleObjCTokenizer.h
//  MulleObjCRegexFoundation
//
//  Copyright (c) 2026 Nat! - Mulle kybernetiK. All rights reserved.
//
//  Redistribution and use in source and binary forms, with or without
//  modification, are permitted provided that the following conditions are met:
//
//  Redistributions of source code must retain the above copyright notice, this
//  list of conditions and the following disclaimer.
//
//  Redistributions in binary form must reproduce the above copyright notice,
//  this list of conditions and the following disclaimer in the documentation
//  and/or other materials provided with the distribution.
//
//  Neither the name of Mulle kybernetiK nor the names of its contributors
//  may be used to endorse or promote products derived from this software
//  without specific prior written permission.
//
//  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
//  AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
//  IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
//  ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
//  LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
//  CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
//  SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
//  INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
//  CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
//  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
//  POSSIBILITY OF SUCH DAMAGE.
//
//  The cursor. One text, one table, one position. See MulleObjCToken.h for the
//  reasoning.
//
#ifdef __has_include
# if __has_include( "NSObject.h")
#  import "NSObject.h"
# endif
#endif

#import "import.h"

#import "MulleObjCToken.h"
#import "MulleObjCTokenSet.h"


@interface MulleObjCTokenizer : NSObject

- (instancetype) initWithText:(NSString *) text
                     tokenSet:(MulleObjCTokenSet *) tokenSet;

@property( readonly) NSString                *text;
@property( readonly, retain) MulleObjCTokenSet *tokenSet;
@property( readonly) NSUInteger              location;

//
// The counters of what no rule claimed are on *the set*, not here, and that is
// deliberate: a cursor is created per call and thrown away, so a count kept on
// one can never be read by anybody. See MulleObjCTokenSet.h.
//

// the table this tokenizer class speaks. Subclasses return their own set, which
// is what lets a caller say [CMakeTokenizer tokenizerWithText:] and not have to
// pass one. The default is an empty set.
+ (MulleObjCTokenSet *) defaultTokenSet;

+ (instancetype) tokenizerWithText:(NSString *) text;

//
// The same, with the table passed in. This is the one to use when you already
// hold a set: a set compiles each of its patterns once and then reuses them, so
// handing in the one the owner already has is what keeps a scan from compiling
// the table again per call. +tokenizerWithText: makes a fresh set every time,
// which is only right for a one-off scan.
//
+ (instancetype) tokenizerWithText:(NSString *) text
                         tokenSet:(MulleObjCTokenSet *) tokenSet;

- (void) setLocation:(NSUInteger) location;

// every token, including the skip rules. nil at the end of the text
- (MulleObjCToken *) nextToken;

// the next token that is not a skip rule, or nil
- (MulleObjCToken *) nextSignificantToken;

@end
