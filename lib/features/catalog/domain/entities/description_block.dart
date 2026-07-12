import 'package:equatable/equatable.dart';

/// Base class representing a dynamic product description block from the backend.
abstract class DescriptionBlock extends Equatable {
  final String type;

  const DescriptionBlock({required this.type});

  factory DescriptionBlock.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String;
    switch (type) {
      case 'story':
        return StoryBlock.fromJson(json);
      case 'feature':
        return FeatureBlock.fromJson(json);
      case 'gallery_block':
        return GalleryBlock.fromJson(json);
      case 'expandable_sections':
        return ExpandableSectionsBlock.fromJson(json);
      case 'visual_specs':
        return VisualSpecsBlock.fromJson(json);
      case 'showcase':
        return ShowcaseBlock.fromJson(json);
      case 'content_block':
        return ContentBlock.fromJson(json);
      default:
        throw Exception('Unknown DescriptionBlock type: $type');
    }
  }

  Map<String, dynamic> toJson();

  @override
  List<Object?> get props => [type];
}

/// Represents a simple product introduction block with a large image and text.
class StoryBlock extends DescriptionBlock {
  final String title;
  final String description;
  final String imageUrl;

  const StoryBlock({
    required this.title,
    required this.description,
    required this.imageUrl,
  }) : super(type: 'story');

  factory StoryBlock.fromJson(Map<String, dynamic> json) {
    return StoryBlock(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'title': title,
        'description': description,
        'imageUrl': imageUrl,
      };

  @override
  List<Object?> get props => [...super.props, title, description, imageUrl];
}

/// Represents a feature highlight block with a layout parameter.
class FeatureBlock extends DescriptionBlock {
  final String title;
  final String description;
  final String imageUrl;
  final String? icon;
  final String layout; // 'imageLeft' or 'imageRight'

  const FeatureBlock({
    required this.title,
    required this.description,
    required this.imageUrl,
    this.icon,
    required this.layout,
  }) : super(type: 'feature');

  factory FeatureBlock.fromJson(Map<String, dynamic> json) {
    return FeatureBlock(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      icon: json['icon'] as String?,
      layout: json['layout'] as String? ?? 'imageLeft',
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'title': title,
        'description': description,
        'imageUrl': imageUrl,
        'icon': icon,
        'layout': layout,
      };

  @override
  List<Object?> get props => [...super.props, title, description, imageUrl, icon, layout];
}

/// Represents an image inside the gallery.
class GalleryImage extends Equatable {
  final String url;
  final String type; // 'product', 'lifestyle', 'promo'

  const GalleryImage({
    required this.url,
    required this.type,
  });

  factory GalleryImage.fromJson(Map<String, dynamic> json) {
    return GalleryImage(
      url: json['url'] as String? ?? '',
      type: json['type'] as String? ?? 'product',
    );
  }

  Map<String, dynamic> toJson() => {
        'url': url,
        'type': type,
      };

  @override
  List<Object?> get props => [url, type];
}

/// A block representing a subset gallery in descriptions.
class GalleryBlock extends DescriptionBlock {
  final List<GalleryImage> images;

  const GalleryBlock({
    required this.images,
  }) : super(type: 'gallery_block');

  factory GalleryBlock.fromJson(Map<String, dynamic> json) {
    final list = json['images'] as List<dynamic>? ?? [];
    return GalleryBlock(
      images: list.map((item) => GalleryImage.fromJson(item as Map<String, dynamic>)).toList(),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'images': images.map((img) => img.toJson()).toList(),
      };

  @override
  List<Object?> get props => [...super.props, images];
}

class SectionItem extends Equatable {
  final String title;
  final String content;

  const SectionItem({required this.title, required this.content});

  factory SectionItem.fromJson(Map<String, dynamic> json) {
    return SectionItem(
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'content': content,
      };

  @override
  List<Object?> get props => [title, content];
}

/// A block containing expandable detail sections.
class ExpandableSectionsBlock extends DescriptionBlock {
  final List<SectionItem> sections;

  const ExpandableSectionsBlock({
    required this.sections,
  }) : super(type: 'expandable_sections');

  factory ExpandableSectionsBlock.fromJson(Map<String, dynamic> json) {
    final list = json['sections'] as List<dynamic>? ?? [];
    return ExpandableSectionsBlock(
      sections: list.map((item) => SectionItem.fromJson(item as Map<String, dynamic>)).toList(),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'sections': sections.map((sec) => sec.toJson()).toList(),
      };

  @override
  List<Object?> get props => [...super.props, sections];
}

class VisualSpecItem extends Equatable {
  final String label;
  final String value;
  final String? icon; // Key mapped to IconData, e.g. 'cpu', 'gpu', 'ram', 'ssd', 'battery', 'screen'
  final String? imageUrl; // Optional image badge
  final bool isComparisonChip;

  const VisualSpecItem({
    required this.label,
    required this.value,
    this.icon,
    this.imageUrl,
    this.isComparisonChip = false,
  });

  factory VisualSpecItem.fromJson(Map<String, dynamic> json) {
    return VisualSpecItem(
      label: json['label'] as String? ?? '',
      value: json['value'] as String? ?? '',
      icon: json['icon'] as String?,
      imageUrl: json['imageUrl'] as String?,
      isComparisonChip: json['isComparisonChip'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
        'icon': icon,
        'imageUrl': imageUrl,
        'isComparisonChip': isComparisonChip,
      };

  @override
  List<Object?> get props => [label, value, icon, imageUrl, isComparisonChip];
}

/// A block containing visually designed specification chips/cards.
class VisualSpecsBlock extends DescriptionBlock {
  final List<VisualSpecItem> specs;

  const VisualSpecsBlock({
    required this.specs,
  }) : super(type: 'visual_specs');

  factory VisualSpecsBlock.fromJson(Map<String, dynamic> json) {
    final list = json['specs'] as List<dynamic>? ?? [];
    return VisualSpecsBlock(
      specs: list.map((item) => VisualSpecItem.fromJson(item as Map<String, dynamic>)).toList(),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'specs': specs.map((spec) => spec.toJson()).toList(),
      };

  @override
  List<Object?> get props => [...super.props, specs];
}

/// A large banner displaying a single focal feature.
class ShowcaseBlock extends DescriptionBlock {
  final String title;
  final String description;
  final String imageUrl;

  const ShowcaseBlock({
    required this.title,
    required this.description,
    required this.imageUrl,
  }) : super(type: 'showcase');

  factory ShowcaseBlock.fromJson(Map<String, dynamic> json) {
    return ShowcaseBlock(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'title': title,
        'description': description,
        'imageUrl': imageUrl,
      };

  @override
  List<Object?> get props => [...super.props, title, description, imageUrl];
}

/// An image + text block with support for subtitles, actions, and videos.
class ContentBlock extends DescriptionBlock {
  final String title;
  final String? subtitle;
  final String description;
  final String imageUrl;
  final String? buttonText;
  final String? buttonAction;
  final String? videoUrl; // Future support: renders a video overlay/placeholder if present

  const ContentBlock({
    required this.title,
    this.subtitle,
    required this.description,
    required this.imageUrl,
    this.buttonText,
    this.buttonAction,
    this.videoUrl,
  }) : super(type: 'content_block');

  factory ContentBlock.fromJson(Map<String, dynamic> json) {
    return ContentBlock(
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String?,
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      buttonText: json['buttonText'] as String?,
      buttonAction: json['buttonAction'] as String?,
      videoUrl: json['videoUrl'] as String?,
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'type': type,
        'title': title,
        'subtitle': subtitle,
        'description': description,
        'imageUrl': imageUrl,
        'buttonText': buttonText,
        'buttonAction': buttonAction,
        'videoUrl': videoUrl,
      };

  @override
  List<Object?> get props => [...super.props, title, subtitle, description, imageUrl, buttonText, buttonAction, videoUrl];
}
