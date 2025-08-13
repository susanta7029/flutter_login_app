import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/images_bloc.dart';
import '../bloc/images_event.dart';
import '../bloc/images_state.dart';
import '../../models/image_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<ImagesBloc>().add(const ImagesRequested());
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.of(context).size.width * 0.03; // proportional padding
    return Scaffold(
      appBar: AppBar(title: const Text('Picsum Gallery')),
      body: BlocBuilder<ImagesBloc, ImagesState>(
        builder: (context, state) {
          if (state.status == ImagesStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == ImagesStatus.failure) {
            return Center(child: Text(state.error ?? 'Something went wrong'));
          }
          if (state.items.isEmpty) {
            return const Center(child: Text('No images'));
          }
          final width = MediaQuery.of(context).size.width;
          return ListView.separated(
            padding: EdgeInsets.all(padding),
            itemCount: state.items.length,
            separatorBuilder: (_, __) => SizedBox(height: padding),
            itemBuilder: (context, index) {
              final item = state.items[index];
              return _ImageCell(item: item, maxWidth: width);
            },
          );
        },
      ),
    );
  }
}

class _ImageCell extends StatelessWidget {
  final ImageItem item;
  final double maxWidth;
  const _ImageCell({required this.item, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    final height = maxWidth * (item.height / item.width);
    final imageUrl = 'https://picsum.photos/id/${item.id}/${maxWidth.toInt()}/${height.toInt()}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            imageUrl,
            width: maxWidth,
            height: height,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) =>
                progress == null ? child : const AspectRatio(aspectRatio: 16/9, child: Center(child: CircularProgressIndicator())),
            errorBuilder: (context, error, stack) => Container(
              width: maxWidth,
              height: height,
              color: Colors.grey.shade300,
              child: const Center(child: Icon(Icons.broken_image)),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          item.author,
          style: GoogleFonts.montserrat(fontWeight: FontWeight.w600, fontSize: 16, color: Colors.black87),
        ),
        const SizedBox(height: 4),
        Text(
          'Photo by ${item.author} — ID ${item.id}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.montserrat(fontWeight: FontWeight.w400, fontSize: 14, color: Colors.grey.shade800),
        ),
      ],
    );
  }
}
