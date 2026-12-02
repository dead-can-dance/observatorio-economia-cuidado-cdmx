import 'package:flutter/material.dart';

import '../tema.dart';

/// Aviso de privacidad integral de MatchAssist (versión 1.0).
/// Cada párrafo es una cadena; las que empiezan con "• " se muestran como viñeta
/// y el texto entre ** ** se muestra en negritas. Para corregir el aviso basta con editar este archivo.
const avisoVersion = 'Versión 1.0 · Última actualización: 1 de diciembre de 2026';

class _Seccion {
  final String titulo;
  final List<String> bloques;
  const _Seccion(this.titulo, this.bloques);
}

const _introduccion = [
  'MatchAssist es una plataforma (app para Android, iOS y web) que conecta a personas que necesitan cuidado con '
      'personas cuidadoras de su misma zona en la Ciudad de México, y que registra las horas y el pago del cuidado. '
      'Este aviso te explica qué datos personales tratamos, para qué los usamos, con quién los compartimos, cómo los '
      'protegemos y cómo puedes ejercer tus derechos. Se emite conforme a la Ley Federal de Protección de Datos '
      'Personales en Posesión de los Particulares (en adelante, «la Ley»), publicada en el Diario Oficial de la '
      'Federación (DOF) el 20 de marzo de 2025.',
];

const _prototipo =
    '**Fase de prototipo.** MatchAssist es hoy un prototipo académico. Mientras dure la fase de pruebas te recomendamos '
    'usar datos de ejemplo. El pago es simulado: no se mueve dinero y no pedimos datos bancarios ni de tarjetas.';

const _secciones = <_Seccion>[
  _Seccion('1. Quién es responsable de tus datos', [
    '• **Responsable:** MatchAssist, S.A. de C.V.',
    '• **Domicilio:** Paseo de la Reforma 222, colonia Juárez, alcaldía Cuauhtémoc, código postal 06600, Ciudad de México.',
    '• **Departamento de Gobernanza y Contraloría de Datos:** es el área designada para atender tus solicitudes de '
        'derechos ARCO y tus dudas sobre este aviso (artículo 29 de la Ley).',
    '• **Correo de contacto:** privacidad_matchassist@gmail.com',
  ]),
  _Seccion('2. Qué datos personales tratamos', [
    'Solo pedimos lo necesario para vincularte con otra persona (artículo 12). Tú nos das estos datos directamente al usar la app.',
    '• **Nombre**, tal como lo escribas. Lo ven otras personas usuarias: aparece en las tarjetas y en las vinculaciones. '
        'Puedes usar solo tu nombre de pila.',
    '• **Correo electrónico.** Solo lo ve la persona con quien tengas una vinculación aceptada.',
    '• **Contraseña.** No la ve nadie. Guardamos solo una huella cifrada (hash scrypt con sal aleatoria): nadie, ni '
        'siquiera nosotros, puede leerla.',
    '• **Perfil:** «Necesito cuidado», «Puedo cuidar» o «Aliado u organización». Se refleja de forma indirecta en las funciones que usas.',
    '• **Zona:** alcaldía (clave INEGI de 5 dígitos) o AGEB (área estadística del INEGI). Es opcional. No se muestra: '
        'la tarjeta solo indica si la zona coincide.',
    '• **Servicio** (personas cuidadoras y organizaciones): tipo de cuidado, rango de tarifa por hora y disponibilidad '
        '(mañana, tarde, noche, fines de semana). Se ve en la tarjeta que ven quienes buscan cuidado.',
    '• **Solicitud** (quien necesita cuidado): tipo de cuidado, horario, zona y presupuesto mínimo y máximo por hora. '
        'La persona cuidadora a quien le envíes interés ve tu horario y tu presupuesto.',
    '• **Decisiones al deslizar:** «Me interesa» o «Pasar». «Me interesa» le llega a la persona cuidadora como solicitud '
        'de contacto; «Pasar» no lo ve nadie.',
    '• **Vinculaciones:** estado (pendiente, aceptada o rechazada) y fechas. Las ven las dos personas de la vinculación.',
    '• **Horas de cuidado:** fecha, número de horas, confirmación, tarifa acordada y total a pagar. Las ven las dos personas de la vinculación.',
    '• **Seguimiento:** «Todo va bien» o «Reportar un problema», con una nota libre opcional. Solo lo ve el equipo de MatchAssist.',
    '• **Evaluación:** calificación del 1 al 5 y un comentario opcional. No se muestra en la app.',
    '• **Registro de tu consentimiento:** que aceptaste este aviso, con fecha y hora. Se genera al registrarte y no lo ve nadie más.',
    '• **Datos técnicos:** dirección IP, fecha, hora y ruta consultada (registros del servidor), y el token de sesión '
        'guardado en tu dispositivo. Se generan al usar la app y no los ve nadie más.',
    '**Datos que NO pedimos:** dirección exacta, ubicación GPS, teléfono, CURP, RFC, identificación oficial (salvo para '
        'tramitar tus derechos ARCO, ver sección 9), fotografía, edad, género, datos bancarios o de tarjeta, ni '
        'diagnósticos o documentos médicos. La app no accede a tu cámara, micrófono, contactos ni ubicación.',
    '**Datos patrimoniales.** Tus tarifas o tu presupuesto por hora, las horas registradas y los montos del pago se '
        'refieren a tu patrimonio, así que los tratamos como datos patrimoniales. La Ley exige consentimiento expreso '
        'para este tipo de datos (artículo 7, párrafo quinto). Lo otorgas al marcar la casilla de aceptación al registrarte.',
    '**Datos personales sensibles.** No te pedimos datos sensibles. El tipo de cuidado se elige de una lista general '
        '(acompañamiento, apoyo en el hogar, preparación de comidas, traslados y cuidado nocturno) que no describe '
        'condiciones de salud. Son sensibles, entre otros, los datos sobre salud, origen étnico, creencias, opiniones '
        'políticas o preferencia sexual (artículo 2, fracción VI). Te pedimos no escribirlos en las notas ni en los '
        'comentarios, ni los tuyos ni los de la persona que recibe el cuidado. Si un reporte de problema llega a '
        'incluirlos, solo los usaremos para atender ese reporte. Si hay un riesgo para alguien, también los usaremos '
        'para actuar ante la emergencia (artículo 9, fracción V).',
    '**Datos de otras personas.** Si pides cuidado para otra persona, la app no te pide su nombre ni otros datos suyos. '
        'Si llegas a darnos información de ella (por ejemplo, en una nota), declaras que se lo hiciste saber o que la '
        'representas legalmente.',
  ]),
  _Seccion('3. Para qué usamos tus datos', [
    '**Finalidades necesarias.** Sin estas finalidades no podemos prestarte el servicio que pides al crear tu cuenta:',
    '• 1. Crear tu cuenta, verificar tu identidad al iniciar sesión y mantener tu sesión abierta.',
    '• 2. Publicar tu servicio (si cuidas) o tu solicitud (si necesitas cuidado).',
    '• 3. Calcular la compatibilidad entre solicitudes y servicios, y mostrarte las tarjetas de coincidencias (ver sección 7).',
    '• 4. Registrar tus decisiones al deslizar, para no volver a mostrarte el mismo perfil.',
    '• 5. Gestionar las vinculaciones y compartir tu correo solo cuando la persona cuidadora acepta.',
    '• 6. Registrar y confirmar las horas de cuidado, y calcular el pago (simulado en esta versión).',
    '• 7. Darte seguimiento con check-ins, reportes de problemas y evaluaciones; atender incidentes y cuidar tu seguridad.',
    '• 8. Identificar si tu solicitud viene de una zona prioritaria. Estas zonas las identificó el Observatorio de la '
        'Economía del Cuidado de la CDMX. La comparación se hace dentro de MatchAssist: no enviamos tus datos al Observatorio.',
    '• 9. Proteger la seguridad de la plataforma y detectar accesos indebidos.',
    '• 10. Atender tus solicitudes de derechos ARCO, cumplir obligaciones legales y atender requerimientos de autoridad.',
    '**Finalidades adicionales (puedes negarte).** Estas finalidades no son necesarias para el servicio. Si te niegas, '
        'puedes seguir usando MatchAssist igual:',
    '• a. Elaborar estadísticas y estudios académicos sobre el trabajo de cuidado en la Ciudad de México (por ejemplo, '
        'horas de cuidado remuneradas por alcaldía). Siempre usaremos datos agregados y disociados, es decir, que no permiten identificarte.',
    '• b. Invitarte por correo a encuestas o entrevistas voluntarias para mejorar MatchAssist.',
    '**Cómo negarte:** deja sin marcar la casilla «Acepto los usos adicionales» al registrarte. También puedes escribir '
        'en cualquier momento a privacidad_matchassist@gmail.com con el asunto «Negativa a finalidades adicionales». '
        'Tu negativa nunca será motivo para negarte el servicio.',
    'No usamos tus datos para publicidad, no los vendemos ni los rentamos, y no hacemos perfiles comerciales con ellos. '
        'Si en el futuro quisiéramos usarlos para una finalidad distinta de las de este aviso, te pediremos de nuevo '
        'tu consentimiento (artículo 11).',
  ]),
  _Seccion('4. Con quién compartimos tus datos (transferencias)', [
    'Por la naturaleza del servicio, algunos de tus datos los ven otras personas usuarias. Estos son todos los casos:',
    '• **La persona cuidadora o la familia con quien buscas coincidir** recibe tu nombre, tipo de cuidado, rango de '
        'tarifa o presupuesto, horario o disponibilidad, y puntaje de compatibilidad con sus criterios, para que cada '
        'parte decida si le conviene vincularse. No necesita tu consentimiento: es necesaria para cumplir la relación '
        'jurídica que tienes con nosotros como persona usuaria (artículo 36, fracción VII).',
    '• **La persona con quien tienes una vinculación aceptada** recibe tu correo electrónico, para que se pongan de '
        'acuerdo para el primer encuentro. Sí necesita tu consentimiento: lo das cada vez que deslizas «Me interesa» o tocas «Aceptar».',
    '• **Autoridades competentes** reciben los datos que pidan, para cumplir una ley o un tratado, colaborar con la '
        'procuración o administración de justicia, o defender un derecho en un juicio. No necesita tu consentimiento '
        '(artículo 36, fracciones I, V y VI).',
    '**Cláusula de transferencia (artículo 35).** Al deslizar «Me interesa» (si necesitas cuidado) o al tocar «Aceptar» '
        '(si cuidas), aceptas expresamente que tu correo electrónico se transfiera a esa persona, y solo a ella. Si no lo '
        'aceptas, no envíes interés o rechaza la solicitud: tu correo no se compartirá. Quien recibe tu correo solo puede '
        'usarlo para coordinar el cuidado acordado.',
    'Fuera de estos casos no transferimos tus datos personales.',
  ]),
  _Seccion('5. Proveedores de tecnología y almacenamiento fuera de México', [
    'Para funcionar, MatchAssist usa proveedores que alojan la app y sus datos. Los que tratan datos por nuestra cuenta '
        'son personas encargadas: comunicarles tus datos no es una transferencia (artículo 2, fracciones XII y XX). '
        'Tus datos se alojan fuera de México.',
    '• **Render Services, Inc.** (Estados Unidos): aloja el servidor de MatchAssist y su base de datos.',
    '• **GitHub, Inc. (GitHub Pages)** (Estados Unidos): aloja la versión web de la app; registra la dirección IP de quien la visita, por seguridad.',
    '• **Google LLC (Google Fonts)** (Estados Unidos): la app descarga su tipografía desde servidores de Google, que '
        'reciben tu dirección IP y datos técnicos de tu navegador o dispositivo.',
    'Si instalas la app desde Google Play o la App Store, esas tiendas tratan tus datos conforme a sus propios avisos '
        'de privacidad, que son independientes de este.',
  ]),
  _Seccion('6. Cómo protegemos tus datos', [
    'Mantenemos medidas de seguridad administrativas, técnicas y físicas (artículo 18):',
    '• Las contraseñas se guardan con scrypt y sal aleatoria, nunca en texto legible.',
    '• Las sesiones usan tokens que vencen a los 60 minutos.',
    '• La comunicación entre la app y el servidor viaja cifrada (HTTPS).',
    '• El acceso está controlado por perfil y por vinculación. Solo las dos personas de una vinculación ven sus horas, su seguimiento y su contacto.',
    '• Tu correo permanece oculto hasta que la vinculación se acepta.',
    '• La zona se guarda por alcaldía o AGEB, nunca como dirección exacta.',
    '• Pruebas automáticas verifican las reglas de privacidad antes de cada cambio, por ejemplo que las tarjetas nunca incluyan el correo.',
    '• Todas las personas que intervienen en el tratamiento guardan confidencialidad, aun después de terminar su relación con MatchAssist (artículo 20).',
    'Si ocurre una vulneración de seguridad que afecte de forma significativa tus derechos patrimoniales o morales, te '
        'lo informaremos de inmediato por correo (artículo 19). Te diremos qué pasó, qué datos se vieron afectados y qué '
        'puedes hacer para protegerte.',
    '**Consejo:** si usas MatchAssist en un equipo compartido, cierra tu sesión con el botón «Salir».',
  ]),
  _Seccion('7. Cómo calculamos la compatibilidad', [
    'MatchAssist ordena y filtra las tarjetas con reglas fijas y públicas. No usa inteligencia artificial ni modelos entrenados con tus datos:',
    '• **Tipo de cuidado (20 puntos):** debe coincidir. Si no coincide, el perfil no se muestra.',
    '• **Zona (hasta 40 puntos):** misma AGEB, 40. Misma alcaldía, 25. Falta el dato, 10. Otra alcaldía: el perfil no se muestra.',
    '• **Precio (hasta 40 puntos):** la tarifa máxima cabe en el presupuesto, 40. Los rangos se traslapan solo en parte, 25. No se traslapan: el perfil no se muestra.',
    '• **Horario (0 puntos):** solo informativo.',
    'El sistema no evalúa tu personalidad, tu salud, tu situación económica ni tu comportamiento. Cada tarjeta muestra '
        'la sección «Por qué coincide», con los criterios que se cumplieron. La decisión de vincularse siempre la toman '
        'las personas: quien necesita cuidado desliza y la persona cuidadora acepta o rechaza.',
    'Este filtro decide qué perfiles se muestran a quién. Si consideras que te afecta de manera significativa, puedes '
        'ejercer tu derecho de oposición a este tratamiento automatizado (artículo 26, fracción II). Además, aunque la '
        'Ley no lo exige, puedes pedir que una persona de nuestro equipo revise tu caso. Escribe a privacidad_matchassist@gmail.com.',
  ]),
  _Seccion('8. Cuánto tiempo conservamos tus datos', [
    '• Mientras tu cuenta esté activa.',
    '• Si pides cancelar tu cuenta: primero bloqueamos tus datos. Bloquear significa que los conservamos sin usarlos, y '
        'solo los indispensables para atender responsabilidades derivadas del servicio, como las horas y los pagos. El '
        'bloqueo dura lo que el plazo de prescripción legal de esas responsabilidades. Después los suprimimos y te avisamos (artículos 10 y 24).',
    '• Copias de identificación recibidas para un trámite ARCO: las eliminamos al terminar el trámite.',
    '• Registros técnicos del servidor: solo por el periodo breve que el proveedor de alojamiento los conserva. No los usamos para perfilarte.',
    '• **Fase de prototipo:** borraremos todos los datos de la fase de pruebas a más tardar el 30 de junio de 2027.',
  ]),
  _Seccion('9. Tus derechos ARCO', [
    'Tienes derecho a:',
    '• **Acceso:** saber qué datos tuyos tenemos y cómo los tratamos.',
    '• **Rectificación:** corregirlos si son inexactos, están incompletos o no están actualizados.',
    '• **Cancelación:** pedir que los eliminemos de nuestros registros.',
    '• **Oposición:** pedir que dejemos de usarlos por una causa legítima, o cuando se trate del tratamiento automatizado de la sección 7.',
    'Ejercer uno de estos derechos no impide ejercer otro (artículo 21).',
    '**Cómo presentar tu solicitud.** Escribe a privacidad_matchassist@gmail.com con el asunto «Solicitud ARCO». Tu solicitud debe incluir (artículo 28):',
    '• 1. Tu nombre y el correo o domicilio donde quieres recibir la respuesta.',
    '• 2. Un documento que acredite tu identidad: credencial para votar, pasaporte o cédula profesional. Puedes tachar '
        'los datos que no sean necesarios, como la CURP. Si actúa una persona representante, envía también su '
        'identificación y el documento que acredite la representación: un instrumento público o una carta poder firmada ante dos testigos.',
    '• 3. La descripción clara de los datos sobre los que quieres ejercer tu derecho. No es necesaria si pides acceso.',
    '• 4. El derecho que quieres ejercer o lo que pides.',
    '• 5. Cualquier dato que nos ayude a localizar tu información, como el correo de tu cuenta y tu perfil.',
    'Si pides una rectificación, indica qué hay que corregir y adjunta la documentación que lo respalde (artículo 30).',
    '**Plazos (artículo 31).** Te responderemos en un máximo de 20 días hábiles desde que recibamos tu solicitud. Si '
        'procede, la haremos efectiva dentro de los 15 días hábiles siguientes. Ambos plazos pueden ampliarse una sola '
        'vez por un periodo igual, si las circunstancias lo justifican y te lo explicamos. La Ley cuenta estos plazos en '
        'días hábiles (artículo 2, fracción VIII).',
    '**Costo (artículo 34).** El trámite es gratuito. Si pides acceso, te entregaremos tus datos por correo en formato electrónico, sin costo.',
    'Si negamos tu solicitud en alguno de los casos del artículo 33 (por ejemplo, si no se acredita la identidad), te '
        'explicaremos el motivo por el mismo medio. Algunos datos podríamos no poder cancelarlos de inmediato, en los '
        'casos del artículo 25, por ejemplo si los exige una ley.',
    'Si no estás de acuerdo con la respuesta, o si no te respondemos a tiempo, puedes iniciar un procedimiento de '
        'protección de derechos ante la Secretaría Anticorrupción y Buen Gobierno (artículo 40). Si te respondimos, '
        'tienes 15 días hábiles desde que te comuniquemos la respuesta. Si no te respondimos, puedes presentarlo en '
        'cuanto venza el plazo que teníamos para hacerlo.',
  ]),
  _Seccion('10. Cómo revocar tu consentimiento', [
    'Puedes revocar en cualquier momento el consentimiento que nos diste, sin efectos retroactivos (artículo 7, último '
        'párrafo). Usa el mismo medio y los mismos requisitos de la sección 9, con el asunto «Revocación del '
        'consentimiento». Te responderemos en los mismos plazos.',
    'Las finalidades necesarias de la sección 3 son indispensables para prestarte el servicio. Si revocas tu '
        'consentimiento para ellas, cancelaremos tu cuenta.',
  ]),
  _Seccion('11. Cómo limitar el uso o la divulgación de tus datos', [
    '• Niégate a las finalidades adicionales (sección 3). Registramos tu negativa en un listado interno de exclusión.',
    '• Decide con quién se comparte tu correo: solo se comparte con las personas a quienes envías interés o a quienes aceptas.',
    '• Usa «Pasar» para descartar un perfil, y «Rechazar» para no vincularte con alguien.',
    '• No escribas datos personales en las notas ni en los comentarios.',
    '• Pide que tu servicio o tu solicitud dejen de mostrarse escribiendo a privacidad_matchassist@gmail.com.',
  ]),
  _Seccion('12. Cookies y tecnologías similares', [
    'MatchAssist no usa cookies, ni herramientas de analítica, ni publicidad, ni rastreo entre aplicaciones o sitios.',
    'Solo guardamos en tu dispositivo el token de tu sesión (en el almacenamiento local de la app o del navegador), '
        'para que no tengas que escribir tu contraseña cada vez. El token se borra al tocar «Salir» y deja de funcionar '
        'a los 60 minutos. Sobre la tipografía que la app descarga de Google, ver la sección 5.',
  ]),
  _Seccion('13. Personas menores de edad y personas que reciben cuidado', [
    'MatchAssist es solo para personas mayores de 18 años. Si la persona que necesita cuidado es menor de edad o '
        'requiere apoyo para tomar decisiones, la cuenta debe abrirla la persona adulta responsable de ella (madre, '
        'padre, tutor o persona de apoyo), que actúa en su representación. MatchAssist no pide datos de la persona que recibe el cuidado.',
  ]),
  _Seccion('14. Cambios a este aviso', [
    'Podemos modificar este aviso por cambios en la Ley, en el servicio o en nuestras prácticas. La versión vigente '
        'siempre estará disponible en la app (pantalla de registro y menú de la cuenta), con su fecha de actualización '
        'al inicio. También puedes pedirla en cualquier momento a privacidad_matchassist@gmail.com.',
    'Si el cambio es sustancial, te avisaremos antes de aplicarlo con un mensaje en la app la siguiente vez que entres '
        'y un correo a tu dirección registrada. Si el cambio agrega finalidades nuevas, te pediremos de nuevo tu consentimiento (artículo 11).',
  ]),
  _Seccion('15. Tu consentimiento', [
    'Al marcar la casilla «Acepto el aviso de privacidad» y crear tu cuenta, otorgas tu '
        'consentimiento expreso por medios electrónicos (artículo 7, párrafo segundo), incluido el consentimiento para '
        'los datos patrimoniales. Guardamos la fecha y la hora en que lo diste.',
  ]),
  _Seccion('16. Autoridad y marco legal', [
    'Si consideras que tu derecho a la protección de datos personales fue lesionado, puedes acudir a la Secretaría '
        'Anticorrupción y Buen Gobierno, autoridad en la materia desde 2025 (artículos 2, fracción XV, y 38 a 40 de la Ley).',
    'Este aviso se apega a:',
    '• La Constitución Política de los Estados Unidos Mexicanos: artículo 6, apartado A, fracción II, y artículo 16, párrafo segundo.',
    '• La Ley Federal de Protección de Datos Personales en Posesión de los Particulares (DOF 20-03-2025; última reforma DOF 14-11-2025).',
    '• Su Reglamento (DOF 21-12-2011), en lo que no se oponga a la Ley vigente.',
    '• Los Lineamientos del Aviso de Privacidad (DOF 17-01-2013), como referencia de buena práctica.',
    '• El Convenio 108 del Consejo de Europa para la protección de las personas con respecto al tratamiento automatizado '
        'de datos de carácter personal, y su Protocolo Adicional, de los que México es parte desde 2018.',
  ]),
];

/// Convierte "**negritas**" en TextSpans.
List<TextSpan> _conNegritas(String texto) {
  final partes = texto.split('**');
  return [
    for (var i = 0; i < partes.length; i++)
      if (partes[i].isNotEmpty) TextSpan(text: partes[i], style: i.isOdd ? const TextStyle(fontWeight: FontWeight.w800) : null),
  ];
}

Widget _bloque(String t) {
  const base = TextStyle(fontSize: 14.5, height: 1.45, color: Colores.tinta);
  final esVineta = t.startsWith('• ');
  final texto = esVineta ? t.substring(2) : t;
  return Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: esVineta
        ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Padding(
                padding: EdgeInsets.only(left: 4, right: 8, top: 1),
                child: Text('•', style: TextStyle(fontSize: 14.5, color: Colores.verde, fontWeight: FontWeight.w800))),
            Expanded(child: Text.rich(TextSpan(style: base, children: _conNegritas(texto)))),
          ])
        : Text.rich(TextSpan(style: base, children: _conNegritas(texto))),
  );
}

/// Texto completo del aviso (título, introducción y secciones). Lo usan la pantalla completa y la vista previa.
class ContenidoAviso extends StatelessWidget {
  const ContenidoAviso({super.key});

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Aviso de privacidad integral de MatchAssist',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colores.tinta)),
        const SizedBox(height: 4),
        const Text(avisoVersion, style: TextStyle(fontSize: 13, color: Colores.apagado)),
        const SizedBox(height: 14),
        for (final p in _introduccion) _bloque(p),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colores.menta,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colores.borde),
          ),
          child: Text.rich(TextSpan(
              style: const TextStyle(fontSize: 14, height: 1.45, color: Colores.tinta),
              children: _conNegritas(_prototipo))),
        ),
        for (final s in _secciones) ...[
          Padding(
            padding: const EdgeInsets.only(top: 18, bottom: 8),
            child: Text(s.titulo,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colores.verdeProfundo)),
          ),
          for (final b in s.bloques) _bloque(b),
        ],
      ]);
}

/// Pantalla completa con el aviso de privacidad integral.
class PantallaAviso extends StatefulWidget {
  const PantallaAviso({super.key});

  @override
  State<PantallaAviso> createState() => _PantallaAvisoState();
}

class _PantallaAvisoState extends State<PantallaAviso> {
  final _desplaz = ScrollController();

  @override
  void dispose() {
    _desplaz.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colores.fondo,
        appBar: AppBar(
          title: const Text('Aviso de privacidad'),
          backgroundColor: Colores.fondo,
          foregroundColor: Colores.tinta,
          elevation: 0,
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Scrollbar(
                controller: _desplaz,
                thumbVisibility: true,
                child: ListView(
                    controller: _desplaz,
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                    children: const [ContenidoAviso()]),
              ),
            ),
          ),
        ),
      );
}
