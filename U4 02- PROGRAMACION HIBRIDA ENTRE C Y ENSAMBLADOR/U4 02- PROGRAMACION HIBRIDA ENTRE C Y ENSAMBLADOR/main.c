#include<stdio.h>

/*llamado del procedimiento Sumar.asm*/

int _stdcall Sumar(int primero, int segundo);

int main(void)
{
	int primero = 20;
	int segundo = 13;

	int resultado = Sumar(primero, segundo);

	printf("Resultado: %d", resultado);

	return 0;
}
