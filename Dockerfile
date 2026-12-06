cd /tmp/workspace/jenkins-neon-game
cat > Dockerfile << 'EOF'
FROM tomcat:10.1-jdk21
RUN rm -rf /usr/local/tomcat/webapps/*
COPY target/neon-arena.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
EOF
cat Dockerfile
