/*
 * Copyright (c) Meta Platforms, Inc. and affiliates.
 *
 * This source code is licensed under the MIT license found in the
 * LICENSE file in the root directory of this source tree.
 */

#import "RCTBackedTextInputViewLineHeightUtils.h"

static NSParagraphStyle *RCTParagraphStyleWithLineHeight(NSParagraphStyle *paragraphStyle, CGFloat lineHeight)
{
  NSMutableParagraphStyle *style = [paragraphStyle mutableCopy];
  style.minimumLineHeight = lineHeight;
  style.maximumLineHeight = lineHeight;
  return style;
}

BOOL RCTLineHeightExceedsFont(NSDictionary<NSAttributedStringKey, id> *attributes)
{
  UIFont *font = attributes[NSFontAttributeName];
  NSParagraphStyle *paragraphStyle = attributes[NSParagraphStyleAttributeName];
  return font && paragraphStyle && paragraphStyle.maximumLineHeight > font.lineHeight;
}

void RCTSetAttributedStringLineHeight(
    NSMutableAttributedString *attributedString,
    NSParagraphStyle *defaultParagraphStyle,
    CGFloat lineHeight)
{
  [attributedString enumerateAttribute:NSParagraphStyleAttributeName
                               inRange:NSMakeRange(0, attributedString.length)
                               options:0
                            usingBlock:^(NSParagraphStyle *paragraphStyle, NSRange range, __unused BOOL *stop) {
                              [attributedString addAttribute:NSParagraphStyleAttributeName
                                                       value:RCTParagraphStyleWithLineHeight(
                                                                 paragraphStyle ?: defaultParagraphStyle, lineHeight)
                                                       range:range];
                            }];
}

NSDictionary<NSAttributedStringKey, id> *RCTTextAttributesWithoutExcessLineHeight(
    NSDictionary<NSAttributedStringKey, id> *attributes)
{
  if (!RCTLineHeightExceedsFont(attributes)) {
    return attributes;
  }
  NSMutableDictionary<NSAttributedStringKey, id> *stripped = [attributes mutableCopy];
  stripped[NSParagraphStyleAttributeName] =
      RCTParagraphStyleWithLineHeight(attributes[NSParagraphStyleAttributeName], 0);
  return stripped;
}

void RCTApplyBaselineOffsetToAttributes(NSMutableDictionary<NSAttributedStringKey, id> *attributes)
{
  if (!RCTLineHeightExceedsFont(attributes)) {
    return;
  }
  NSParagraphStyle *paragraphStyle = attributes[NSParagraphStyleAttributeName];
  UIFont *font = attributes[NSFontAttributeName];
  attributes[NSBaselineOffsetAttributeName] = @((paragraphStyle.maximumLineHeight - font.lineHeight) / 2.0);
}
