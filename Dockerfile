FROM openjdk:12-jdk
ENV CATALINA_HOME=/usr/local/tomcat
ENV PATH=$CATALINA_HOME/bin:$PATH

# Get Tomcat 9 (adjust version if needed)
RUN curl -O https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.17/bin/apache-tomcat-9.0.17.tar.gz \
    && tar xvf apache-tomcat-9.0.17.tar.gz \
    && mv apache-tomcat-9.0.17 $CATALINA_HOME \
    && rm apache-tomcat-9.0.17.tar.gz

EXPOSE 8080
CMD ["catalina.sh", "run"]