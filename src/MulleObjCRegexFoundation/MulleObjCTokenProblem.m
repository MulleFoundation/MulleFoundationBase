//
//  MulleObjCTokenProblem.m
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
//  See MulleObjCTokenProblem.h for what a problem is and why it is a value.
//
#import "MulleObjCTokenProblem.h"

#import "import-private.h"


@implementation MulleObjCTokenProblem

- (instancetype) initWithKind:(MulleObjCTokenProblemKind) kind
                        count:(NSUInteger) count
{
   self = [super init];
   if( self)
   {
      _kind  = kind;
      _count = count;

      //
      // Derived and not passed in, so that the text and the number it mentions
      // cannot drift apart - a description that disagrees with its own count is
      // worse than no description.
      //
      switch( kind)
      {
      case MulleObjCTokenProblemUnrecognizedCharacter :
         _text = [[NSString stringWithFormat:@"%lu character(s) no rule could lex",
                                                      (unsigned long) count] copy];
         break;

      case MulleObjCTokenProblemUndeclaredStart :
         _text = [[NSString stringWithFormat:@"%lu token(s) starting on a character no rule declared",
                                                      (unsigned long) count] copy];
         break;

      //
      // Not reachable from the engine, which only makes the two kinds above. A
      // kind it does not know must still say something: a caller collecting
      // problems must not get an object whose -text is nil.
      //
      default :
         _text = [[NSString stringWithFormat:@"%lu problem(s) of unknown kind %ld",
                                                      (unsigned long) count,
                                                      (long) kind] copy];
         break;
      }
   }
   return( self);
}


+ (instancetype) problemWithKind:(MulleObjCTokenProblemKind) kind
                           count:(NSUInteger) count
{
   MulleObjCTokenProblem   *problem;

   problem = [self alloc];
   problem = [problem initWithKind:kind
                             count:count];
   problem = [problem autorelease];
   return( problem);
}


- (void) finalize
{
   [_text autorelease];
   _text = nil;

   [super finalize];
}

@end
