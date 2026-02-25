SRCS 	= main.c control.c free.c signals.c error.c add.c 
LIBFT 	= libft/ft_bzero.c libft/ft_memset.c libft/ft_calloc.c \
		  libft/ft_substr.c libft/ft_strdup.c libft/ft_strlen.c \
		  libft/ft_strjoin.c libft/ft_strncmp.c libft/ft_split.c \
		  libft/ft_strchr.c  libft/ft_strlcpy.c libft/ft_strcmp.c \
		  libft/ft_atoi.c libft/ft_itoa.c libft/ft_strcpy.c
TOKEN	= token/tokenize.c 
LEXER	= lexer/lexerize.c lexer/quote.c lexer/dollar.c lexer/dollar_two.c
BUILT 	= builtin/pwd.c builtin/builtin.c builtin/cd.c builtin/exit.c \
		  builtin/env.c builtin/echo.c builtin/unset.c builtin/export.c \
		  builtin/export_two.c
CMD		= cmd/cmd.c cmd/path.c
RED		= redirect/heredoc.c redirect/fd.c redirect/redirect.c
LIST	= lst/token_lst.c lst/lst_export.c lst/lst_env.c lst/process_lst.c
NAME		=	minishell
OBJ			=	$(SRCS:%.c=%.o)  	\
				$(LIBFT:%.c=%.o) 	\
				$(TOKEN:%.c=%.o) 	\
				$(LEXER:%.c=%.o) 	\
				$(CMD:%.c=%.o) 		\
				$(LIST:%.c=%.o)		\
				$(RED:%.c=%.o) 		\
				$(BUILT:%.c=%.o)	
CC			=	@gcc
CFLAGS		=	-Wall -Wextra -Werror
READLINE	=	-lreadline
RM			=	rm -rf
all: $(NAME)
$(NAME)	:	$(OBJ)
			$(CC) $(CFLAGS) $(OBJ) -o $(NAME) $(READLINE)
%.o		: 	%.c
			@${CC} ${CFLAGS} -c $< -o $@
clean	:
			$(RM) $(OBJ)
			$(O_REMOVE)
fclean	:	clean
			$(RM) $(NAME)
			$(M_REMOVE)
re		:	fclean all
.PHONY: all re clean fclean