import 'package:community_app/core/extensions.dart';
import 'package:community_app/features/community_feed/presentation/widgets/community_feed_widgets.dart';
import 'package:community_app/features/onboarding/presentation/widgets/avatar_stacked.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CommunityFeedScreen extends StatefulWidget {
  const CommunityFeedScreen({super.key});

  @override
  State<CommunityFeedScreen> createState() => _CommunityFeedScreenState();
}

class _CommunityFeedScreenState extends State<CommunityFeedScreen>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 239.h,
                pinned: true,
                leading: Padding(
                  padding: EdgeInsets.only(left: 16.0.w),
                  child: InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: SvgPicture.asset(
                      'back_button'.svg,
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: EdgeInsets.only(right: 16.0.w),
                    child: SvgPicture.asset('more_vertical'.svg),
                  )
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'people'.png,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              // context.colorScheme.onSecondaryContainer,
                              // context.colorScheme.surfaceContainerHighest,
                              context.colorScheme.tertiary.withOpacity(0.1),
                              context.colorScheme.tertiary.withOpacity(0.5),
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                          child: Column(
                            children: [
                              const Spacer(),
                              Row(
                                children: [
                                  Text(
                                    'Ekwale People',
                                    style: context.textTheme.titleLarge
                                        ?.copyWith(
                                            fontSize: 22.sp,
                                            color: context
                                                .colorScheme.onSecondary),
                                  ),
                                  4.sbW,
                                  SvgPicture.asset('verified'.svg,
                                      fit: BoxFit.scaleDown),
                                ],
                              ),
                              12.sbH,
                              Row(
                                children: [
                                  Image.asset(
                                    height: 16.h,
                                    width: 16.w,
                                    'nigeria_flag'.png,
                                    // fit: BoxFit.scaleDown,
                                  ),
                                  8.sbW,
                                  Text(
                                    'Nigerian',
                                    style: context.textTheme.bodySmall,
                                  ),
                                  8.sbW,
                                  Container(
                                    height: 3.h,
                                    width: 3.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: context.colorScheme.onSecondary,
                                    ),
                                  ),
                                  8.sbW,
                                  SvgPicture.asset('users_round'.svg),
                                  8.sbW,
                                  Text(
                                    'Local',
                                    style: context.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              12.sbH,
                              Row(
                                children: [
                                  StackedAvatars(
                                    imageUrls: [
                                      'guy'.png,
                                      'lady'.png,
                                      'guy2'.png,
                                      'guy3'.png,
                                      'guy4'.png,
                                    ],
                                    avatarSize: 30.h,
                                    overlap: 0.5.w,
                                  ),
                                  8.sbW,
                                  Text(
                                    '170 members',
                                    style: context.textTheme.bodySmall,
                                  ),
                                  const Spacer(),
                                  SvgPicture.asset('user_plus'.svg),
                                  8.sbW,
                                  SvgPicture.asset('info_round'.svg),
                                  8.sbW,
                                  SvgPicture.asset('options_round'.svg),
                                ],
                              ),
                              16.sbH,
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              SliverPersistentHeader(
                delegate: SliverTabBarDelegate(
                  TabBar(
                    controller: TabController(length: 3, vsync: this),
                    dividerColor:
                        context.colorScheme.onPrimary.withOpacity(0.1),
                    unselectedLabelColor:
                        context.colorScheme.primary.withOpacity(0.2),
                    labelColor: context.colorScheme.primary,
                    labelStyle: context.textTheme.bodyMedium,
                    indicatorSize: TabBarIndicatorSize.label,
                    indicator: const UnderlineTabIndicator(
                      borderSide: BorderSide.none,
                    ),
                    tabs: [
                      Tab(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('Feed'),
                            8.sbW,
                            Icon(
                              Icons.keyboard_arrow_down,
                              size: 20.h,
                            )
                          ],
                        ),
                      ),
                      const Tab(text: 'Media'),
                      const Tab(text: 'Events'),
                    ],
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return const PostCard();
                  },
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              color: context.colorScheme.onSecondary,
              child: Padding(
                padding: EdgeInsets.all(16.0.w),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20.w,
                      backgroundImage: AssetImage('guy5'.png),
                    ),
                    8.sbW,
                    Expanded(
                      child: SizedBox(
                        height: 40.h,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Write something...',
                            prefixIcon: SvgPicture.asset('file'.svg),
                          ),
                        ),
                      ),
                    ),
                    8.sbW,
                    SvgPicture.asset('send2'.svg),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
