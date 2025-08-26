FROM alejandroa714/zulu-jvm:21.0.8-jdk-headless

ARG GRADLE_VERSION=9.0.0 
ARG GRADLE_DIST=gradle-${GRADLE_VERSION}-bin.zip
ARG GRADLE_BASE_URL=https://services.gradle.org/distributions

# Working Directory
#
WORKDIR /tmp

# Dowload Binary
#
RUN wget -q ${GRADLE_BASE_URL}/${GRADLE_DIST} -O ${GRADLE_DIST}

# Validate Checksum
#
RUN  echo "$(wget -qO- ${GRADLE_BASE_URL}/${GRADLE_DIST}.sha256)  ${GRADLE_DIST}" | sha256sum -c - 

# Unzip binary
# 
RUN mkdir /opt/gradle \
    && unzip -d /opt/gradle gradle-9.0.0-bin.zip \
    && rm -f ${GRADLE_DIST}
# SET GRADLE_HOME
#
ENV PATH=/opt/gradle/gradle-${GRADLE_VERSION}/bin:${PATH}

# Set Working Directory
#
WORKDIR /
