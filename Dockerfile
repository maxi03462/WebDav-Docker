FROM httpd:latest

COPY ./Files/index.html		/usr/local/apache2/htdocs/
COPY ./Files/user.passwd	/usr/local/apache2/user.passwd
COPY ./Files/my-httpd.conf	/usr/local/apache2/conf/httpd.conf
COPY ./Files/my-httpd-dav.conf	/usr/local/apache2/conf/extra/httpd-dav.conf
COPY ./Files/setup.sh		/setup.sh
COPY ./Files/crearUsuario.sh    /crearUsuario.sh

RUN chmod +x /setup.sh
RUN chmod +x /crearUsuario.sh
RUN /setup.sh

ENV USERNAME=admin
ENV PASSWORD=""
ENTRYPOINT ["/crearUsuario.sh"]

EXPOSE 80
