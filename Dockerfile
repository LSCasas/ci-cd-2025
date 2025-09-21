FROM jenkins/jenkins
USER root

# Install Maven 3.9.11
RUN apt-get update && apt-get install -y wget tar
RUN wget --no-verbose https://dlcdn.apache.org/maven/maven-3/3.9.11/binaries/apache-maven-3.9.11-bin.tar.gz -P /tmp/
RUN tar xzf /tmp/apache-maven-3.9.11-bin.tar.gz -C /opt/
RUN ln -s /opt/apache-maven-3.9.11 /opt/maven
RUN ln -s /opt/maven/bin/mvn /usr/local/bin
RUN rm /tmp/apache-maven-3.9.11-bin.tar.gz

# Set permissions
RUN chown -R jenkins:jenkins /opt/maven
ENV MAVEN_HOME=/opt/maven

USER jenkins
