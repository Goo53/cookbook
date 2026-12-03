import 'package:cookbook/screens/meal_detail.dart';
import 'package:cookbook/widgets/meal_item_trait.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cookbook/generated/l10n/app_localizations.dart';
import 'package:cookbook/models/meal.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cookbook/theme/meal_colors.dart';

class MealsList extends StatelessWidget {
  const MealsList({super.key, required this.meals});

  final List<Meal> meals;

  Future<void> _mealDetail(BuildContext context, Meal meal) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context).mealDeleted;
    // Save these before navigation because deleting the last meal may remove this list.

    final wasDeleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
          builder: (context) => MealDetailScreen(
                mealId: meal.id,
              )),
    );
    if (scaffoldMessenger.mounted) {
      if (wasDeleted == true) {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text(
              message,
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    String getComplexityLabel(Complexity complexity) {
      switch (complexity) {
        case Complexity.simple:
          return AppLocalizations.of(context).complexitySimple;
        case Complexity.challenging:
          return AppLocalizations.of(context).complexityChallenging;
        case Complexity.hard:
          return AppLocalizations.of(context).complexityHard;
      }
    }

    String getAffordabilityLabel(Affordability affordability) {
      switch (affordability) {
        case Affordability.affordable:
          return AppLocalizations.of(context).affordabilityAffordable;
        case Affordability.pricey:
          return AppLocalizations.of(context).affordabilityPricey;
        case Affordability.luxurious:
          return AppLocalizations.of(context).affordabilityLuxurious;
      }
    }

    return ListView.builder(
      itemCount: meals.length,
      itemBuilder: (context, index) => Card(
        child: InkWell(
          onTap: () {
            _mealDetail(context, meals[index]);
          },
          splashColor: Theme.of(context).primaryColor,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              //clipBehavior: Clip.hardEdge,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: mealGradientColors(meals[index]),
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(clipBehavior: Clip.hardEdge, children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: CachedNetworkImage(
                      imageUrl: meals[index].imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[300],
                      ),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                  ), //without AspectRatio images overflove and frezzes ui
                  Positioned(
                    bottom: 0,
                    right: 0,
                    left: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black87,
                              Colors.black54,
                              Colors.black.withValues(alpha: 0.0)
                            ]),
                        //color: Colors.black54,
                        border: Border.all(style: BorderStyle.none),
                      ),
                      //color: Colors.black54,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  meals[index].title,
                                  softWrap: true,
                                  overflow: TextOverflow
                                      .ellipsis, // text cut off with '...'
                                  textAlign: TextAlign.start,
                                  maxLines: 2,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge!
                                      .copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                          fontSize: 20),
                                ),
                              ),
                            ],
                          ),
                          Wrap(
                            alignment: WrapAlignment.spaceAround,
                            spacing: 12,
                            runSpacing: 8,
                            children: [
                              MealItemTrait(
                                  string: AppLocalizations.of(context)
                                      .durationMinutes(meals[index].duration),
                                  iconData: Icons.schedule),
                              const SizedBox(
                                width: 12,
                              ),
                              MealItemTrait(
                                  string: getComplexityLabel(
                                      meals[index].complexity),
                                  iconData: Icons.work),
                              const SizedBox(
                                width: 12,
                              ),
                              MealItemTrait(
                                  string: getAffordabilityLabel(
                                      meals[index].affordability),
                                  iconData: Icons.attach_money)
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
