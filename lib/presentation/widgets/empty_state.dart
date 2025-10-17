import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../providers/task_provider.dart';

class EmptyState extends StatelessWidget {
  final TaskFilter filter;
  final VoidCallback onAddTask;

  const EmptyState({
    super.key,
    required this.filter,
    required this.onAddTask,
  });

  @override
  Widget build(BuildContext context) {
    String title;
    String subtitle;
    IconData icon;

    switch (filter) {
      case TaskFilter.completed:
        title = 'No hay tareas completadas';
        subtitle = 'Las tareas que completes aparecerán aquí';
        icon = Icons.check_circle_outline;
        break;
      case TaskFilter.pending:
        title = '¡Genial! No hay tareas pendientes';
        subtitle = 'Has completado todo';
        icon = Icons.celebration;
        break;
      case TaskFilter.all:
      default:
        title = 'No hay tareas aún';
        subtitle = 'Comienza agregando tu primera tarea';
        icon = Icons.inbox;
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 60,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
              textAlign: TextAlign.center,
            ),
            if (filter == TaskFilter.all) ...[
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: onAddTask,
                icon: const Icon(Icons.add),
                label: const Text('Crear Primera Tarea'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}