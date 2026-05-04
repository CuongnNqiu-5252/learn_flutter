import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/providers/post_provider.dart';
import 'package:flutter_application_1/widget/avatar.dart';
import 'package:flutter_application_1/widget/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(feedProvider);
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      body: Stack(
        children: [
          // ── Feed list ──
          ListView.builder(
            cacheExtent: double.infinity,
            addAutomaticKeepAlives: false,
            padding: EdgeInsets.only(top: topPadding + 56, bottom: 100),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];

              return PostCard(post: post);
            },
          ),

          // ── Header bar ──
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Container(
                  padding: EdgeInsets.only(top: topPadding),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D0D1A).withOpacity(0.85),
                    border: const Border(
                      bottom: BorderSide(color: Color(0xFF2A2A4A), width: 0.5),
                    ),
                  ),
                  child: SizedBox(
                    height: 56,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // ── Home button (trái) ──
                        IconButton(
                          onPressed: () {
                            Navigator.of(context).pushNamedAndRemoveUntil(
                              '/home',
                              (route) => false,
                            );
                          },
                          icon: ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [Color(0xFF6A5AE0), Color(0xFF00D4FF)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(bounds),
                            child: const Icon(
                              Icons.home_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          tooltip: 'Trang chủ',
                        ),

                        // ── Title ──
                        const Text(
                          'Feed',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),

                        // ── Search button (phải) ──
                        IconButton(
                          onPressed: () {
                            // TODO: Navigate to search screen
                          },
                          icon: ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [Color(0xFF6A5AE0), Color(0xFF00D4FF)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(bounds),
                            child: const Icon(
                              Icons.search_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          tooltip: 'Tìm kiếm',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Avatar Floating Toolbar (góc dưới-trái) ──
          Positioned(left: 10, bottom: 11, child: AvatarFloatingToolbar()),
        ],
      ),
      floatingActionButton: Container(
        padding: const EdgeInsets.all(3), // độ dày border
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Color(0xFF6A5AE0), Color(0xFF00D4FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: FloatingActionButton(
          shape: const CircleBorder(),
          onPressed: () {
            Navigator.of(context).pushNamedAndRemoveUntil(
              '/post',
              (route) => route.settings.name == '/post',
            );
          },
          backgroundColor: const Color(0xFF2A2A4A),
          elevation: 0, // để không bị đè shadow lên border
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}
