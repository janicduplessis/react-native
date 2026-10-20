/*
 * Copyright (c) Meta Platforms, Inc. and affiliates.
 *
 * This source code is licensed under the MIT license found in the
 * LICENSE file in the root directory of this source tree.
 */

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/*
 * Whether the paragraph style line height in `attributes` is larger than the font's natural line height.
 * UIKit then draws the glyphs at the bottom of the line box instead of centering them.
 */
BOOL RCTLineHeightExceedsFont(NSDictionary<NSAttributedStringKey, id> *attributes);

/*
 * Sets `lineHeight` as the minimum and maximum line height of every paragraph style in `attributedString`.
 * Ranges without a paragraph style get one derived from `defaultParagraphStyle`.
 */
void RCTSetAttributedStringLineHeight(
    NSMutableAttributedString *attributedString,
    NSParagraphStyle *defaultParagraphStyle,
    CGFloat lineHeight);

/*
 * Returns `attributes` with the paragraph style line height zeroed when it exceeds the font's natural line height.
 * UITextField ignores NSBaselineOffsetAttributeName, so it is handed attributes without the line height and centers
 * the text itself, which also sizes the caret to the font.
 */
NSDictionary<NSAttributedStringKey, id> *RCTTextAttributesWithoutExcessLineHeight(
    NSDictionary<NSAttributedStringKey, id> *attributes);

/*
 * Adds the NSBaselineOffsetAttributeName that centers the glyphs in a line box taller than the font.
 * UILabel (which draws both placeholders) and UITextView honor it. Same math as RCTApplyBaselineOffset in
 * textlayoutmanager, which React-RCTText cannot depend on.
 */
void RCTApplyBaselineOffsetToAttributes(NSMutableDictionary<NSAttributedStringKey, id> *attributes);

NS_ASSUME_NONNULL_END
