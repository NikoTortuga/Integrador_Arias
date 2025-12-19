print("===== Trabajo integrador -- EJERCICIO 10 =====")

/* Ejercicio A */
print("\n--- Base: local ---");
use("local");
printjson(db.getCollectionNames());

/* Ejercicio B */
print("\n--- Base: test ---");
use("test");
printjson(db.getCollectionNames());

/* Ejercicio C */
print("\n--- Base: baseEjemplo2 ---");
use("baseEjemplo2");

/* Ejercicio D */
print("Colecciones actuales:");
printjson(db.getCollectionNames());

/* Ejercicio E */
db.usuarios.insertMany([
  { nombre: "Nikos", clave: "1234" },
  { nombre: "usuario", clave: "abcd" }
]);

print("\nColección 'usuarios' creada con 2 documentos.");

/* Ejercicio F */
print("Colecciones luego de insertar usuarios:");
printjson(db.getCollectionNames());

/* PUBS */
print("\n--- Base: pubs ---");
use("pubs");

/* Ejercicio G */
db.clientes.insertMany([
  { _id: 1, nombre: "Juan Perez", email: "juan@mail.com" },
  { _id: 2, nombre: "Ana Lopez", email: "ana@mail.com" }
]);

print("Insertados 2 clientes con _id distintos.");

/* Ejercicio H */
print("\nIntentando insertar un cliente con _id repetido:");
try {
  db.clientes.insertOne({ _id: 1, nombre: "Cliente Repetido" });
} catch (e) {
  print("Error esperado por clave duplicada:");
  print(e.message);
}

/* Ejercicio I */
print("\nDocumentos en la colección 'libros':");
printjson(db.libros.find().toArray());

/* Ejercicio J */
print("\n--- Base: blog ---");
use("blog");

/* Ejercicio K */
db.posts.insertOne({
  titulo: "Primera publicación",
  autor: "Niko",
  contenido: "Primera publicación",
  fecha: new Date()
});

print("Colección 'posts' creada e insertado 1 documento.");

/* Ejercicio L */
print("\nBases de datos existentes:");
printjson(db.adminCommand({ listDatabases: 1 }));

/* Ejercicio M */
db.dropDatabase();
print("\nBase de datos 'blog' eliminada.");

/* Ejercicio N */
db.dropDatabase();
print("\nBase de datos 'blog' eliminada.");

print("\nBases de datos finales:");
use("admin");
printjson(db.adminCommand({ listDatabases: 1 }));