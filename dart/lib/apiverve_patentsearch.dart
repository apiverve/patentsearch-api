/// Patent Search API client for Dart/Flutter
///
/// Patent Search finds US patents granted since 1976 by keywords in the title and abstract, by owner, by inventor or by CPC classification, narrowed by grant year. Combine any of them: solid state battery patents owned by Toyota since 2020. Results come back newest first with number, title, grant date, owner and primary class, 25 per page. Updated weekly from USPTO.
///
/// For more information, visit: https://apiverve.com/marketplace/patentsearch?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_patentsearch;

export 'src/client.dart';
export 'src/models.dart';
