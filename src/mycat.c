#include<stdio.h>
#include"utils.h"

int main(int argc, char *argv[])
{
    FILE *fp;

    char ch;

    if(argc != 2)
    {
        print_error("Usage: ./mycat file.txt");
        return 1;
    }

    fp = fopen(argv[1], "r");

    if(fp == NULL)
    {
        print_error("File cannot be opened");
        return 1;
    }

    while((ch = fgetc(fp)) != EOF)
    {
        putchar(ch);
    }

    fclose(fp);

    return 0;
}
