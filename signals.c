/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   signals.c                                          :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: mersahin <mersahin@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2023/09/16 16:00:18 by makbas            #+#    #+#             */
/*   Updated: 2023/11/17 02:08:32 by mersahin         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "minishell.h"

int	is_parent(void)
{
	return (g_mshell.parent_pid);
}

void	sig_quit_handler(int signum)
{
	(void)signum;
	if (g_mshell.quit == 0)
	{
		write(1, "\033[2D", 4);
		write(1, "$ ", 2);
	}
	else
	{
		write(1, "\033[2D", 4);
		write(1, "  ", 2);
		write(1, "\033[2D", 4);
	}
	g_mshell.quit++;
	rl_redisplay();
}

void	ctrl_c(int sig)
{
	(void)sig;
	g_mshell.ignore = TRUE;
	ioctl(STDIN_FILENO, TIOCSTI, "\n");
	write(1, "\033[A", 3);
}

void	ctrl_d(char *input)
{
	if (!input)
	{
		if (g_mshell.quit == 0)
		{
			printf("\n");
			printf("\033[A");
			printf("Minishell$ ");
			printf("exit\n");
			exit(errno);
		}
		else if (g_mshell.quit > 0)
		{
			g_mshell.quit = 0;
			g_mshell.ignore = TRUE;
		}
	}
}
