import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/insight_controller.dart';
import 'widgets/sol_card.dart';
import 'sol_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<InsightController>();

    return Scaffold(
      appBar: AppBar(title: const Text('InSight • Mars Weather')),
      body: switch (c.state) {
        UiState.loading => const Center(child: CircularProgressIndicator()),
        UiState.error   => _CenterText('Erro: ${c.error}'),
        UiState.empty   => _CenterText('Sem dados disponíveis da InSight no momento.'),
        UiState.ready   => RefreshIndicator(
          onRefresh: c.load,
          child: ListView.separated(
            padding: const EdgeInsets.all(12),
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemCount: c.sols.length,
            itemBuilder: (ctx, i) => SolCard(
              sol: c.sols[i],
              onTap: () => Navigator.of(ctx).push(MaterialPageRoute(
                builder: (_) => SolDetailPage(sol: c.sols[i]),
              )),
            ),
          ),
        ),
        _ => Center(
          child: ElevatedButton.icon(
            onPressed: c.load,
            icon: const Icon(Icons.cloud_download),
            label: const Text('Carregar dados'),
          ),
        ),
      },
    );
  }
}

class _CenterText extends StatelessWidget {
  final String text;
  const _CenterText(this.text);
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(text, textAlign: TextAlign.center),
    ),
  );
}
