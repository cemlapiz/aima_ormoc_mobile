/// One question and its answer in the FAQ, as the server holds it (the same text as the guest pages and the donor
/// panel's Help page).
class HelpFaq {
  const HelpFaq({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
  });

  final String id;
  final String category;
  final String question;
  final String answer;
}

/// What a donor needs to be able to donate, one card of "Can I donate today?".
class HelpRequirement {
  const HelpRequirement({required this.title, required this.description});

  final String title;
  final String description;
}

/// One step of the donation journey; [phase] groups the steps ("Before you arrive", "At the blood bank", ...).
class HelpStep {
  const HelpStep({
    required this.step,
    required this.phase,
    required this.title,
    required this.description,
  });

  final String step;
  final String phase;
  final String title;
  final String description;
}

/// The FAQ and the donation guide. The app holds none of this text itself: the server serves one copy to the guest
/// pages, the donor panel and the app, so they cannot say different things. General information; staff decide
/// eligibility at screening.
class HelpContent {
  const HelpContent({
    required this.notice,
    required this.categories,
    required this.faqs,
    required this.requirements,
    required this.steps,
  });

  final String notice;
  final List<String> categories;
  final List<HelpFaq> faqs;
  final List<HelpRequirement> requirements;
  final List<HelpStep> steps;

  /// The visit phases in the order the steps first mention them.
  List<String> get phases => steps.map((step) => step.phase).toSet().toList();

  /// The questions in [category] (null for every topic) whose question or answer contains [query], ignoring case: the
  /// same filter as the web's FAQ page, so a search finds the same questions on both.
  List<HelpFaq> filter({String? category, String query = ''}) {
    final needle = query.toLowerCase();
    return faqs.where((faq) {
      final inCategory = category == null || faq.category == category;
      final matches =
          faq.question.toLowerCase().contains(needle) ||
          faq.answer.toLowerCase().contains(needle);
      return inCategory && matches;
    }).toList();
  }
}
