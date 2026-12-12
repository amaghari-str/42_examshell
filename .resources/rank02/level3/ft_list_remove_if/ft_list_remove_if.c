#include <stdlib.h>
#include "ft_list.h"

void ft_list_remove_if(t_list **begin_list, void *data_ref,
                       int (*cmp)(void *, void *))
{
    t_list *courent;

    if (begin_list == NULL || *begin_list == NULL)
        return;
    courent = *begin_list;
    if (cmp(courent->data, data_ref) == 0)
    {
        *begin_list = courent->next;
        free(courent);
        ft_list_remove_if(begin_list, data_ref, cmp);
    }
    else
        ft_list_remove_if(&courent->next, data_ref, cmp);
}
