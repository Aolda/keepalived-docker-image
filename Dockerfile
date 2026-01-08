FROM osixia/keepalived:latest

COPY set_interface.sh /usr/local/bin/set_interface.sh

RUN chmod +x /usr/local/bin/set_interface.sh

ENTRYPOINT ["/usr/local/bin/set_interface.sh"] 

CMD ["--loglevel", "info"]
