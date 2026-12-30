// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class L10nEs extends L10n {
  L10nEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Aupa';

  @override
  String get today => 'Hoy';

  @override
  String get reminders => 'Recordatorios';

  @override
  String get muteHour => 'Silenciar 1 hora';

  @override
  String get unmute => 'Reanudar avisos';

  @override
  String mutedUntil(String time) {
    return 'En silencio hasta las $time';
  }

  @override
  String get kindStand => 'Ponerte de pie';

  @override
  String get kindWalk => 'Levantarte y andar';

  @override
  String get kindEyes => 'Descansar la vista';

  @override
  String get kindWater => 'Beber agua';

  @override
  String get kindStretch => 'Estirar';

  @override
  String get kindPosture => 'Revisar la postura';

  @override
  String noteStand(int minutes, int cm) {
    return '$minutes min de pie, mesa a $cm cm';
  }

  @override
  String get noteWalk => 'Un paseo de 2 minutos';

  @override
  String get noteEyes => '20 s mirando a 6 metros';

  @override
  String noteWater(int goal) {
    return '$goal vasos al día';
  }

  @override
  String get noteStretch => 'Cuello, hombros y muñecas';

  @override
  String get notePosture => 'Espalda apoyada, hombros sueltos';

  @override
  String get noteCustom => 'Tu propio recordatorio';

  @override
  String headStandIn(int minutes) {
    return 'Ponte de pie en $minutes min';
  }

  @override
  String get headStandNow => 'Toca ponerse de pie';

  @override
  String headSitIn(int minutes) {
    return 'Aguanta de pie $minutes min';
  }

  @override
  String get headSitNow => 'Toca sentarse';

  @override
  String headWalkIn(int minutes) {
    return 'Date un paseo en $minutes min';
  }

  @override
  String get headWalkNow => 'Toca dar un paseo';

  @override
  String get headOffHours => 'Por ahora has terminado';

  @override
  String get headMuted => 'Un rato de silencio';

  @override
  String get headStandOff => 'El aviso de pie está apagado';

  @override
  String bodyStand(int cm) {
    return 'Sube la mesa a $cm cm. Lo importante es cambiar de postura.';
  }

  @override
  String get bodySit =>
      'Reparte el peso entre las dos piernas. Te aviso cuando toque sentarse.';

  @override
  String get bodyWalk => 'A la ventana, a por agua o una vuelta corta.';

  @override
  String bodyOffHours(String time) {
    return 'Los avisos vuelven a las $time.';
  }

  @override
  String get bodyStandOff =>
      'Actívalo en Recordatorios para alternar entre silla y de pie.';

  @override
  String statusSitting(String time, int cm) {
    return 'En la silla desde las $time, mesa a $cm cm';
  }

  @override
  String statusStanding(String time, int cm) {
    return 'De pie desde las $time, mesa a $cm cm';
  }

  @override
  String get statusFixed => 'Mesa fija';

  @override
  String get actStanding => 'Ya estoy de pie';

  @override
  String get actSitting => 'Ya me he sentado';

  @override
  String get actWalked => 'Ya he andado';

  @override
  String get actSnooze => 'En 5 min';

  @override
  String get actSkip => 'Saltar';

  @override
  String get actDone => 'Hecho';

  @override
  String get soFar => 'Llevas hoy';

  @override
  String get water => 'Agua';

  @override
  String get eyes => 'Vista';

  @override
  String get stretching => 'Estirar';

  @override
  String get standingLabel => 'De pie';

  @override
  String get sittingLabel => 'En la silla';

  @override
  String get walks => 'Paseos';

  @override
  String get plannedLabel => 'Previsto';

  @override
  String get deskLabel => 'Mesa';

  @override
  String glassesOf(int count, int goal) {
    return '$count de $goal vasos';
  }

  @override
  String eyeBreaks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count descansos de 20 s',
      one: '1 descanso de 20 s',
      zero: 'Ningún descanso',
    );
    return '$_temp0';
  }

  @override
  String timesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
      zero: 'Todavía no',
    );
    return '$_temp0';
  }

  @override
  String get addGlass => 'Sumar vaso';

  @override
  String get restNow => 'Descansar';

  @override
  String get stretched => 'Ya he estirado';

  @override
  String durationMin(int minutes) {
    return '$minutes min';
  }

  @override
  String durationHourMin(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get dayTitle => 'Tu día, a la altura de la mesa';

  @override
  String dayLineLabel(String duration) {
    return 'Hoy llevas $duration de pie';
  }

  @override
  String get remindTitle => 'Qué te recuerdo';

  @override
  String get addReminder => 'Añadir recordatorio';

  @override
  String get newReminder => 'Nuevo recordatorio';

  @override
  String get reminderName => '¿Qué quieres que te recuerde?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get add => 'Añadir';

  @override
  String delete(String name) {
    return 'Eliminar $name';
  }

  @override
  String everyMinutes(int minutes) {
    return 'Cada $minutes min';
  }

  @override
  String frequencyOf(String name) {
    return 'Frecuencia: $name';
  }

  @override
  String get levelIcon => 'Icono';

  @override
  String get levelCard => 'Tarjeta';

  @override
  String get levelScreen => 'Pantalla';

  @override
  String get levelHelp =>
      'Icono solo cambia el icono de la barra o la bandeja. Tarjeta aparece en una esquina y nunca te quita el teclado. Pantalla cubre el monitor hasta que terminas o lo saltas.';

  @override
  String get whenTitle => 'Cuándo no te molesto';

  @override
  String get whenAway => 'Si ya me he levantado del ordenador';

  @override
  String get workHours => 'Horario de trabajo';

  @override
  String get from => 'Desde';

  @override
  String get to => 'Hasta';

  @override
  String get workDays => 'Días de trabajo';

  @override
  String get generalTitle => 'General';

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Idioma del sistema';

  @override
  String get launchAtLogin => 'Abrir al iniciar sesión';

  @override
  String get deskTitle => 'Tu mesa';

  @override
  String get welcomeTitle => 'Trabaja sin olvidarte de ti';

  @override
  String get welcomeBody =>
      'Aupa te avisa para beber, moverte, estirar y descansar la vista, y el resto del tiempo no molesta.';

  @override
  String get deskQuestion => '¿Cómo es tu mesa?';

  @override
  String get deskAdjustable => 'Regulable en altura';

  @override
  String get deskAdjustableNote => 'Te aviso para subirla y bajarla';

  @override
  String get deskFixed => 'Fija';

  @override
  String get deskFixedNote => 'Te propongo andar 2 minutos';

  @override
  String get sittingHeight => 'Altura en la silla (cm)';

  @override
  String get standingHeight => 'Altura de pie (cm)';

  @override
  String get heightRange => 'De 55 a 135';

  @override
  String get habitsQuestion => '¿Qué quieres que te recuerde?';

  @override
  String get changeLater =>
      'Podrás cambiar la frecuencia y el tipo de aviso cuando quieras.';

  @override
  String get start => 'Empezar el día';

  @override
  String get eyeTitle => 'Mira algo a 6 metros';

  @override
  String get eyeBody =>
      'Una ventana o el fondo de la sala sirven. Parpadea despacio y deja que los ojos se relajen.';

  @override
  String get eyeDoneTitle => 'Listo, vista descansada';

  @override
  String get seconds => 'segundos';

  @override
  String secondsLeft(int count) {
    return 'Quedan $count segundos';
  }

  @override
  String get backToWork => 'Volver al trabajo';

  @override
  String noticeStandBody(int minutes, int cm) {
    return 'Llevas $minutes min en la silla. Sube la mesa a $cm cm.';
  }

  @override
  String noticeSitBody(int minutes, int cm) {
    return 'Llevas $minutes min de pie. Baja la mesa a $cm cm.';
  }

  @override
  String get noticeWaterTitle => 'Toca beber agua';

  @override
  String noticeWaterBody(int count, int goal) {
    return 'Llevas $count de $goal vasos.';
  }

  @override
  String get noticeStretchTitle => 'Toca estirar';

  @override
  String get noticeStretchBody =>
      'Gira los hombros, inclina el cuello a cada lado y abre las manos.';

  @override
  String get noticePostureTitle => '¿Qué tal la postura?';

  @override
  String get noticeEyesTitle => 'Descansa la vista';

  @override
  String nextUp(int minutes) {
    return 'Lo siguiente, en $minutes min';
  }

  @override
  String get nextNow => 'Ahora';

  @override
  String get nothingNext => 'Nada pendiente';

  @override
  String inMinutes(int minutes) {
    return 'en $minutes min';
  }

  @override
  String addGlassCount(int count, int goal) {
    return 'Sumar vaso ($count/$goal)';
  }

  @override
  String get openApp => 'Abrir Aupa';

  @override
  String get quit => 'Salir de Aupa';

  @override
  String get closePanel => 'Cerrar';

  @override
  String durationHour(int hours) {
    return '$hours h';
  }

  @override
  String get headNoMoreToday => 'Por hoy no hay más cambios';
}
