import 'package:bloc/bloc.dart';
import '../../core/helpers/supabase_link_helper.dart';
import 'link_state.dart';

class LinkCubit extends Cubit<LinkState> {
  final SupabaseLinkHelper linkHelper;
  final String userId;

  LinkCubit({required this.linkHelper, required this.userId}) : super(LinkInitial());

  Future<void> fetchLinks() async {
    emit(LinkLoading());
    try {
      final links = await linkHelper.fetchLinks() ;
      emit(LinkLoaded(links: links));
    } catch (e) {
      emit(LinkError(error: e.toString()));
    }
  }

  Future<void> addLink(Map<String, dynamic> data) async {
    emit(LinkLoading());
    try {
      await linkHelper.addLink(data);
      await fetchLinks();
    } catch (e) {
      emit(LinkError(error: e.toString()));
    }
  }

  Future<void> updateLink(String id, Map<String, dynamic> data) async {
    emit(LinkLoading());
    try {
      await linkHelper.updateLink(id, data);
      await fetchLinks();
    } catch (e) {
      emit(LinkError(error: e.toString()));
    }
  }

  Future<void> deleteLink(String id) async {
    emit(LinkLoading());
    try {
      await linkHelper.deleteLink(id);
      await fetchLinks();
    } catch (e) {
      emit(LinkError(error: e.toString()));
    }
  }
}
