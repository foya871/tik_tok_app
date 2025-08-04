import 'dart:async';
import 'dart:typed_data';
import 'dart:html' as html;

Future<double> getPlatformVideoDuration(Uint8List bytes) async {
  final blob = html.Blob([bytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);
  final video = html.VideoElement()
    ..src = url
    ..preload = 'metadata'
    ..style.display = 'none';
  html.document.body?.append(video);

  final completer = Completer<double>();

  late StreamSubscription<html.Event> loadedSub;
  late StreamSubscription<html.Event> errorSub;

  loadedSub = video.onLoadedMetadata.listen((_) {
    if (!completer.isCompleted) {
      completer.complete((video.duration ?? 0).toDouble());
    }
    _cleanup(video, url, loadedSub, errorSub);
  });

  errorSub = video.onError.listen((_) {
    if (!completer.isCompleted) {
      completer.completeError('Failed to load video metadata');
    }
    _cleanup(video, url, loadedSub, errorSub);
  });

  return completer.future;
}

void _cleanup(
  html.VideoElement video,
  String url,
  StreamSubscription<html.Event> loadedSub,
  StreamSubscription<html.Event> errorSub,
) {
  loadedSub.cancel();
  errorSub.cancel();
  html.Url.revokeObjectUrl(url);
  video.remove();
}
