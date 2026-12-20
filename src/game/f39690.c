/* FUNC 0x39690 0x64 */
#include "window.h"

/* Calls the first routine of the list whose buttons are all down. Returns whether there was one. */
int window_call_by_keys(int a, int mask, KeyCall *list, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        if ((mask & list[i].buttons) == list[i].buttons) {
            list[i].call(a);
            return 1;
        }
    return 0;
}
