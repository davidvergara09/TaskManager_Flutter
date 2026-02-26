import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import '../widgets/stats_bar.dart';
import '../widgets/task_card.dart';
import '../widgets/task_form_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isDark = false;
  bool _showSearch = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          colorSchemeSeed: Colors.deepPurple,
          useMaterial3: true,
          brightness: _isDark ? Brightness.dark : Brightness.light),
      home: Scaffold(
        appBar: AppBar(
          title: _showSearch
              ? TextField(
                  autofocus: true,
                  decoration: const InputDecoration(
                      hintText: 'Search tasks...', border: InputBorder.none),
                  onChanged: provider.setSearch,
                )
              : const Text('📋 Task Manager'),
          actions: [
            IconButton(
              icon: Icon(_showSearch ? Icons.close : Icons.search),
              onPressed: () {
                setState(() => _showSearch = !_showSearch);
                if (!_showSearch) provider.setSearch('');
              },
            ),
            PopupMenuButton<SortBy>(
              icon: const Icon(Icons.sort),
              tooltip: 'Sort by',
              onSelected: provider.setSortBy,
              itemBuilder: (_) => [
                const PopupMenuItem(value: SortBy.date,     child: Text('Sort by Date')),
                const PopupMenuItem(value: SortBy.priority, child: Text('Sort by Priority')),
                const PopupMenuItem(value: SortBy.title,    child: Text('Sort by Title')),
              ],
            ),
            IconButton(
              icon: Icon(_isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: () => setState(() => _isDark = !_isDark),
            ),
          ],
        ),
        body: Column(children: [
          const StatsBar(),
          // Priority filter chips
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildPriorityChip(context, null, 'All'),
                ...Priority.values.map((p) => _buildPriorityChip(context, p,
                    p.name[0].toUpperCase() + p.name.substring(1))),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Category filter chips
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildCategoryChip(context, null, 'All'),
                ...Category.values.map((c) => _buildCategoryChip(context, c,
                    c.name[0].toUpperCase() + c.name.substring(1))),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: provider.tasks.isEmpty
                ? Center(
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                        const Icon(Icons.inbox_outlined,
                            size: 64, color: Colors.grey),
                        const SizedBox(height: 12),
                        Text(
                          provider.total == 0
                              ? 'No tasks yet.\nTap + to add one! 🚀'
                              : 'No tasks match your filters.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ]))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: provider.tasks.length,
                    itemBuilder: (_, i) => TaskCard(task: provider.tasks[i]),
                  ),
          ),
        ]),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => showDialog(
            context: context,
            builder: (_) => const TaskFormDialog(),
          ),
          icon: const Icon(Icons.add),
          label: const Text('New Task'),
        ),
      ),
    );
  }

  Widget _buildPriorityChip(BuildContext context, Priority? p, String label) {
    final provider = context.watch<TaskProvider>();
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: provider.filterPriority == p,
        onSelected: (_) => provider.setFilterPriority(
            provider.filterPriority == p ? null : p),
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context, Category? c, String label) {
    final provider = context.watch<TaskProvider>();
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: provider.filterCategory == c,
        onSelected: (_) => provider.setFilterCategory(
            provider.filterCategory == c ? null : c),
      ),
    );
  }
}