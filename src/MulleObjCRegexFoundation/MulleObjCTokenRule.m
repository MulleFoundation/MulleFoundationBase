//
//  MulleObjCTokenRule.m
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
//  The rule declared in MulleObjCTokenRule.h.
//
#import "MulleObjCTokenRule.h"

#import "import-private.h"


@implementation MulleObjCTokenRule

+ (instancetype) ruleWithName:(NSString *) name
                      pattern:(NSString *) pattern
{
   return( [self ruleWithName:name
                      pattern:pattern
              firstCharacters:nil
                        flags:MulleObjCTokenRuleDefault]);
}


+ (instancetype) ruleWithName:(NSString *) name
                      pattern:(NSString *) pattern
              firstCharacters:(NSString *) firstCharacters
{
   return( [self ruleWithName:name
                      pattern:pattern
              firstCharacters:firstCharacters
                        flags:MulleObjCTokenRuleDefault]);
}


+ (instancetype) ruleWithName:(NSString *) name
                      pattern:(NSString *) pattern
              firstCharacters:(NSString *) firstCharacters
                        flags:(MulleObjCTokenRuleFlags) flags
{
   MulleObjCTokenRule   *rule;

   rule = [[self alloc] init];
   rule->_name            = [name copy];
   rule->_pattern         = [pattern copy];
   rule->_firstCharacters = [firstCharacters copy];
   rule->_flags           = flags;
   return( [rule autorelease]);
}


+ (instancetype) ruleWithName:(NSString *) name
                      pattern:(NSString *) pattern
           firstCharacterSet:(NSCharacterSet *) firstCharacterSet
                        flags:(MulleObjCTokenRuleFlags) flags
{
   MulleObjCTokenRule   *rule;

   rule = [[self alloc] init];
   rule->_name              = [name copy];
   rule->_pattern           = [pattern copy];
   rule->_firstCharacterSet = [firstCharacterSet retain];
   rule->_flags             = flags;
   return( [rule autorelease]);
}


- (void) finalize
{
   [_name autorelease];
   _name = nil;
   [_pattern autorelease];
   _pattern = nil;
   [_firstCharacters autorelease];
   _firstCharacters = nil;
   [_firstCharacterSet autorelease];
   _firstCharacterSet = nil;

   [super finalize];
}


- (BOOL) declaresFirstCharacters
{
   return( _firstCharacters || _firstCharacterSet);
}


- (BOOL) canStartWithCharacter:(unichar) c
{
   NSUInteger   i, n;

   //
   // the set first, because it is the general one: a rule that declares a set
   // and a literal means the union, and both orders answer the same
   //
   if( _firstCharacterSet)
      if( [_firstCharacterSet longCharacterIsMember:c])
         return( YES);

   if( ! _firstCharacters)
      return( NO);

   n = [_firstCharacters length];
   for( i = 0; i < n; i++)
      if( [_firstCharacters characterAtIndex:i] == c)
         return( YES);
   return( NO);
}


- (NSString *) description
{
   return( [NSString stringWithFormat:@"<%@ %@>", _name, _pattern]);
}

@end
