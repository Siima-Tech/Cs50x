#include <ctype.h>
#include <cs50.h>
#include <stdio.h>
#include <string.h>

// Points for A to Z
int points []= {1,3,3,2,1,4,2,4,1,8,5,1,3,1,1,3,10,1,1,1,1,4,4,8,4,10};
int score (char word [])
{
    int total = 0;
    for (int i = 0; word [i] != '\0'; i++)
    {
        if (isalpha (word[i]))
        {
            total += points [toupper (word[i]) - 'A'];
        }
    }
    return total;
}
int main(void)
{
    char word1[100], word2[100];

    printf("player 1: ");
    scanf("%99s" , word1);
    printf("player 2: ");
    scanf("%99s", word2);

    int s1 = score(word1);
    int s2 = score(word2);

    if (s1 > s2)
       printf ("player 1 wins!\n");
    else if (s2 > s1)
       printf ("player 2 wins!\n");
    else
    printf("Tie!\n");

}

