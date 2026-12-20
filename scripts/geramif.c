#include <stdio.h>

#define P_SINAL  16

#define N_SINAL (1<<P_SINAL)
#define MAX_S ((1<<(P_SINAL-1))-1)
#define MIN_S (-1<<(P_SINAL-1))
#define DELTA_S  (4.000/(N_SINAL))

float v[3][6000];

int cabecalho(FILE *arq, int width, int depth){
        fprintf(arq,"WIDTH=%d;\n", width);
        fprintf(arq,"DEPTH=%d;\n", depth);
        fprintf(arq,"\nADDRESS_RADIX=DEC;\n");
        fprintf(arq,"DATA_RADIX=DEC;\n");
}

void normalizar(float max, int colunas, int linhas){
    int i,j;
    for(i = 0; i < colunas; i++){
        for(j = 0; j < linhas; j++){
            v[i][j] /=max;
        }
    }    
}

int indice(float f){
/*    int i = (int)(2048.0*f);
    if (i > MAX_S) i = MAX_S;
    else if (i < MIN_S ) i = MIN_S;
    return i;*/
//    printf("%g %g %g %d\n",f,DELTA_S,(f/DELTA_S),(int)(f/DELTA_S));
    return (int)(f/DELTA_S);
}

int main(int argc,  char *argv[]){
    FILE *fp;
    float tempo, f, max;
    int i, j, k, coluna;
    
    for(i = 1; i <argc; i++){
        printf(argv[i]);
        
        max = 0.0;
        j = 0;
        fp = fopen(argv[i],"rt");
        while(fscanf(fp, "%f %f %f %f %f",&tempo, &v[0][j], &v[1][j], &v[2][j], &f)!=EOF){
            max = max>fabs(v[0][j]) ? max : fabs(v[0][j]);
            max = max>fabs(v[1][j]) ? max : fabs(v[1][j]);
            max = max>fabs(v[2][j]) ? max : fabs(v[2][j]);
            j++;
        }
        
        printf("\nlido\n");
        normalizar(max, 3, j);
        printf("normalizado\n");
        
        for(coluna = 0; coluna < 3; coluna++){
            FILE *arq;
            char nome[20];
            sprintf(nome,"%s%c%s",argv[i],coluna+'A',".mif");            

            printf("Criando arquivo %s...\n",nome);

            arq = fopen(nome,"w");            
            cabecalho(arq, P_SINAL, j);


            fprintf(arq,"\nCONTENT BEGIN;\n\n");
                        
            for(k = 0; k < j; k++)
                fprintf(arq,"\t%4d : %5d; -- %12.9lf\n",k,indice(v[coluna][k]),v[coluna][k]);
                
            fprintf(arq,"\nEND;\n");
            
            
            fclose(arq);
        }
        printf("escrito\n");
        
        fclose(fp);
    }
    
}
