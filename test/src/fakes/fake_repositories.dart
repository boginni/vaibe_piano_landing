import 'package:mocktail/mocktail.dart';
import 'package:vaibe_piano_landing/src/domain/repositories/device_runtime_repository.dart';
import 'package:vaibe_piano_landing/src/domain/repositories/landing_repository.dart';

class MockLandingRepository extends Mock implements LandingRepository {}

class MockDeviceRuntimeRepository extends Mock
    implements DeviceRuntimeRepository {}
