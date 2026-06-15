import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/weather_service.dart';
import '../providers/app_provider.dart';

class RealWeatherWidget extends StatefulWidget {
  const RealWeatherWidget({super.key});

  @override
  State<RealWeatherWidget> createState() => _RealWeatherWidgetState();
}

class _RealWeatherWidgetState extends State<RealWeatherWidget> {
  WeatherData? _weatherData;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final weatherService = WeatherService();

      // ✅ UPDATED METHOD (matches your WeatherService)
      final weather = await weatherService.getCurrentWeather();

      setState(() {
        _weatherData = weather;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return _loadingCard(theme);
    }

    if (_weatherData == null) {
      return _errorCard(theme);
    }

    return _weatherCard(theme);
  }

  Widget _loadingCard(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );
  }

  Widget _errorCard(ThemeData theme) {
    return Consumer<AppProvider>(
      builder: (context, app, _) => Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.red.shade600,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            const Icon(Icons.error_outline, color: Colors.white, size: 40),
            const SizedBox(height: 10),
            Text(
              app.translate('weatherUnavailable'),
              style: theme.textTheme.titleMedium?.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _weatherCard(ThemeData theme) {
    final w = _weatherData!;

    return Consumer<AppProvider>(
      builder: (context, app, _) {
        final t = app.translate;
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t('weatherToday'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        w.locationName,
                        style: TextStyle(color: Colors.white.withOpacity(0.8)),
                      ),
                    ],
                  ),
                  Icon(
                    _getWeatherIcon(w.condition),
                    color: Colors.white,
                    size: 32,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                "${w.temperature.round()}°C",
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                w.condition,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  _infoBox(Icons.water_drop, t('humidity'), "${w.humidity}%"),
                  _infoBox(Icons.grain, t('rainfall'), "${w.rainfall} mm"),
                ],
              ),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getFarmAdvice(w, t),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: TextButton.icon(
                  onPressed: _loadWeather,
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: Text(
                    t('refresh'),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _infoBox(IconData icon, String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Colors.white70),
          Text(label, style: const TextStyle(color: Colors.white70)),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getWeatherIcon(String condition) {
    final c = condition.toLowerCase();
    if (c.contains('rain')) return Icons.water_drop;
    if (c.contains('cloud')) return Icons.cloud;
    if (c.contains('sun')) return Icons.wb_sunny;
    return Icons.cloud;
  }

  String _getFarmAdvice(WeatherData w, String Function(String) t) {
    if (w.rainfall > 10) {
      return t('farmAdviceHeavyRain');
    }
    if (w.humidity > 80) {
      return t('farmAdviceHighHumidity');
    }
    if (w.temperature > 35) {
      return t('farmAdviceHotWeather');
    }
    if (w.condition.toLowerCase().contains('sun')) {
      return t('farmAdviceGoodConditions');
    }
    return t('farmAdviceNormalConditions');
  }
}