import 'package:ai_business_analyst/utils/string_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'scope_of_work_state.dart';

class ScopeOfWorkCubit extends Cubit<ScopeOfWorkState> {
  ScopeOfWorkCubit() : super(const ScopeOfWorkState());

  void updateScopeName(String name) {
    emit(
      ScopeOfWorkState(
        name: name,
        description: state.description,
        sections: state.sections,
      ),
    );
  }

  void updateScopeDescription(String description) {
    emit(
      ScopeOfWorkState(
        name: state.name,
        description: description,
        sections: state.sections,
      ),
    );
  }

  void onTapAddSection() {
    emit(
      ScopeOfWorkState(
        name: state.name,
        description: state.description,
        sections: state.sections.toList()
          ..add(
            ScopeOfWorkSection(
              id: state.sections.length,
              name: emptyString,
              description: emptyString,
            ),
          ),
      ),
    );
  }

  void updateSectionName(String name, int index) {
    final updatedSections = state.sections;
    updatedSections[index].name = name;

    emit(
      ScopeOfWorkState(
        name: state.name,
        description: state.description,
        sections: updatedSections.toList(),
      ),
    );
  }

  void updateSectionDescription(String description, int index) {
    final updatedSections = state.sections;
    updatedSections[index].description = description;

    emit(
      ScopeOfWorkState(
        name: state.name,
        description: state.description,
        sections: updatedSections.toList(),
      ),
    );
  }

  void onTapRemoveSection(int index) {
    emit(
      ScopeOfWorkState(
        name: state.name,
        description: state.description,
        sections: state.sections.toList()..removeAt(index),
      ),
    );
  }
}
