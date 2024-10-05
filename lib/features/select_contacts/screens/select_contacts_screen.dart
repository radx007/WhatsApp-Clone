import 'package:flutter/material.dart';
import 'package:flutter_contacts/contact.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsclone/common/widgets/error.dart';
import 'package:whatsclone/common/widgets/loader.dart';
import 'package:whatsclone/features/select_contacts/controller/select_contact_controller.dart';

class SelectContactsScreen extends ConsumerWidget {
  static const routeName = '/select-contact';
  const SelectContactsScreen({super.key});

  void selectContact(
      WidgetRef ref, Contact selectedContact, BuildContext context) {
    ref
        .read(selectedContactControllerProvider)
        .selectContact(selectedContact, context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select contact'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.search,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.more_vert,
            ),
          ),
        ],
      ),
      body: ref.watch(getContactsProvider).when(
          data: (contactList) => ListView.builder(
                itemCount: contactList.length,
                itemBuilder: (ctx, index) {
                  final contact = contactList[index];
                  return InkWell(
                    onTap: () => selectContact(ref, contact, ctx),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: Text(
                          contact.displayName,
                          style: const TextStyle(
                            fontSize: 18,
                          ),
                        ),
                        leading: CircleAvatar(
                          backgroundImage: contact.photo == null
                              ? const NetworkImage(
                                  'https://scontent.fczl2-2.fna.fbcdn.net/v/t39.30808-6/461553353_1105944367558248_2630453888469953400_n.jpg?stp=dst-jpg_p526x296&_nc_cat=1&ccb=1-7&_nc_sid=833d8c&_nc_eui2=AeGqfN-tdiDWt81jZk7UOyH7j2MAsivl4uiPYwCyK-Xi6F4qMLgtYuzE3bCgeguL-DZ3cnW8QsbcBB9PRiV1G6wJ&_nc_ohc=1H8vtiIVaaIQ7kNvgFeFTyn&_nc_ht=scontent.fczl2-2.fna&_nc_gid=AG85bK8aGl6DrLXSsdu_CWN&oh=00_AYA1W67gNj3MjTQUuwDnAqfA3Q7M2SWt4ypBk3AbYfhf-w&oe=67043E35',
                                )
                              : MemoryImage(contact.photo!),
                          radius: 30,
                        ),
                      ),
                    ),
                  );
                },
              ),
          error: (err, trace) => ErrorScreen(
                error: err.toString(),
              ),
          loading: () => const Loader(
                size: 50,
              )),
    );
  }
}
