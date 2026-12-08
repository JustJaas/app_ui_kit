/// Sistema de diseño reutilizable para Flutter, organizado con Atomic Design.
///
/// - **Tokens:** [AppPalette], [AppSpacing], [AppRadius], [AppSizes],
///   [AppTypography].
/// - **Foundations:** puente entre los tokens y los componentes: [AppLayout],
///   [AppShapes], [AppDimensions], [AppTheme] (claro y oscuro) y
///   [AppSemanticColors].
/// - **Átomos** (solo usan Flutter y foundations): [AppText], [AppIcon],
///   [AppIconButton], [AppGap], [AppButton], [AppTextField], [AppChip],
///   [AppLoader], [AppBadge], [AppAvatar], [AppCard].
/// - **Moléculas** (solo usan átomos): [AppBanner], [AppSearchField],
///   [AppListItem], [AppSection], [AppStateMessage].
/// - **Organismos:** [AppEmptyState], [AppErrorState].
/// - **Plantillas:** [AppListTemplate], [AppFormTemplate],
///   [AppDetailTemplate].
///
/// - **Páginas:** [AppLoginPage], [AppListPage], [AppDetailPage]: una plantilla
///   con su contenido y el manejo de estados ya resueltos. La app solo aporta
///   los datos. La app showcase (`example/`) las muestra con contenido real y
///   sus variaciones.
///
/// ```dart
/// MaterialApp(
///   theme: AppTheme.light(),
///   darkTheme: AppTheme.dark(),
///   home: Scaffold(
///     body: AppButton(label: 'Guardar', onPressed: () {}),
///   ),
/// );
/// ```
library;

export 'src/atoms/app_avatar.dart';
export 'src/atoms/app_avatar_size.dart';
export 'src/atoms/app_badge.dart';
export 'src/atoms/app_button.dart';
export 'src/atoms/app_button_size.dart';
export 'src/atoms/app_button_variant.dart';
export 'src/atoms/app_card.dart';
export 'src/atoms/app_card_variant.dart';
export 'src/atoms/app_chip.dart';
export 'src/atoms/app_gap.dart';
export 'src/atoms/app_icon.dart';
export 'src/atoms/app_icon_button.dart';
export 'src/atoms/app_icon_size.dart';
export 'src/atoms/app_loader.dart';
export 'src/atoms/app_loader_size.dart';
export 'src/atoms/app_text.dart';
export 'src/atoms/app_text_field.dart';
export 'src/atoms/app_text_variant.dart';
export 'src/common/app_content_status.dart';
export 'src/common/app_status_type.dart';
export 'src/foundations/app_dimensions.dart';
export 'src/foundations/app_gap_size.dart';
export 'src/foundations/app_layout.dart';
export 'src/foundations/app_semantic_colors.dart';
export 'src/foundations/app_shapes.dart';
export 'src/foundations/app_status_colors.dart';
export 'src/foundations/app_theme.dart';
export 'src/molecules/app_banner.dart';
export 'src/molecules/app_list_item.dart';
export 'src/molecules/app_search_field.dart';
export 'src/molecules/app_section.dart';
export 'src/molecules/app_state_message.dart';
export 'src/organisms/app_empty_state.dart';
export 'src/organisms/app_error_state.dart';
export 'src/pages/app_detail_page.dart';
export 'src/pages/app_list_page.dart';
export 'src/pages/app_login_page.dart';
export 'src/templates/app_detail_template.dart';
export 'src/templates/app_form_template.dart';
export 'src/templates/app_list_template.dart';
export 'src/tokens/app_palette.dart';
export 'src/tokens/app_radius.dart';
export 'src/tokens/app_sizes.dart';
export 'src/tokens/app_spacing.dart';
export 'src/tokens/app_typography.dart';
