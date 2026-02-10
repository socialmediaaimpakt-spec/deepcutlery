// Email Validation Javascript in Spanish
// copyright 23rd March 2003, by Stephen Chapman, Felgall Pty Ltd
// Spanish translation by Nacho

// You have permission to copy and use this javascript provided that
// the content of the script is not changed in any way.

function validateEmail(addr,man,db) {
if (addr == '' && man) {
   if (db) alert('email address is mandatory');
   return false;
}
var invalidChars = '\/\'\\ ";:?!()[]\{\}^|';
for (i=0; i<invalidChars.length; i++) {
   if (addr.indexOf(invalidChars.charAt(i),0) > -1) {
      if (db) alert('El e-mail contiene caracteres inválidos');
      return false;
   }
}
for (i=0; i<addr.length; i++) {
   if (addr.charCodeAt(i)>127) {
      if (db) alert("El e-mail contiene caracteres inválidos (no ASCII)");
      return false;
   }
}
var atPos = addr.indexOf('@',0);
if (atPos == -1) {
   if (db) alert("Your email must have a '@'.");
   return false;
}
if (atPos == 0) {
   if (db) alert('El e-mail no debe empezar por una @');
   return false;
}
if (addr.indexOf('@', atPos + 1) > - 1) {
   if (db) alert('El e-mail sólo debe contener una @');
   return false;
}
if (addr.indexOf('.', atPos) == -1) {
   if (db) alert('El e-mail debe contener un punto en el dominio');
   return false;
}
if (addr.indexOf('@.',0) != -1) {
   if (db) alert('No puede haber un punto justo después de la @');
   return false;
}
if (addr.indexOf('.@',0) != -1){
   if (db) alert('No puede haber un punto justo antes de la @');
   return false;
}
if (addr.indexOf('..',0) != -1) {
   if (db) alert('No puede haber dos puntos juntos en la arroba');
   return false;
}
var suffix = addr.substring(addr.lastIndexOf('.')+1);
if (suffix.length != 2 && suffix != 'com' && suffix != 'net' && suffix != 'org' && suffix != 'edu' && suffix != 'int' && suffix != 'mil' && suffix != 'gov' & suffix != 'arpa' && suffix != 'biz' && suffix != 'aero' && suffix != 'name' && suffix != 'coop' && suffix != 'info' && suffix != 'pro' && suffix != 'museum') {
   if (db) alert('Dominio de primer nivel incorrecto: .com, .es ...');
   return false;
}
return true;
}