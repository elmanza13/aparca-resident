# Aparca Resident

Mapa vecinal para encontrar aparcamiento en la zona verde de Barcelona, en català i castellano. Muestra qué calles y qué horas dan más opciones en tu barrio o en tu zona de residente, y junta de forma anónima los minutos que tardan los vecinos en aparcar.

Web vecinal sin ánimo de lucro. **No es una web oficial** del Ayuntamiento ni de B:SM.

## Qué datos usa

- **Tramos de aparcamiento en superficie** (color, plazas, horarios, tarifas): Open Data BCN, Ajuntament de Barcelona.
- **Límites de barrios** y **tramos de calle** (mapa estratégico de ruido): Open Data BCN.
- **Zonas de residentes**: plano oficial de areaverda.cat.
- **Ocupación por hora**: estimación con curvas típicas de barrio residencial. No es un dato oficial. Las búsquedas que comparten los vecinos la sustituyen cuando hay al menos 3 por hora y zona.

## Privacidad

- El historial de cada persona se guarda solo en su móvil (localStorage).
- Lo que se comparte no lleva nombre, correo ni ubicación: solo zona o barrio, hora de la semana, minutos y resultado.

## Publicarla con GitHub Pages

1. El repositorio tiene que ser **público** (GitHub Pages gratis no funciona con repositorios privados): **Settings → General → Danger Zone → Change visibility → Public**.
2. En GitHub: **Settings → Pages → Build and deployment → Source: Deploy from a branch**, rama `main`, carpeta `/ (root)`. Guarda.
3. En un par de minutos estará en `https://elmanza13.github.io/aparca-resident/`.

## Activar los datos compartidos (Supabase, gratis)

1. Crea una cuenta en supabase.com y un proyecto nuevo (región Europa).
2. En **SQL Editor**, pega el contenido de `supabase.sql` y pulsa **Run**.
3. En **Project Settings → API** copia la **Project URL** y la clave **anon public**.
4. Pégalas en `config.js` y sube el cambio.

Sin `config.js` configurado, la web funciona igual, pero cada persona solo ve sus propios registros.

## Archivos

- `index.html`: la web.
- `trams.json`, `meta.json`, `carrers.json`: datos ya procesados (tramos, barrios, horarios, zonas, calles).
- `config.js`: conexión opcional a Supabase.
- `supabase.sql`: tabla y reglas de la base de datos compartida.
