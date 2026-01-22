import 'package:flutter/material.dart';
import '../../../../core/theme/color_schemes.dart';

class DriverSimulationControls extends StatelessWidget {
  final bool isSimulationActive;
  final bool isDriverAssigned;
  final VoidCallback onStartSimulation;
  final VoidCallback onStopSimulation;

  const DriverSimulationControls({
    super.key,
    required this.isSimulationActive,
    required this.isDriverAssigned,
    required this.onStartSimulation,
    required this.onStopSimulation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSimulationActive
            ? AppColors.green.withValues(alpha: 0.1)
            : AppColors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSimulationActive ? AppColors.green : AppColors.grey[300]!,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isSimulationActive ? Icons.play_circle : Icons.pause_circle,
                color: isSimulationActive ? AppColors.green : AppColors.grey,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                'Driver Location Simulation',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isSimulationActive
                      ? AppColors.green
                      : AppColors.grey[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            isSimulationActive
                ? 'Driver location is being updated automatically every 2-3 seconds'
                : 'Start simulation to automatically update driver location',
            style: TextStyle(fontSize: 12, color: AppColors.grey[600]),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: isDriverAssigned && !isSimulationActive
                      ? onStartSimulation
                      : null,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Start Simulation'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.green,
                    foregroundColor: AppColors.white,
                    disabledBackgroundColor: AppColors.grey[300],
                    disabledForegroundColor: AppColors.grey[500],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: isSimulationActive ? onStopSimulation : null,
                  icon: const Icon(Icons.stop),
                  label: const Text('Stop Simulation'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: AppColors.white,
                    disabledBackgroundColor: AppColors.grey[300],
                    disabledForegroundColor: AppColors.grey[500],
                  ),
                ),
              ),
            ],
          ),
          if (!isDriverAssigned && !isSimulationActive)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Please assign a driver first to start simulation',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.orange.withValues(alpha: 0.7),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
