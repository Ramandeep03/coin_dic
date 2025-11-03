import 'package:coin_dic/bloc/pagination_bloc/pagination_event.dart';
import 'package:coin_dic/dependency_injectory.dart';
import 'package:coin_dic/features/coin_details/presentation/bloc/coin_detail_bloc/coin_detail_bloc.dart';
import 'package:coin_dic/features/coin_details/presentation/screens/coin_detail_screen.dart';
import 'package:coin_dic/features/home/domain/usecase/fetch_coin_usecase.dart';
import 'package:coin_dic/features/home/presentation/bloc/coin_bloc.dart';
import 'package:coin_dic/features/home/presentation/screens/home_screen.dart';
import 'package:coin_dic/utils/routes/route_path.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class Routes {
  static GoRouter routes = GoRouter(
    initialLocation: RoutePath.home,
    routes: [
      GoRoute(
        path: RoutePath.home,
        builder: (context, state) {
          return MultiBlocProvider(
            providers: [
              BlocProvider<CoinBloc>(
                create:
                    (context) =>
                        CoinBloc(fetchCoinUsecase: getIt<FetchCoinUsecase>())
                          ..add(PaginationFetch()),
              ),
            ],

            child: const HomeScreen(),
          );
        },
        routes: [
          GoRoute(
            path: "${RoutePath.coin}/:id",
            builder: (context, state) {
              final coinId =
                  int.tryParse(state.pathParameters['id'] as String) ?? 0;

              return BlocProvider(
                create:
                    (context) =>
                        CoinDetailBloc(getIt())
                          ..add(FetchCoinEvent(id: coinId)),
                child: CoinDetailScreen(),
              );
            },
          ),
        ],
      ),
    ],
  );
}
