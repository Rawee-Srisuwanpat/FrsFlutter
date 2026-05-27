import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../utils/searchProvider.dart';
import '../utils/userProvider.dart';

searchCollectionNewService(BuildContext context, String search) async {
  UserProvider userProvider = context.read<UserProvider>();
  SearchProvider searchProvider = context.read<SearchProvider>();
  var token = await searchProvider.getToken();
  var user = userProvider.username;
  await searchProvider.searchCollectionNew(token, user, search);
}

notSearchService(BuildContext context) async {
  SearchProvider searchProvider = context.read<SearchProvider>();
  await searchProvider.notSearch();
}