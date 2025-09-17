En una máquina de uno de los labos de la facultad, nos encontramos un _pendrive_ con un programa ejecutable de linux adentro.
Investigando un poco vimos que se trata de un programa de prueba interno de una importante compañía de software, que sirve para probar la validez de claves para su sistema operativo.
Si logramos descubrir la clave... bueno, sería interesante...
Para ello llamamos por teléfono a la división de desarrollo en USA, haciéndonos pasar por Susan, la amiga de John (quien averiguamos estuvo en la ECI dando una charla sobre seguridad).
De esa llamada averiguamos:

- El programador que compiló el programa olvidó sacar los símbolos de *debug* en la función que imprime el mensaje de autenticación exitosa/fallida.
  Esta función toma un único parámetro de tipo `int` llamado `miss` que utiliza para definir y imprimir un mensaje de éxito o de falla de autenticación.
- La clave está guardada en una variable local (de tipo `char*`) de alguna función en la cadena de llamados de la función de autenticación.

Se pide:

1. Investigar como ver los símbolos de debug con GDB e identificar funciones que podrían ser las que imprimanel mensaje de autenticación exitosa/fallida.
2. Correr el programa con `gdb` y poner breakpoints en la o las funciones identificadas.
3. Para cada función, imprimir una porción del stack, con un formato adecuado para ver si podemos encontrar la clave.
4. ¿En que función se encuentra la clave? Explicar el mecanismo de como se llega a encontrar la función en la que se calcula la clave.

### Tips de GDB:
- :exclamation: El comando `backtrace` de gdb permite ver el stack de llamados hasta el momento actual de la ejecución del programa, y el comando `frame` permite cambiar al frame determinado. 
  `info frame` permite ver información del frame activo actualmente.
- Los parámetros pasados al comando `run` dentro de gdb se pasan al binario como argumentos, por ejemplo `run clave` iniciará la ejecución del binario cargado en gdb, pasándole un argumento con valor "clave".
- El comando `p {tipo} dirección` permite pasar a `print` cómo se debe interpretar el contenido de la dirección.  
Por ejemplo: `p {char*} 0x12345678` es equivalente a `p *(char**) 0x12345678`.  
  - En el ejemplo mostrado, sabemos que en la dirección `0x12345678` hay un puntero a `char`, por lo que le decimos a `gdb` que interprete el contenido de esa dirección como un puntero a `char`.
- El comando `p ({tipo} dirección)@cantidad` permite imprimir una cantidad de elementos de un tipo determinado a partir de una dirección.
Esto es sumamente práctico cuando conocemos la dirección y el tipo de una variable y queremos ver su contenido.


bueno q estoy haciuendo un pco de contexto, proimero hago el run con una clave basura
run aaa
si tiras directo esto corre y te dice q es erronea y q te cages masomenos
entonces hago un break para poder moverme dentro del programa
hago un b main (:)
cuendo entro hago  un info function para q me diga las funciones q hay, encuentro dos 
3:	void encode(char *, char *);
9:	void print_authentication_message(int);
le mando un  break a cada una, en encode no enconrtre nada pero en prinntt caundo hago un backtrace
gdb) backtrace
#0  print_authentication_message (miss=0) at helper.c:10
#1  0x00005555555552e5 in do_some_more_stuff ()
#2  0x000055555555534e in do_some_stuff ()
#3  0x0000555555555487 in main ()

pummmm mas funciones AAAAAAAAAAa
buenoo le hago un break a cada una, aca me trave un poco
con un set variable miss = 0 ya consigo "Accseo" porque lo fuerzo po`r codifo
pero el chiste es en  contrarloa, si entras a cada coso medio q no hay nada y no me llevana a ninngun lado
bhueno ahi entre al frame 1 q es do_some_more_stuff y clave un disas para ver el codigo y PUM
p of assembler code for function do_some_more_stuff:
   0x00005555555552a9 <+0>:	endbr64
   0x00005555555552ad <+4>:	push   %rbp
   0x00005555555552ae <+5>:	mov    %rsp,%rbp
   0x00005555555552b1 <+8>:	sub    $0x20,%rsp
   0x00005555555552b5 <+12>:	mov    %rdi,-0x18(%rbp)
   0x00005555555552b9 <+16>:	mov    %rsi,-0x20(%rbp)
   0x00005555555552bd <+20>:	mov    -0x20(%rbp),%rdx
   0x00005555555552c1 <+24>:	mov    -0x18(%rbp),%rax
   0x00005555555552c5 <+28>:	mov    %rdx,%rsi
   0x00005555555552c8 <+31>:	mov    %rax,%rdi
   0x00005555555552cb <+34>:	call   0x555555555170 <strcmp@plt>
   0x00005555555552d0 <+39>:	test   %eax,%eax
   0x00005555555552d2 <+41>:	setne  %al
   0x00005555555552d5 <+44>:	movzbl %al,%eax
   0x00005555555552d8 <+47>:	mov    %eax,-0x4(%rbp)
   0x00005555555552db <+50>:	mov    -0x4(%rbp),%eax
   0x00005555555552de <+53>:	mov    %eax,%edi
   0x00005555555552e0 <+55>:	call   0x555555555503 <print_authentication_message>
=> 0x00005555555552e5 <+60>:	nop
   0x00005555555552e6 <+61>:	leave
   0x00005555555552e7 <+62>:	ret
 codigo en assambleeeeerrrrrrrrrrrrrr 64
  bueno aca  no enteindo todo todo porque soy media totna pero si logro ver q hay una funcion q compara dos parametros rdi y rsi.. alguna de estas es la conrretca
  hagamosle un buen print
(gdb) p {char*} ($rbp-0x18)
$4 = 0x555555559290 ""
(gdb) p {char*} ($rbp-0x20)
$5 = 0x64 <error: No se puede acceder a la memoria en la dirección 0x64>

no bueno una bronca
bueno cheque mas cosas y vi q en do some staff los àrametros tiene
(gdb) info registers rdi rsi
rdi            0x7ffff7e05710      140737352062736
rsi            0x555555559350      93824992252752

(gdb) x/s 0x7ffff7e05710
0x7ffff7e05710 <_IO_stdfile_1_lock>:	""
(gdb) x/s 0x555555559350
0x555555559350:	"Si no hubo error de tipeo, ¡Enviaremos al FBI por intentar piratear este Software!", <incomplete sequence \314>
(gdb) 
es decir la calve esta en rdi no en rsi,, sigamos 

volvi a encontara este enp4s0
sera? antes me dio q no, pero soy media gaga talves lo copie mal

kathor@kathor-AB350M-DS3H-V2:~/Escritorio/PARCTICA_ASM/Memoria/guia-ASM/src/5 - Pila$ ./validate_key enp4s0
Error: verifica que hayas escrito bien la clave.
Si hubo un error, ejecuta el programa nuevamente con la clave correcta.
Si no hubo error de tipeo, ¡Enviaremos al FBI por intentar piratear este Software!
 aa dsle

 AAAAAAAAAAAAAA NO INTENTE INT
 
(gdb) p {int*} $rdi
$1 = (int *) 0x39315f6576616c63
(gdb) p {int*} $rsi
$2 = (int *) 0x4853006a68676664
(gdb) 
 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
 aputaaaaaaaaaaa q sale

VEO VEO Q TIENE MAS PINTA DE ALFO ASCIII Q DIRECCION (ademas no me deja acceder a la direccion0x39315f6576616c63)
segun un coso q encontre en google eso essssssssssss
c l a v e _ 1 9
INSOLITO
m,e da miedo intentar 
si, me volvia a equivocar
igual rari q salga algo tan contraseñoso y no sea 
la puta qi me pario

bue hice un poco de trampa y veo q la calve tiene pinta de "clave_%s", onda tan alegada no estoy solo q le pifie al numero
no bueno no se
buenbio 
(gdb) info registers rdi rsi
rdi            0x555555559330      93824992252720
rsi            0x7fffffffe17b      140737488347515
Nombre de registro perdido
(gdb) x/s $rdi
0x555555559330:	"clave_192.168.0.100"
(gdb) q
 volvi a imprimir edi apenas apenas ya ahora si me dio bien 
 Enhorabuena! Tu sistema ahora es totalmente legal y está autorizado!
 sospechoho q anrtes lo hgacia un opcop mas adelan te y ahi mi problema soluciuonada+

 