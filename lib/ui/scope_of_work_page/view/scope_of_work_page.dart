import 'package:ai_business_analyst/ui/components/app_textfield_widget.dart';
import 'package:ai_business_analyst/ui/scope_of_work_page/cubit/scope_of_work_cubit.dart';
import 'package:ai_business_analyst/ui/scope_of_work_page/cubit/scope_of_work_state.dart';
import 'package:ai_business_analyst/ui/scope_of_work_page/view/section_widget.dart';
import 'package:ai_business_analyst/ui/scope_page/draggable.dart';
import 'package:ai_business_analyst/utils/string_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScopeOfWorkPage extends StatefulWidget {
  const ScopeOfWorkPage({super.key});

  @override
  State<ScopeOfWorkPage> createState() => _ScopeOfWorkPageState();
}

class _ScopeOfWorkPageState extends State<ScopeOfWorkPage> {
  late final ScopeOfWorkCubit _cubit = context.read<ScopeOfWorkCubit>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(26.0),
            ),
            child: SingleChildScrollView(
              child: Flexible(
                child: Column(
                  children: [
                    BlocBuilder<ScopeOfWorkCubit, ScopeOfWorkState>(
                      builder: (context, state) {
                        return Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppTextfieldWidget(
                                  title: 'Project Name',
                                  initialText: state.name ?? emptyString,
                                  onChanged: (text) {
                                    _cubit.updateScopeName(text ?? emptyString);
                                  },
                                ),
                                AppTextfieldWidget(
                                  title: 'Project Description',
                                  initialText: state.description ?? emptyString,
                                  maxLines: 5,
                                  onChanged: (text) {
                                    _cubit.updateScopeDescription(
                                        text ?? emptyString);
                                  },
                                ),
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: state.sections.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    final section = state.sections[index];

                                    return SectionWidget(
                                      id: section.id,
                                      initialName: section.name,
                                      initialDesc: section.description,
                                      onNameChanged: (text) {
                                        _cubit.updateSectionName(
                                            text ?? emptyString, index);
                                      },
                                      onDescChanged: (text) {
                                        _cubit.updateSectionDescription(
                                            text ?? emptyString, index);
                                      },
                                      onTapCross: () {
                                        _cubit.onTapRemoveSection(index);
                                      },
                                    );
                                  },
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      _cubit.onTapAddSection();
                                    },
                                    child: const Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 8),
                                      child: Row(
                                        children: [
                                          Spacer(),
                                          Text('Add Section'),
                                          Spacer()
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  child: ElevatedButton(
                                    onPressed: state.sections.isNotEmpty
                                        ? () {
                                            Navigator.of(context).push(
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const GridGalleryExample(),
                                              ),
                                            );
                                          }
                                        : null,
                                    child: const Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 8),
                                      child: Row(
                                        children: [
                                          Spacer(),
                                          Text('Submit'),
                                          Spacer()
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
