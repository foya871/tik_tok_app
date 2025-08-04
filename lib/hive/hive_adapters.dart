import 'package:hive_ce/hive.dart';

import '../utils/m3u8_download/m3u8_download_record.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([AdapterSpec<M3u8DownloadRecord>()])
// Annotations must be on some element
// ignore: unused_element
void _() {}
