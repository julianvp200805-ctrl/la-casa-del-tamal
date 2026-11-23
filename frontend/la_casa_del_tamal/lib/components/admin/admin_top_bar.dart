import 'package:flutter/material.dart';
import 'package:frontend/core/colores.dart';

/// Ícono de perfil con menú dinámico. Se usa en el home (sin
/// etiqueta) y en la barra superior de las demás pantallas (con "ADMIN").
class AdminPerfil extends StatelessWidget {
  final bool mostrarEtiqueta;
  const AdminPerfil({super.key, this.mostrarEtiqueta = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => shellScaffoldKey.currentState?.openEndDrawer(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.account_circle_outlined, color: AppEstilos.verdeBoton, size: 34),
          if (mostrarEtiqueta)
            const Padding(
              padding: EdgeInsets.only(top: 4),
              child: Text('ADMIN', style: TextStyle(color: AppEstilos.verdeBoton, fontSize: 12, fontFamily: 'serif', letterSpacing: 0.5)),
            ),
        ],
      ),
    );
  }
}

/// Barra superior: perfil + ADMIN a la derecha (sin flecha de volver,
/// porque estas pantallas son pestañas del shell).
class AdminTopBar extends StatelessWidget {
  const AdminTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(12, 12, 24, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [AdminPerfil()],
      ),
    );
  }
}
