FROM cm2network/steamcmd:latest
LABEL Name=tasbox-server

WORKDIR /home/steam

RUN ${STEAMCMDDIR}/steamcmd.sh \
    +force_install_dir /home/steam/tasbox \
    +login anonymous \
    +app_update 4289990 validate \
    +quit

WORKDIR /home/steam/tasbox

CMD [ "/home/steam/tasbox/TASBoxServer" ]
