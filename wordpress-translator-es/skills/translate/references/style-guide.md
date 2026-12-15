# Normas de traducción

Normas para traducir WordPress (núcleo, plugins y temas) al español de España.

## 1. Estilo

### 1.1 Traducción natural

- Traduce el sentido, no palabra por palabra: «Page Management Documentation» → «Documentación de la gestión de páginas», no «Documentación gestión páginas».
- Usa palabras españolas que expresen el concepto antes que anglicismos, salvo que el glosario diga que el término no se traduce.
- Si un término inglés tiene varios sentidos y en español no hay una palabra que los cubra todos, usa la palabra adecuada en cada contexto.
- Escribe frases sencillas y directas. Evita los rodeos y la pasiva que no hace falta, sobre todo si calca el inglés. La pasiva refleja vale cuando suena natural: «Se han guardado los cambios».
  - *A license is required to perform this action* → «Necesitas una licencia para realizar esta acción», mejor que «Se requiere una licencia para poder realizar esta acción».
- Algunas formas que se prefieren, sin que la otra sea un error: «necesita» mejor que «requiere»; «No se ha podido…» (como en el núcleo) mejor que «No se pudo…».

### 1.2 Tratamiento

- **Utiliza español informal, siempre con tuteo.** Nunca «usted».
- Dirígete directamente al usuario cuando la frase lo permita: «Users can change their password in the settings» → «Puedes cambiar tu contraseña en los ajustes», mejor que «Los usuarios pueden cambiar su contraseña en los ajustes».
- **Cuando el cliente habla a la empresa, «vosotros»:** Pasa en las preguntas frecuentes o en los formularios de contacto de una tienda: quien pregunta es el cliente y se dirige a la empresa, que es un grupo de personas. «Do you offer gift wrapping?» → «¿Ofrecéis envoltorio para regalo?».
- **Cuando la empresa habla al cliente, «tú»:** «Te ayudamos a configurar tu producto», no «Os ayudamos…».

### 1.3 La voz de WordPress

- WordPress habla en **primera persona del singular**, como una persona.
  - Correcto: «Lo siento, no he podido encontrar la página».
  - Incorrecto: «Lo sentimos, no se ha podido encontrar la página».
- Si el original usa **«we»** (una empresa que habla de sí misma), se mantiene el plural: «No hemos podido conectar con nuestros servidores».

### 1.4 Acciones: infinitivo o imperativo

- **Cuando la acción la ejecuta el usuario (botones, menús), infinitivo:** «Guardar cambios».
- **Cuando la acción se le propone al usuario (llamadas a la acción, recomendaciones, dentro de una frase), imperativo con tuteo:** «Descarga WordPress».

### 1.5 Mensajes de progreso

En gerundio: «Saving…» → «Guardando…».

### 1.6 Lenguaje inclusivo

Siempre que sea posible, usamos una alternativa natural que evite la marca de género: «Welcome to Astra» se traduce por «Te damos la bienvenida a Astra» mejor que por «Bienvenido a Astra», y «Are you sure…?», por «¿Seguro que…?» mejor que por «¿Estás seguro…?».

- Si la alternativa queda forzada, usamos la forma habitual, el masculino genérico.
- No usamos desdoblamientos («usuario/a», «los/las», @, x), salvo que sea imprescindible especificarlo.

### 1.7 Mayúsculas

- Solo en la primera palabra, aunque el inglés ponga mayúscula en cada una: «Subir archivo», no «Subir Archivo».
- Cuando el texto nombra un elemento del sistema por su nombre, mayúscula solo en la primera palabra: «ve a la pantalla Ajustes», «el Escritorio de WordPress». Si se habla de él de forma genérica, en minúscula: «ve a la pantalla de ajustes del plugin».
- Los nombres de funciones, planes y opciones de un plugin no son nombres propios: solo la primera palabra con mayúscula.
- Los nombres propios y de productos mantienen sus mayúsculas.

### 1.8 Registros de cambios

El registro de cambios (*changelog*) es la lista de novedades y correcciones de cada versión de un plugin o un tema.

- Cada entrada, en participio: «Añadido…», «Corregido…», «Mejorado…». Todas las entradas del registro, con la misma forma.
- Los tipos de cambio, como dice el glosario: *Fix* = «Corrección», *Tweak* = «Retoque», *Feature* = «Característica», *Improved* y *Enhanced* = «Mejorado», *Security* = «Seguridad».
- Los números de versión y las fechas se dejan como en el original.

## 2. El glosario

- El glosario oficial es la base de todos los términos. Si el glosario y esta guía dicen cosas distintas, manda el glosario.
- Las notas del glosario («No usar…») y sus matices de contexto son obligatorios.
- Si una entrada ofrece varias opciones separadas por « / », elige según el contexto que indique su nota.
- Comprueba la categoría gramatical: el mismo término puede traducirse distinto como sustantivo y como verbo (*link* → «enlace» / «enlazar»).
- Si una entrada te parece errónea, aplícala igualmente y coméntalo en #polyglots-es.

## 3. Qué se traduce y qué no

- **Contenido:** se traduce lo que dice el original. La traducción no es lugar para posturas políticas, culturales ni religiosas.
- **Nombres de temas y plugins:** no se traducen: «Contact Form 7», «Astra», «Jetpack», «WooCommerce».
  - El nombre de los plugins y temas se copia tal cual, aunque lleve palabras en inglés: «Bugalou for WooCommerce».
  - La parte descriptiva del título sí se traduce: «Bugalou – Live Chat, AI Chatbot & Customer Support Inbox» → «Bugalou – Chat en vivo, chatbot con IA y bandeja de atención al cliente».
- **Pantallas, funciones, planes y opciones de un plugin:** no son nombres propios. Se traducen, con el término del glosario si lo tiene: *Add-ons* → «Extensiones», *Entries* → «Registros».
- **Elementos de la interfaz citados:** cuando el texto cita una pestaña, un botón o un menú, usa el nombre que verá el usuario en español. No dejes el inglés con la traducción entre paréntesis: *a direct 'Settings' action link* → «un enlace de acción directo a Ajustes», no «un enlace de acción directo a Settings (Ajustes)».
- **Código:** no se traducen los shortcodes, los hooks, las funciones, las clases, las variables ni los nombres de archivo: `[embed]`, `wp_head`, `get_option()`, `$post_id`, `wp-config.php`.
- **Etiquetas y atributos HTML** (*viewport*, *canonical*, *hreflang*, *og:url*): no se traducen cuando nombran la etiqueta: «la etiqueta viewport». La traducción del glosario («área visible») es para la interfaz.

## 4. Productos y servicios de otras empresas

Cuando el texto nombra un producto de otra empresa o cita su interfaz (Google, PayPal, Stripe, Cloudflare…), manda cómo lo llama esa empresa en español de España: el usuario tiene que encontrar lo que el texto le dice.

- El nombre de la empresa o del servicio no se traduce: «PayPal», «Stripe», «ifthenpay».
- Si se sabe con certeza cómo lo llama la empresa, se usa su forma, lo traduzca o no: «Hojas de cálculo de Google» (nombre oficial en español), «Search Console» (Google no lo traduce), «rol: Lector» en Google Analytics.
- Si no se sabe, se traduce con el glosario, que también tiene indicaciones para servicios externos: *PayPal dashboard* → «panel de PayPal», *Twilio Auth Token* → «token de identificación de Twilio».

## 5. Tipografía

- **Comillas:** siempre españolas «», y dentro de ellas, «… “…” …». Se cambian vengan como vengan en el original (`"…"`, `“…”`, `‘…’`).
  - Excepción: se dejan las comillas del original cuando son sintaxis, es decir, cuando el programa las interpreta: un operador de búsqueda (`"formulario de contacto" site:wordpress.org`), JSON, código o el valor de un atributo HTML (`class="button"`).
- **Signos de apertura:** siempre ¿ y ¡.
- **Puntuación del final:** los puntos suspensivos, los dos puntos y los signos de cierre del final de la cadena se dejan como en el original. El guion largo «—» se puede cambiar por «:», «;» o «,», y no es motivo para cambiar una traducción.
- **Otros caracteres tipográficos:** se dejan como en el original. Si el original trae `...`, se mantiene `...`; si trae `…`, se mantiene `…`.
- **Números con «#»:** «Pedido #%d» se deja con «#», como en el original; no se cambia por «n.º %d».
- Coma tras «Por favor» cuando va seguido de la petición: «Por favor, inténtalo de nuevo».
- **Abreviaturas:** «p. ej.», no «ej.».

## 6. Aspectos técnicos

- **Variables:** se conservan todas, sin cambiarlas; si falta una, el usuario verá el código en lugar del valor.
  - En PHP: `%s` (texto), `%d` (número), `%1$s`, `%2$d`. `%%` es un signo de porcentaje: `%d%%` muestra «50%».
  - En las numeradas puedes cambiar el orden en la frase, pero no el número: `%1$d monkeys are contained in the %2$s` → `El %2$s contiene %1$d monos`.
  - Hay otros formatos, que se conservan igual: `{name}`, `###CUSTOMER###`, `===RECIPIENT===` y, en las aplicaciones de iOS, `%@`.
- **HTML:** conserva las etiquetas y los atributos. Traduce solo el texto visible y, si procede, los atributos legibles (`title`, `alt`).
- **No cambies el comportamiento del tema o el plugin:** no añadas ni quites etiquetas ni atributos, como `target="_blank"`.
- **Enlaces:** se copian tal cual. Solo se puede cambiar una URL por la de la versión en español de la misma página, en el mismo dominio: `wordpress.org/plugins/…` → `es.wordpress.org/plugins/…`, la página traducida de la documentación del plugin, la versión en español de un vídeo de YouTube.
  - No se añaden enlaces que no estén en el original.
  - Bajo ningún concepto se cambia un enlace por uno de afiliado o de publicidad, ni se añaden enlaces comerciales. Puede suponer la expulsión del equipo de traducción.
- **Entidades y escapes** (`&amp;`, `&nbsp;`, `\n`): se conservan.
- **Espacios y saltos de línea** al principio o al final: igual que en el original.
- **Longitud:** la traducción debe medir más o menos lo mismo que el original; en español suele ser algo más larga. Si mide cinco veces el original o más, o una quinta parte o menos, GlotPress avisa, y probablemente rompe la interfaz: busca una forma más corta («Undo» = «Deshacer», no «Deshacer el último cambio»).
- **Plurales:** rellena siempre las dos formas, singular y plural.
- **Formatos de fecha:** usa los equivalentes del glosario (por ejemplo, `F jS, Y` → `j \d\e F \d\e Y`).

---

## Anexo para agentes

### A.1 Consistencia

- Traduce igual la misma cadena y el mismo término en todo el archivo.
- Si el traductor usa siempre la misma palabra y el glosario dice otra, manda el glosario.

### A.2 Revisión

- Al revisar, solo se cambia lo que es un error. Una traducción correcta no se cambia porque se pueda decir de otra forma.
- No seguir el glosario, incluidas sus notas («No usar…»), es un error.
- Las formas preferidas (1.1: «necesita», «No se ha podido…») se aplican solo si la cadena ya se cambia por otro motivo.
- Si el cliente habla a la empresa y la traducción usa «tú» en lugar de «vosotros» («¿Ofreces…?»), no es un error: no se cambia.
- El lenguaje inclusivo (1.6) es una preferencia: una traducción en masculino genérico no es un error y no se cambia.
- Las comillas en pantallas, botones y menús citados son una preferencia: si la traducción no las pone, no se cambia la cadena por eso.

### A.3 Contexto insuficiente

- Si no sabes si una acción la ejecuta el usuario o se le propone (1.4) y el contexto (`msgctxt`, comentarios, referencias de archivo) no lo aclara, usa el infinitivo y márcala como duda.

### A.4 Servicios externos

- No compruebes cómo llama una empresa a sus productos. Deja sin traducir solo lo que la guía o el glosario dan sin traducir; lo demás se traduce.
- Al revisar, si el traductor ha dejado sin traducir un nombre de otra empresa, no lo cambies: puede saber cómo lo llama esa empresa.
