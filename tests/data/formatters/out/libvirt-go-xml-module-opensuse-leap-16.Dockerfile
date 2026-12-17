FROM registry.opensuse.org/opensuse/leap:16.0

RUN zypper update -y && \
    zypper install -y --allow-downgrade \
           ca-certificates \
           git \
           glibc-locale \
           go && \
    zypper clean --all && \
    rpm -qa | sort > /packages.txt

ENV LANG="en_US.UTF-8"