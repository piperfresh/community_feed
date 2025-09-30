import 'package:community_app/core/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.onSecondary,
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0.w),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20.w,
                  backgroundImage: AssetImage('guy5'.png),
                ),
                8.sbW,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('Anthony', style: context.textTheme.bodyMedium),
                        2.sbW,
                        SvgPicture.asset('verified'.svg),
                        4.sbW,
                        SvgPicture.asset('post_role'.svg),
                      ],
                    ),
                    4.sbH,
                    Text(
                      'Just now',
                      style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.primary,
                          fontSize: 11.sp,
                          height: 1),
                    )
                  ],
                ),
                const Spacer(),
                SvgPicture.asset('more_horizontal'.svg),
              ],
            ),
            12.sbH,
            Text(
              'Congratulations to @Adekoya for the new whip. Who’s available for a quick spin around the city in my Benzo!!',
              style: context.textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w400),
            ),
            12.sbH,
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 200.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(12.w),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(
                      Radius.circular(12.w),
                    ),
                    child: Image.asset(
                      'bus'.png,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 21.h,
                        width: 33.w,
                        decoration: BoxDecoration(
                          color: context.colorScheme.tertiary.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(4.w),
                        ),
                        child: Center(
                          child: Text(
                            '0:59',
                            style: context.textTheme.titleSmall
                                ?.copyWith(fontSize: 12.sp),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      Container(
                        height: 20.h,
                        width: 24.w,
                        decoration: BoxDecoration(
                          color: context.colorScheme.tertiary.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(4.w),
                        ),
                        child: Center(
                            child: SvgPicture.asset(
                          'volume_x'.svg,
                          fit: BoxFit.scaleDown,
                        )),
                      )
                    ],
                  ),
                )
              ],
            ),
            12.sbH,
            Row(
              children: [
                Row(
                  children: [
                    SvgPicture.asset('heart'.svg, fit: BoxFit.scaleDown),
                    8.sbW,
                    Text('Like',
                        style: context.textTheme.bodySmall
                            ?.copyWith(color: context.colorScheme.primary)),
                    24.sbW,
                    SvgPicture.asset('comment'.svg, fit: BoxFit.scaleDown),
                    8.sbW,
                    Text('Comment',
                        style: context.textTheme.bodySmall
                            ?.copyWith(color: context.colorScheme.primary)),
                  ],
                ),
                const Spacer(),
                SvgPicture.asset('send'.svg),
                8.sbW,
                Text('Share',
                    style: context.textTheme.bodySmall
                        ?.copyWith(color: context.colorScheme.primary)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
