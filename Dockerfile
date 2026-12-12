# Use the same version you run on GCP today
FROM traccar/traccar:6

COPY traccar.xml /opt/traccar/conf/traccar.xml
WORKDIR /opt/traccar

ENTRYPOINT ["java", "-Xms256m", "-Xmx512m", "-jar", "tracker-server.jar", "conf/traccar.xml"]
