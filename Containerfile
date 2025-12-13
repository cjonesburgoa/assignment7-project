FROM fedora:latest

#install httpd and clean cache
RUN dnf install -y httpd && dnf clean all

#create structure and add user collin
RUN mkdir /structure \
    && chmod 777 /structure \
    && useradd collin

#RUN mkdir -p /structure/{sync,nobody}-work \
 #  && chmod 777 /structure \
 #  && chown sync /structure/sync* \
 #  && chown nobody /structure/nobody* \
 #  && useradd collin  


RUN mkdir -p /var/www/html \
    && echo "Containers are easy!" > /var/www/html/index.html

 #folders for specific users
USER sync
RUN mkdir /structure/sync-work

USER nobody
RUN mkdir /structure/nobody-work

#switch back to root
USER root

#correction
RUN echo "ServerName localhost" >> /etc/httpd/conf/httpd.conf \
    && echo "DocumentRoot \"/var/www/html\"" >> /etc/httpd/conf/httpd.conf \
    && echo "<Directory \"/var/www/html\">" >> /etc/httpd/conf/httpd.conf \
    && echo "   Require all granted" >> /etc/httpd/conf/httpd.conf \
    && echo "</Directory>" >> /etc/httpd/conf/httpd.conf

#expose the port 80
EXPOSE 80

#start httpd in foreground
ENTRYPOINT ["/usr/sbin/httpd", "-DFOREGROUND"]
