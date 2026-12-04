# WJ Craft3D — prototipo web

Sitio estático listo para publicar en GitHub Pages.

## Archivos

- `index.html`: home pública, registro/acceso local y planes demostrativos (página inicial de GitHub Pages).
- `wj-craft3d-crm.html`: acceso directo a la gestión.
- `calculadora-costos-impresion-3d.html`: calculadora de costos enlazada desde el CRM.

## Activar sincronización con Supabase

1. Antes del primer acceso a la nube, descargá un respaldo JSON desde cada dispositivo que tenga datos. Elegí como primer dispositivo el que tenga la información más completa: esa copia será la inicial en Supabase.
2. En Supabase, abrí **SQL Editor → New query**, pegá el contenido de `supabase-setup.sql` y ejecutalo. Crea la tabla privada con políticas RLS para que cada cuenta solo lea y cambie su propio estado.
3. En **Authentication → URL Configuration**, configurá **Site URL** con la dirección base de GitHub Pages y agregá la dirección completa de `wj-craft3d-crm.html` a **Redirect URLs**. Así los enlaces de confirmación de correo vuelven a tu sitio.
4. Subí `wj-craft3d-crm.html` actualizado a GitHub y esperá a que termine GitHub Pages.
5. Abrí la web en el dispositivo con los datos más completos, elegí **Crear cuenta**, registrá tu correo y contraseña y confirmá el correo si Supabase lo solicita.
6. En los demás dispositivos iniciá sesión con la misma cuenta. Los cambios se guardan en Supabase y los demás dispositivos consultan actualizaciones cada cinco segundos.

La URL y la clave publicable del proyecto ya están configuradas en el CRM. La clave publicable puede usarse en el navegador junto con RLS; nunca agregues una **Secret key** o `service_role` al HTML. El CRM guarda el estado de cada usuario en una fila privada. Al descargar datos cloud por primera vez en un dispositivo, la copia local previa también se guarda en ese navegador con la clave `wjcraft-precloud-*`.

## Publicar en GitHub Pages

1. Creá un repositorio en GitHub.
2. Subí estos archivos a la raíz del repositorio.
3. En el repositorio, abrí **Settings → Pages**.
4. En **Build and deployment**, elegí **Deploy from a branch**, seleccioná `main` y `/ (root)`, y guardá.
5. Abrí la URL que GitHub Pages muestra en esa pantalla.

## Datos y límites del prototipo

El home público explica la plataforma; al iniciar sesión o registrar un taller se muestra la selección de planes antes de entrar al CRM. Los precios y cobros están pendientes de definición e integración. Clientes, pedidos, talleres, pagos, gastos y stock se guardan en el almacenamiento local del navegador. Los espacios de taller quedan separados en ese navegador. No hay cuentas privadas ni sincronización entre dispositivos; para uso multiusuario hace falta autenticación y una base de datos compartida.

Al pasar un pedido a **Imprimiendo**, el sistema descuenta del stock los gramos por pieza multiplicados por la cantidad. El movimiento queda asociado al pedido y no se vuelve a descontar al cambiar estados. Revisá el peso real de las bobinas después de cada trabajo.

## Estadísticas y respaldo

El panel **Estadísticas** muestra los últimos seis meses, con ingresos calculados desde los pagos registrados y gastos que cargues en el CRM. **CSV mensual** exporta ese resumen. **Respaldo JSON** descarga los datos del taller activo e **Importar** permite restaurarlos.


## Estadísticas por pedido

El panel incluye el detalle mensual con número de pedido, trabajo, cliente, estado, valor total, pagos y saldo. La exportación CSV contiene ese detalle para los seis meses visibles, además del resumen mensual.

## Registro con Google o Instagram

Los botones visibles son informativos; este prototipo estático todavía no crea cuentas sociales. Para habilitar Google se necesita un proveedor de autenticación con OAuth configurado y URLs de retorno válidas. Instagram requiere una app de Meta y un proveedor OAuth personalizado; Supabase no lo ofrece como proveedor social integrado. No cargues secretos dentro de estos archivos estáticos. Después de configurar el proveedor, hay que implementar la asociación segura entre el usuario autenticado y su taller en backend/base de datos; el almacenamiento local actual no sirve para cuentas privadas ni sincronizadas.


## Inventario de bobinas

Cada bobina se puede ajustar o eliminar. El panel marca con advertencia las bobinas con menos de 100 g. En pedidos, al elegir bobina/color y cargar gramos por pieza y cantidad, se compara el consumo estimado contra todas las bobinas del mismo material y color, sumando su disponibilidad; el sistema vuelve a impedir el inicio de impresión cuando el stock asignado no alcanza. El lector QR acepta JSON (`material`, `color`, `weight`/`peso`, `brand`/`marca`) o el texto `WJ3D|PLA|Negro|1000|Marca`. El NFC lee o escribe ese mismo texto en un registro NDEF de tipo texto. QR requiere cámara y navegador compatible; QR y NFC dependen del soporte del dispositivo y de servir la página por HTTPS (o localhost). Si no hay soporte, se puede cargar la bobina con el formulario.


## Agenda, presupuestos y tutorial

El CRM tiene una agenda de pedidos vencidos y próximos 30 días, presupuestos imprimibles y un acceso a WhatsApp con mensaje de saldo pendiente listo para revisar. El detalle del pedido puede guardar impresora utilizada, horas reales, gramos reales, intentos fallidos y fechas de inicio/finalización. El menú Ayuda y tutorial muestra los pasos básicos y permite marcar el progreso.

Los pedidos activos con filamento asignado reservan gramos de forma automática; la reserva se libera al cancelar/entregar y se consume al iniciar impresión. La importación de un respaldo solicita confirmación y descarga primero el estado actual.

## Funciones que aún necesitan un backend

El modo que está publicado sigue siendo un prototipo local: no hay sincronización, aislamiento seguro de datos entre cuentas, administración de roles ni cobros/suscripciones automáticas. Los planes solo registran la elección. Para habilitar estos aspectos se debe conectar autenticación y base de datos multi-taller, aplicar permisos en el servidor y configurar OAuth/cobros con credenciales privadas; no se deben poner secretos en GitHub Pages. NFC depende de Web NFC y el QR se escanea si el navegador implementa BarcodeDetector; el CRM permite escribir etiquetas NFC NDEF en dispositivos compatibles; todavía no genera etiquetas QR.


## Acceso demo único

La página de inicio ofrece un solo acceso de demostración, **Walter**, con el plan MultiTaller seleccionado para habilitar todos los módulos del prototipo. La demo entra directamente al CRM, sin elegir plan ni pagar. Si ese espacio no existía en este navegador, se crean pedidos, clientes, bobinas y un gasto ficticios para explorar la interfaz. El alta de otras cuentas está desactivada; los datos locales previos se conservan. La cuenta demo no es autenticación real y sus datos siguen limitados a este navegador.
