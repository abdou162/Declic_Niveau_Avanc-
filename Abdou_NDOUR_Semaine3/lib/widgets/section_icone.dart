import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  static final Uri _telephone = Uri(scheme: 'tel', path: '+221330000000');
  static final Uri _courriel = Uri.parse(
    'mailto:contact@magazineinfos.sn?subject=${Uri.encodeComponent('Contact Magazine Infos')}',
  );

  Future<void> _ouvrir(
    BuildContext context,
    Uri uri,
    String messageEchec,
  ) async {
    final ouvert = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ouvert && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(messageEchec)));
    }
  }

  Future<void> _partager(BuildContext context) async {
    try {
      await Share.share(
        'Magazine Infos — l\'actualité expliquée par ses rédacteurs.',
        subject: 'Magazine Infos',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Impossible de partager : $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _IconeAction(
            icone: Icons.phone,
            libelle: 'Tél',
            onTap: () => _ouvrir(
              context,
              _telephone,
              'Aucune application téléphonique disponible.',
            ),
          ),
          _IconeAction(
            icone: Icons.mail,
            libelle: 'Mail',
            onTap: () => _ouvrir(
              context,
              _courriel,
              'Aucune application de messagerie disponible.',
            ),
          ),
          _IconeAction(
            icone: Icons.share,
            libelle: 'Partage',
            onTap: () => _partager(context),
          ),
        ],
      ),
    );
  }
}

class _IconeAction extends StatelessWidget {
  const _IconeAction({
    required this.icone,
    required this.libelle,
    required this.onTap,
  });

  final IconData icone;
  final String libelle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: const Color(0xFF6B1028),
              child: Icon(icone, color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(libelle),
          ],
        ),
      ),
    );
  }
}
