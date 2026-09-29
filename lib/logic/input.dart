import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'calculation.dart';

class Input {
    static var calculation_list = [];
    static final ValueNotifier<String> calculation_list_str = ValueNotifier<String>(calculation_list.toString());

    static add_item(dynamic item) {
        if (item is String && item == '=') {
            if (calculation_list.isEmpty) {return;}
            
            if (!(calculation_list[calculation_list.length - 1] is int)) {
                return;
            }

            Calculation.calculate_divider(calculation_list);
            //calculation_list.clear();

            return;
        }

        if (item is String && item == 'delete') {
          if (calculation_list.isEmpty) {
          } else {
            calculation_list.removeAt(calculation_list.length - 1);
            calculation_list_str.value = calculation_list.toString();
          }

          return;
        }

        if (item is String && item == 'AC') {
          if (calculation_list.isEmpty) {
          } else {
            calculation_list.clear();
            calculation_list_str.value = calculation_list.toString();
          }

          Calculation.update_result(0);

          return;
        }

        if (item is String && item == 'PlusMinus') {
            if (calculation_list.isEmpty) {return;}

            List combined = Calculation.combined_list(calculation_list);

            var a = combined[combined.length - 1];

            if (a < 0) {
                var result = a.abs();

                bool isString = false;
                int i = calculation_list.length - 1;

                List out = [];

                while (!isString && i >= 0) {
                    if (calculation_list[i] is String) {
                        isString = true;
                        break;
                    }

                    out.add(calculation_list[i]);
                    i--;
                }

                print(i);
                print(out);

                int d;

                if (i <= -1) {
                    d = i + 1;
                } else {
                    d = i;
                }

                calculation_list.replaceRange(d, calculation_list.length, [result]);
                calculation_list_str.value = calculation_list.toString();
            } else if (a > 0) {
                var result = -a;

                calculation_list.replaceRange(calculation_list.length - 1, calculation_list.length, [result]);
                calculation_list_str.value = calculation_list.toString();
            }


            return;
        }

        print(item);

        if (item is String && !calculation_list.isEmpty) {
            if (item == calculation_list[calculation_list.length - 1]) {
                return;
            }
        }

        if ((calculation_list.isEmpty && item is String) && (item == '*' || item == '/')) {
            return;
        }

        calculation_list.add(item);
        calculation_list_str.value = calculation_list.toString();

        print(calculation_list);

        return;
    }
}