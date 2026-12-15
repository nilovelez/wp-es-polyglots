# Propuestas para la guía de traductores y el glosario

Criterios de coherencia que han salido en las rondas de revisión y que no están (o no están igual) en la [Guía de traductores del equipo de WordPress España](https://es.wordpress.org/team/handbook/traducciones/guia/) ni en el glosario oficial de translate.wordpress.org. El revisor los propone al equipo para actualizar las guías generales, que son las que usa todo el mundo.

Mientras no se publiquen, se aplican desde `guide-exceptions.md` y `glossary-overrides.csv`. Cuando una propuesta se publique, se marca como publicada y su copia local se quita o se ajusta para que coincida con el texto oficial.

Documento para los moderadores: [Propuestas de cambio al glosario es_ES](https://claude.ai/artifact/8JUkHKheM5j3NHLAtywhcs).

Estados: **pendiente** (sin proponer) · **propuesta** (enviada al equipo) · **aprobada** · **publicada** · **descartada**.

## Glosario

| Término | Glosario actual | Propuesta | Origen | Estado |
|---|---|---|---|---|
| *meta title*, *meta description* | «meta title», «meta description» (no traducir) | «meta título», «meta descripción» | Ronda 11 (AI Blog Writer, #144, #145, #282, #285) | descartada |
| *two-factor authentication* | *two-factor* = «dos pasos»; *authentication* = «identificación» (sin entrada para la expresión) | Añadir la expresión: «identificación en dos pasos»; la sigla 2FA se deja | Ronda 13 (ReportedIP Hive, unas 70 cadenas con «autenticación de dos factores») | publicada |
| *whitelist* | Sin entrada | Sustantivo: «lista blanca». Verbo (*to whitelist*): «añadir a los admitidos»; *whitelisted*: «admitido» | Ronda 13 (ReportedIP Hive, 36 cadenas) | publicada |
| *clear* | «vaciar» (verbo) | Añadir nota: para dejar de aplicar un filtro, «quitar» o «limpiar» (*Clear filters* = «Quitar filtros»); «vaciar» es para contenidos (papelera, caché); para un dibujo, un campo o elementos sueltos, «borrar». En `glossary-overrides.csv` | Rondas 14, 16, 73 y 75 | publicada |
| *media item* / *media file* | *media* = «medios» | Añadir: «archivo de medios» (no «archivo multimedia»). En `glossary-overrides.csv` | Ronda 07 (WP Branches for Post, #28, #70) | publicada |
| *supported* | «compatible» | Añadir nota: cuando no habla de compatibilidad (p. ej., *supported conflict*, un conflicto que el plugin sabe resolver), se traduce por el sentido. En `glossary-overrides.csv` | Ronda 08 (#2) | publicada |
| *endpoint* | «variable» | Revisar: «variable» solo vale para los *endpoints* de WooCommerce (el revisor); en «REST endpoints» o una API, «rutas» o se deja «endpoint». En `glossary-overrides.csv` | Rondas 07 (#82), 13, 20, 40 y 41 | publicada |
| *Dashboard*, *role* | «Escritorio», «perfil» | Añadir nota: son los nombres de WordPress. Los roles de un servicio externo usan el nombre de su interfaz en español («rol: Lector» en GA4); su *dashboard*, preferentemente «panel», aunque «escritorio» también vale. En `glossary-overrides.csv` | Rondas 10, 14, 15, 19 y 20 | publicada |
| *recurring* | «periódico». Nota: «NO usar recurrente» | Cambiar la nota: se prefiere «periódico», pero «recurrente» también se acepta (no es motivo de rechazo) | Ronda 21 (Gratora, unas 125 cadenas) | publicada |
| *scope* | «extensión» (cabecera de tabla) | Añadir acepción: «ámbito» para el alcance de un permiso o ajuste. En `glossary-overrides.csv` | Ronda 20 | publicada |
| *zoom* (sustantivo) | Solo el verbo: «ampliar / acercar» | Añadir sustantivo: «ampliación». En `glossary-overrides.csv` | Ronda 16 | publicada |
| *social media* | «medios sociales» | Cambiar a «redes sociales», que es lo normal en español de España. En `glossary-overrides.csv` | Ronda 43 (Stedica Surveys, 2 cadenas) | publicada |
| *playground* | «zona de pruebas» | Añadir nota: WordPress Playground (el producto) no se traduce: «Playground», «el servidor web de Playground». En `glossary-overrides.csv` | Ronda 58 (Contributor Toolkit, 4 cadenas) | publicada |
| *page*, *endpoint* | Entradas duplicadas en el CSV | Dejar una de cada. En `glossary-overrides.csv` | Revisión del CSV | publicada |
| *email* | «correo electrónico» | Añadir nota: en textos largos siempre «correo electrónico»; en cadenas cortas de interfaz, «correo» también vale. En `glossary-overrides.csv` | Ronda 01 | publicada |
| *badge* | «acreditación / insignia / distinción» | Añadir nota: «insignia» para productos; para el globo con contador del menú, «distintivo» también vale. En `glossary-overrides.csv` | Revisor, ronda 01 | publicada |
| *toggle* (sustantivo) | «conmutador» | Añadir nota: «interruptor» también vale para algo que se enciende y se apaga. En `glossary-overrides.csv` | Revisor | publicada |
| *blacklist* | Sin entrada | Añadir: «lista negra». En `glossary-overrides.csv` | Ronda 13 | publicada |
| *Chinese, Simplified* / *Traditional* | Sin entrada | Añadir: «chino simplificado», «chino tradicional» (no «chino (China)» ni «chino (Taiwán)»). En `glossary-overrides.csv` | Ronda 11 | publicada |
| *QuickPress* | «ublicación rápida» | Corregir la errata: «Publicación rápida» | Revisión del CSV | publicada |
| *deprecate* | «descarta» | Corregir a infinitivo: «descartar» | Revisión del CSV | publicada |
| *expire* / *expires* | «caduca», con categoría gramatical incorrecta | Corregir la categoría gramatical | Revisión del CSV | publicada |
| *expanse* | «expandir» | Revisar: probablemente es *expand* | Revisión del CSV | publicada |
| *troubleshooting* | «diagnosticar» (verbo) | Corregir al sustantivo: «diagnóstico» | Revisión del CSV | publicada |
| *default* | «por defecto» (sustantivo), sin nota | Añadir la nota «No usar "predeterminado"» y la entrada como adjetivo, con la misma nota. En `glossary-overrides.csv` | Rondas 21, 22, 25 y 27 (readmes: «predeterminado» sin corregir) | publicada |
| *invoice* | «factura», sin nota | Añadir nota: también se admite «recibo» según el contexto. En `glossary-overrides.csv` | Ronda 31 (Gym Class, 2 cadenas) | publicada |
| *sorry* | «lo siento»; no usar «Lo sentimos» ni «Perdona» | Nota: no usar «Perdona»; «Lo sentimos» solo cuando el original habla en plural (*we*). Categoría: interjección | Revisión de la guía (diciembre de 2026) | publicada |
| A debatir (sin decisión) | Todo publicado o decidido como está: FAQ, OK, login, vendor, merchant, fee, designation, fixed, preset; *sign out* = «salir», *feed* = «feed», *upsell* = «venta dirigida»; *release* = «versión» (el paquete ya tiene su cadena: «Paquetes de la versión») | Ver el documento de propuestas | Rondas 12 a 21 | descartada |

## Guía de traductores

| Tema | Propuesta | Origen | Estado |
|---|---|---|---|
| Puntuación del original | Se mantiene la puntuación que puede romper algo: los puntos suspensivos finales tal como vienen y los signos de cierre al final. El guion largo «—» se puede sustituir por «:», «;» o «,», y no es motivo para cambiar una traducción. Las comillas pasan a «». | Rondas 04, 09, 10 y 20 | aprobada |
| Comillas en texto literal | Si toda la cadena es un texto literal para un buscador o un agente de IA (una instrucción, una consulta de ejemplo), se dejan las comillas del original, también las rectas. | Ronda 12 (#176) | aprobada |
| Numeración «#%d» | «Pedido #%d» se deja con «#», como en el original; no se cambia por «n.º %d». | Ronda 11 (6 cadenas) | aprobada |
| Interfaces de otros servicios | Cuando un texto cita la interfaz de otro servicio (Google, Cloudflare…), se usa el nombre que tiene en su versión en español; los términos del glosario como «Escritorio» son los de WordPress. | Rondas 19 y 20 | aprobada |
| Nombres de etiquetas HTML | Los nombres de etiquetas y atributos (*viewport*, *canonical*, *hreflang*, *og:url*) no se traducen cuando nombran la etiqueta. | Ronda 06 | aprobada |
| Nombre y título del plugin | El nombre del plugin no se traduce («Bugalou for WooCommerce»); la parte descriptiva del título, sí («Bugalou – Chat en vivo, chatbot con IA…»). | Rondas 60 y 61 | aprobada |
| Nombres de funciones de un plugin | Los nombres de funciones, planes y opciones de un plugin no son nombres propios: solo la primera palabra con mayúscula. | Ronda 02 | aprobada |
| Cuándo cambiar una cadena (revisión) | Solo se cambia lo que es un error; las formas preferidas («necesita», «No se ha podido…») se aplican solo si ya se cambia la cadena por otro motivo. | Rondas 01 y 03 | aprobada |
| URL localizadas | Las URL se copian tal cual, salvo tres casos en los que se usa la versión en español: páginas oficiales de WordPress.org (`wordpress.org/plugins/…` → `es.wordpress.org/plugins/…`, igual con *themes*), contenido que existe traducido en otra URL (documentación, ayuda) y vídeos con versión en español (YouTube). | Decisión del revisor (diciembre de 2026) | aprobada |
