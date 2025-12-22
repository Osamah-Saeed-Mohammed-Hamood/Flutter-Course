import 'package:get/get.dart';

import '../../modules/home/bindings/home_binding.dart';
import '../../modules/home/views/home_view.dart';

import '../../modules/counter_manual/bindings/counter_binding.dart';
import '../../modules/counter_manual/views/counter_view.dart';

import '../../modules/reactive_tasks/bindings/tasks_binding.dart';
import '../../modules/reactive_tasks/views/tasks_view.dart';

import '../../modules/getx_widget_demo/bindings/getx_demo_binding.dart';
import '../../modules/getx_widget_demo/views/getx_demo_view.dart';

import '../../modules/ui_tools/bindings/ui_tools_binding.dart';
import '../../modules/ui_tools/views/ui_tools_view.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.counterManual,
      page: () => const CounterView(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: Routes.reactiveTasks,
      page: () => const TasksView(),
      binding: TasksBinding(),
    ),
    GetPage(
      name: Routes.getxWidgetDemo,
      page: () => const GetXDemoView(),
      binding: GetXDemoBinding(),
    ),
    GetPage(
      name: Routes.uiTools,
      page: () => const UiToolsView(),
      binding: UiToolsBinding(),
    ),
  ];
}
