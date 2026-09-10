import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DialogBot {
  getResponseAndAnswers(String question) {
    switch (question) {
      //1.Sorular
      case 'creating_a_portfolio':
        return {
          'question': 'choose_your_risk_range',
          'answer': ['low'.tr(), 'middle'.tr(), 'high'.tr()],
          'icon': [Icons.add, Icons.add, Icons.add]
        };
      case 'stock_technical_data':
        return {
          'question': 'which_stock_would_you_like_to_know_its technical_data',
          'answer': ['crypto'.tr(), 'BIST100', 'Nasdaq'],
          'icon': [Icons.add, Icons.add, Icons.add]
        };
      case 'financial_advice':
        return {
          'question':
              'can_you_enter_the_approximate_value_of your_total_budget_for_financial_advice',
          'answer': ['0-10.000 TL', '10.000-100.000 TL', '100.000 TL +'],
          'icon': [Icons.add, Icons.abc_outlined, Icons.add]
        };
      //2.Sorular
      case 'Ayarlar1':
        return {
          'question':
              'Finansal tavsiye için toplam bütçenin yaklaşık değerini girebilir misin ?',
          'answer': ['Ayarlar naptı', 'Ayarlar naptı2'],
          'icon': [Icons.add, Icons.abc_outlined]
        };
      case 'Ayarlar2':
        return {
          'question': 'Ayarlar2?',
          'answer': ['Ayarlar naptı2', 'Ayarlar naptı'],
          'icon': [Icons.add, Icons.abc_outlined]
        };
      case 'Olcay şahan1':
        return {
          'question': 'Olcay şahan1?',
          'answer': ['Olcay şahan mı 1', 'Olcay şahan mı 2'],
          'icon': [Icons.add, Icons.abc_outlined]
        };
      case 'Olcay şahan2':
        return {
          'question': 'Olcay şahan2?',
          'answer': ['Olcay şahan mı 2', 'Olcay şahan mı 1'],
          'icon': [Icons.add, Icons.abc_outlined]
        };
      case 'inrepo1':
        return {
          'question': 'inrepo1?',
          'answer': ['inrepo mu1', 'inrepo1 mu2'],
          'icon': [Icons.add, Icons.abc_outlined]
        };
      case 'inrepo2':
        return {
          'question': 'inrepo1?',
          'answer': ['inrepo1 mu2', 'inrepo1 mu2'],
          'icon': [Icons.add, Icons.abc_outlined]
        };
      //3.Sorular
      case 'inrepo mu2':
        return {
          'question': 'inrepo mu2?',
          'answer': ['inrepo mu2 soru1', 'inrepo mu2 soru2'],
          'icon': [Icons.add, Icons.abc_outlined]
        };
      case 'inrepo1 mu2':
        return {
          'question': 'inrepo2 azdımı?',
          'answer': ['inrepo2 azdımı soru1', 'inrepo2 azdımı soru2'],
          'icon': [Icons.add, Icons.abc_outlined]
        };
    }
  }
}
