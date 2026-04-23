// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_detail_page.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(_seriesDetail)
const _seriesDetailProvider = _SeriesDetailFamily._();

final class _SeriesDetailProvider
    extends $FunctionalProvider<AsyncValue<Series>, Series, FutureOr<Series>>
    with $FutureModifier<Series>, $FutureProvider<Series> {
  const _SeriesDetailProvider._({
    required _SeriesDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'_seriesDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$_seriesDetailHash();

  @override
  String toString() {
    return r'_seriesDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Series> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Series> create(Ref ref) {
    final argument = this.argument as String;
    return _seriesDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is _SeriesDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$_seriesDetailHash() => r'69d226b200843bab0a656d1fb1e949c74d865586';

final class _SeriesDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Series>, String> {
  const _SeriesDetailFamily._()
    : super(
        retry: null,
        name: r'_seriesDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  _SeriesDetailProvider call(String id) =>
      _SeriesDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'_seriesDetailProvider';
}

@ProviderFor(_episodes)
const _episodesProvider = _EpisodesFamily._();

final class _EpisodesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Episode>>,
          List<Episode>,
          FutureOr<List<Episode>>
        >
    with $FutureModifier<List<Episode>>, $FutureProvider<List<Episode>> {
  const _EpisodesProvider._({
    required _EpisodesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'_episodesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$_episodesHash();

  @override
  String toString() {
    return r'_episodesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Episode>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Episode>> create(Ref ref) {
    final argument = this.argument as String;
    return _episodes(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is _EpisodesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$_episodesHash() => r'6d7dcd93f1e61f06f6a111ab21360998b5570da6';

final class _EpisodesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Episode>>, String> {
  const _EpisodesFamily._()
    : super(
        retry: null,
        name: r'_episodesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  _EpisodesProvider call(String seriesId) =>
      _EpisodesProvider._(argument: seriesId, from: this);

  @override
  String toString() => r'_episodesProvider';
}
