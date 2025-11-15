FROM alpine:3.16

# Setup environ
ENV user hexagon
ENV prob_port 8282

RUN apk add --no-cache socat qemu-hexagon

# Additional configuration
RUN adduser -D -g '' $user
ADD ./vuln /home/$user/vuln
ADD ./run.sh /home/$user/run.sh
ADD ./flag /home/$user/flag

RUN chown root:$user /home/$user/vuln
RUN chown root:$user /home/$user/flag

RUN chmod 440 /home/$user/flag
RUN chmod 755 /home/$user/run.sh
RUN chmod 755 /home/$user/vuln

WORKDIR /home/$user
CMD socat -T 60 TCP-LISTEN:$prob_port,reuseaddr,fork EXEC:/home/$user/run.sh,stderr,su=$user
EXPOSE $prob_port

