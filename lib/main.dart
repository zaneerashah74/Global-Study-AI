import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

void main() => runApp(const GlobalStudyAI());

class Opportunity {
  const Opportunity({
    required this.name,
    required this.provider,
    required this.country,
    required this.degree,
    required this.field,
    required this.funding,
    required this.deadline,
    required this.eligibility,
    required this.description,
  });

  final String name, provider, country, degree, field, funding, deadline;
  final String eligibility, description;
}

const sampleOpportunities = <Opportunity>[
  Opportunity(
    name: 'Türkiye Scholarships',
    provider: 'Presidency for Turks Abroad',
    country: 'Türkiye',
    degree: 'Masters / PhD',
    field: 'Multiple fields',
    funding: 'Fully funded',
    deadline: 'Check current annual call',
    eligibility: 'International applicants with a strong academic record. '
        'Age and grade requirements vary by degree level.',
    description: 'A government-funded scholarship programme for international '
        'students at eligible universities in Türkiye.',
  ),
  Opportunity(
    name: 'Stipendium Hungaricum',
    provider: 'Tempus Public Foundation',
    country: 'Hungary',
    degree: 'Bachelors / Masters / PhD',
    field: 'Multiple fields',
    funding: 'Tuition + stipend',
    deadline: 'Check current annual call',
    eligibility: 'Applicants follow the nomination and application process '
        'specified for their home country and chosen programme.',
    description: 'A scholarship programme supporting international study at '
        'participating Hungarian higher-education institutions.',
  ),
  Opportunity(
    name: 'Erasmus Mundus Joint Masters',
    provider: 'European university consortia',
    country: 'Europe',
    degree: 'Masters',
    field: 'Programme dependent',
    funding: 'Funded scholarships available',
    deadline: 'Varies by programme',
    eligibility: 'Applicants normally hold a recognised bachelor degree or '
        'accepted equivalent. Requirements vary by consortium.',
    description: 'Joint master programmes delivered by international '
        'university partnerships. Scholarship availability and dates differ.',
  ),
  Opportunity(
    name: 'DAAD Study Scholarships',
    provider: 'German Academic Exchange Service',
    country: 'Germany',
    degree: 'Masters',
    field: 'Selected disciplines',
    funding: 'Scholarship support',
    deadline: 'Varies by programme',
    eligibility: 'Eligibility, eligible subjects and deadlines depend on the '
        'specific DAAD funding line and applicant country.',
    description: 'Funding opportunities for qualified graduates seeking '
        'postgraduate study in Germany.',
  ),
];

class GlobalStudyAI extends StatelessWidget {
  const GlobalStudyAI({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Global Study AI',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const AppShell(),
      );
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int selectedTab = 0;
  final Set<int> savedIndexes = <int>{};

  void openResults(String query) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ResultsScreen(initialQuery: query, onOpen: openDetails),
      ),
    );
  }

  void openDetails(int index) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetailsScreen(
          opportunity: sampleOpportunities[index],
          isSaved: savedIndexes.contains(index),
          onToggleSaved: () => setState(() {
            if (!savedIndexes.add(index)) savedIndexes.remove(index);
          }),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(
        onSearch: openResults,
        onOpen: openDetails,
        onPreferences: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const PreferencesScreen(),
          ),
        ),
      ),
      SavedScreen(
        savedIndexes: savedIndexes,
        onOpen: openDetails,
        onRemove: (index) => setState(() => savedIndexes.remove(index)),
      ),
      const RoadmapScreen(),
    ];

    return Scaffold(
      body: SafeArea(child: IndexedStack(index: selectedTab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) =>
            setState(() => selectedTab = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist),
            label: 'Roadmap',
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onSearch,
    required this.onOpen,
    required this.onPreferences,
  });

  final ValueChanged<String> onSearch;
  final ValueChanged<int> onOpen;
  final VoidCallback onPreferences;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          AppHeader(
            title: 'Global Study AI',
            subtitle: 'Your journey to studying abroad',
            action: IconButton(
              tooltip: 'Study preferences',
              onPressed: onPreferences,
              icon: const Icon(Icons.tune, color: AppTheme.navy),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppTheme.navy,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dream bigger.\nStudy worldwide.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Explore international study opportunities, funding '
                  'options and your next academic steps.',
                  style: TextStyle(color: Colors.white70, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const SectionTitle('Find your opportunity'),
          _HomeSearchField(onSubmitted: onSearch),
          const SizedBox(height: 22),
          const SectionTitle('Featured opportunities'),
          OpportunityCard(
            opportunity: sampleOpportunities[0],
            onTap: () => onOpen(0),
          ),
          OpportunityCard(
            opportunity: sampleOpportunities[1],
            onTap: () => onOpen(1),
          ),
          const SizedBox(height: 10),
          PrimaryButton(
            label: 'Explore all opportunities',
            icon: Icons.explore_outlined,
            onPressed: () => onSearch(''),
          ),
        ],
      );
}

class _HomeSearchField extends StatefulWidget {
  const _HomeSearchField({required this.onSubmitted});
  final ValueChanged<String> onSubmitted;

  @override
  State<_HomeSearchField> createState() => _HomeSearchFieldState();
}

class _HomeSearchFieldState extends State<_HomeSearchField> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
        controller: controller,
        textInputAction: TextInputAction.search,
        onSubmitted: widget.onSubmitted,
        decoration: const InputDecoration(
          hintText: 'Search country, scholarship or degree',
          prefixIcon: Icon(Icons.search),
        ),
      );
}

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  final formKey = GlobalKey<FormState>();
  final gpaController = TextEditingController();
  String qualification = 'Bachelor student';
  String field = 'Computer Science';
  String degree = 'Masters';
  String country = 'Any country';

  @override
  void dispose() {
    gpaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Study preferences')),
        body: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Tell us what you are looking for',
                style: TextStyle(
                  color: AppTheme.navy,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 18),
              const FieldLabel('Current qualification'),
              DropdownMenuField(
                value: qualification,
                options: const [
                  'Bachelor student',
                  'Bachelor graduate',
                  'Master graduate',
                ],
                onChanged: (value) => qualification = value,
              ),
              const SizedBox(height: 14),
              const FieldLabel('Current GPA / CGPA'),
              TextFormField(
                controller: gpaController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  hintText: 'Enter GPA (0.00 - 4.00)',
                ),
                validator: (value) {
                  final parsed = double.tryParse((value ?? '').trim());
                  if (parsed == null) return 'Enter a valid GPA.';
                  if (parsed < 0 || parsed > 4) {
                    return 'GPA must be between 0.00 and 4.00.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              const FieldLabel('Field of study'),
              DropdownMenuField(
                value: field,
                options: const [
                  'Computer Science',
                  'Engineering',
                  'Business',
                  'Social Sciences',
                ],
                onChanged: (value) => field = value,
              ),
              const SizedBox(height: 14),
              const FieldLabel('Intended degree level'),
              DropdownMenuField(
                value: degree,
                options: const ['Bachelors', 'Masters', 'PhD'],
                onChanged: (value) => degree = value,
              ),
              const SizedBox(height: 14),
              const FieldLabel('Preferred country'),
              DropdownMenuField(
                value: country,
                options: const [
                  'Any country',
                  'Türkiye',
                  'Hungary',
                  'Germany',
                  'Canada',
                  'United Kingdom',
                ],
                onChanged: (value) => country = value,
              ),
              const SizedBox(height: 22),
              PrimaryButton(
                label: 'Save preferences (demo)',
                icon: Icons.check,
                onPressed: () {
                  if (formKey.currentState?.validate() ?? false) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Preferences accepted for this demo. No data is stored.',
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      );
}

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({
    super.key,
    required this.initialQuery,
    required this.onOpen,
  });

  final String initialQuery;
  final ValueChanged<int> onOpen;

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  late final TextEditingController searchController;
  late String query;
  String degreeFilter = 'All';
  String countryFilter = 'All countries';
  String fundingFilter = 'All funding';

  @override
  void initState() {
    super.initState();
    query = widget.initialQuery;
    searchController = TextEditingController(text: query);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = <int>[];
    for (var i = 0; i < sampleOpportunities.length; i++) {
      final item = sampleOpportunities[i];
      final searchable = (item.name + ' ' + item.provider + ' ' +
              item.country + ' ' + item.field + ' ' + item.degree)
          .toLowerCase();
      final matchesQuery =
          query.trim().isEmpty || searchable.contains(query.trim().toLowerCase());
      final matchesDegree = degreeFilter == 'All' ||
          item.degree.toLowerCase().contains(degreeFilter.toLowerCase());
      final matchesCountry = countryFilter == 'All countries' ||
          item.country == countryFilter;
      final matchesFunding = fundingFilter == 'All funding' ||
          item.funding == fundingFilter;
      if (matchesQuery && matchesDegree && matchesCountry && matchesFunding) {
        filtered.add(i);
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Explore opportunities')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          TextField(
            controller: searchController,
            onChanged: (value) => setState(() => query = value),
            decoration: const InputDecoration(
              hintText: 'Search programmes, country or field',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 14),
          const FieldLabel('Degree level'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['All', 'Masters', 'PhD'].map((filter) {
              return ChoiceChip(
                label: Text(filter),
                selected: degreeFilter == filter,
                onSelected: (_) => setState(() => degreeFilter = filter),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          const FieldLabel('Country'),
          DropdownMenuField(
            value: countryFilter,
            options: const [
              'All countries', 'Türkiye', 'Hungary', 'Europe', 'Germany',
            ],
            onChanged: (value) => setState(() => countryFilter = value),
          ),
          const SizedBox(height: 12),
          const FieldLabel('Funding type'),
          DropdownMenuField(
            value: fundingFilter,
            options: const [
              'All funding', 'Fully funded', 'Tuition + stipend',
              'Funded scholarships available', 'Scholarship support',
            ],
            onChanged: (value) => setState(() => fundingFilter = value),
          ),
          const SizedBox(height: 16),
          Text(
            filtered.length.toString() + ' opportunities found',
            style: const TextStyle(
              color: AppTheme.navy,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          if (filtered.isEmpty)
            const EmptyState(
              message:
                  'No matching opportunities. Try another search or filter.',
            ),
          ...filtered.map(
            (index) => OpportunityCard(
              opportunity: sampleOpportunities[index],
              onTap: () => widget.onOpen(index),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({
    super.key,
    required this.opportunity,
    required this.isSaved,
    required this.onToggleSaved,
  });

  final Opportunity opportunity;
  final bool isSaved;
  final VoidCallback onToggleSaved;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late bool isSaved;

  @override
  void initState() {
    super.initState();
    isSaved = widget.isSaved;
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.opportunity;
    return Scaffold(
      appBar: AppBar(title: const Text('Opportunity details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.navy,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.public, color: Colors.white, size: 34),
                const SizedBox(height: 12),
                Text(
                  item.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  item.provider,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 14),
                FundingChip(text: item.funding),
              ],
            ),
          ),
          const SizedBox(height: 20),
          DetailRow(label: 'Country', value: item.country),
          DetailRow(label: 'Degree level', value: item.degree),
          DetailRow(label: 'Field', value: item.field),
          DetailRow(label: 'Deadline', value: item.deadline),
          const SectionTitle('About this opportunity'),
          Text(item.description, style: const TextStyle(height: 1.5)),
          const SizedBox(height: 18),
          const SectionTitle('Eligibility'),
          Text(item.eligibility, style: const TextStyle(height: 1.5)),
          const SizedBox(height: 18),
          const SectionTitle('Official information'),
          const Text(
            'Sample educational content only. Confirm current dates, '
            'eligibility and application instructions on the official '
            'programme website.',
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 22),
          PrimaryButton(
            label: isSaved ? 'Remove from saved' : 'Save opportunity',
            icon: isSaved ? Icons.bookmark_remove : Icons.bookmark_add_outlined,
            onPressed: () {
              widget.onToggleSaved();
              setState(() => isSaved = !isSaved);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isSaved ? 'Opportunity saved.' : 'Opportunity removed.',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.savedIndexes,
    required this.onOpen,
    required this.onRemove,
  });

  final Set<int> savedIndexes;
  final ValueChanged<int> onOpen;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    final indexes = savedIndexes.toList()..sort();
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const AppHeader(
          title: 'Saved opportunities',
          subtitle: 'Your shortlisted study options',
        ),
        const SizedBox(height: 16),
        if (indexes.isEmpty)
          const EmptyState(
            message: 'You have not saved any opportunities yet. '
                'Explore opportunities and tap Save.',
          ),
        ...indexes.map(
          (index) => Column(
            children: [
              OpportunityCard(
                opportunity: sampleOpportunities[index],
                compact: true,
                onTap: () => onOpen(index),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () => onRemove(index),
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Remove'),
                  ),
                  TextButton(
                    onPressed: () => onOpen(index),
                    child: const Text('Open details'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class RoadmapScreen extends StatefulWidget {
  const RoadmapScreen({super.key});

  @override
  State<RoadmapScreen> createState() => _RoadmapScreenState();
}

class _RoadmapScreenState extends State<RoadmapScreen> {
  final tasks = <String>[
    'Research universities',
    'Check admission requirements',
    'Prepare academic documents',
    'Prepare for language test',
    'Search for scholarships',
    'Submit applications',
  ];
  final completed = <int>{0, 1};
  final notesController = TextEditingController();

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const AppHeader(
            title: 'Application roadmap',
            subtitle: 'Small steps make progress',
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  completed.length.toString() +
                      ' of ' +
                      tasks.length.toString() +
                      ' tasks completed',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppTheme.navy,
                  ),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: completed.length / tasks.length,
                  color: AppTheme.teal,
                  backgroundColor: AppTheme.background,
                  minHeight: 9,
                  borderRadius: BorderRadius.circular(20),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const SectionTitle('Preparation checklist'),
          ...List.generate(
            tasks.length,
            (index) => CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: completed.contains(index),
              title: Text(tasks[index]),
              activeColor: AppTheme.teal,
              onChanged: (checked) => setState(() {
                if (checked == true) {
                  completed.add(index);
                } else {
                  completed.remove(index);
                }
              }),
            ),
          ),
          const SizedBox(height: 12),
          const SectionTitle('Personal notes'),
          TextField(
            controller: notesController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Write your next step or reminder...',
            ),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: 'Save changes (demo)',
            icon: Icons.check,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Changes kept for this session only.'),
              ),
            ),
          ),
        ],
      );
}

class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.subtitle = '',
    this.action,
  });

  final String title;
  final String subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.navy,
                  ),
                ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.blueGrey.shade600),
                  ),
              ],
            ),
          ),
          if (action != null) action!,
        ],
      );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.arrow_forward,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 50,
        child: FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: AppTheme.teal,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: onPressed,
          icon: Icon(icon),
          label: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      );
}

class OpportunityCard extends StatelessWidget {
  const OpportunityCard({
    super.key,
    required this.opportunity,
    required this.onTap,
    this.compact = false,
  });

  final Opportunity opportunity;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) => Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.public, color: AppTheme.teal),
                        const SizedBox(width: 8),
                        Text(
                          opportunity.country,
                          style: const TextStyle(
                            color: AppTheme.teal,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    FundingChip(text: opportunity.funding),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  opportunity.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.navy,
                  ),
                ),
                Text(
                  opportunity.provider,
                  style: TextStyle(color: Colors.blueGrey.shade600),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    InfoChip(
                      icon: Icons.school_outlined,
                      text: opportunity.degree,
                    ),
                    InfoChip(
                      icon: Icons.calendar_month_outlined,
                      text: opportunity.deadline,
                    ),
                  ],
                ),
                if (!compact) ...[
                  const SizedBox(height: 10),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'View details  →',
                      style: TextStyle(
                        color: AppTheme.teal,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
}

class FundingChip extends StatelessWidget {
  const FundingChip({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFE2F2F1),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            color: AppTheme.teal,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
}

class InfoChip extends StatelessWidget {
  const InfoChip({super.key, required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
        decoration: BoxDecoration(
          color: AppTheme.background,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: AppTheme.navy),
            const SizedBox(width: 5),
            Text(
              text,
              style: const TextStyle(fontSize: 11, color: AppTheme.navy),
            ),
          ],
        ),
      );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppTheme.navy,
          ),
        ),
      );
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 7),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: AppTheme.navy,
          ),
        ),
      );
}

class DropdownMenuField extends StatefulWidget {
  const DropdownMenuField({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  @override
  State<DropdownMenuField> createState() => _DropdownMenuFieldState();
}

class _DropdownMenuFieldState extends State<DropdownMenuField> {
  late String selected;

  @override
  void initState() {
    super.initState();
    selected = widget.value;
  }

  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
        value: selected,
        isExpanded: true,
        decoration: const InputDecoration(),
        items: widget.options
            .map(
              (option) => DropdownMenuItem<String>(
                value: option,
                child: Text(
                  option,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            )
            .toList(),
        onChanged: (value) {
          if (value == null) return;
          setState(() => selected = value);
          widget.onChanged(value);
        },
      );
}

class DetailRow extends StatelessWidget {
  const DetailRow({super.key, required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 105,
              child: Text(
                label,
                style: TextStyle(color: Colors.blueGrey.shade600),
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  color: AppTheme.navy,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      );
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.message});
  final String message;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            const Icon(Icons.search_off, color: AppTheme.teal, size: 34),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.blueGrey.shade600),
            ),
          ],
        ),
      );
}
