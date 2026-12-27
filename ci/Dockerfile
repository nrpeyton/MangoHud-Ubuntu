FROM ubuntu:26.04 AS build
ENV DEBIAN_FRONTEND=noninteractive
RUN sed -i "s/^Components:.*/Components: main restricted universe multiverse/" /etc/apt/sources.list.d/ubuntu.sources
RUN apt-get update && apt-get install -y --no-install-recommends build-essential dpkg-dev fakeroot lintian xz-utils ca-certificates && useradd -m builder
WORKDIR /home/builder
COPY --chown=builder:builder ci/upstream.tar.xz ci/source.lock ./
USER builder
RUN printf '%s  upstream.tar.xz\n' "$(sed -n '2p' source.lock)" | sha256sum -c - && mkdir source && tar -xf upstream.tar.xz --strip-components=1 -C source
COPY --chown=builder:builder debian/ source/debian/
WORKDIR /home/builder/source
USER root
RUN apt-get update && apt-get build-dep -y --no-install-recommends ./
USER builder
ENV DEB_BUILD_OPTIONS=parallel=2
RUN --network=none bash -eu -c 'version=$(dpkg-parsechangelog -S Version); mv ../upstream.tar.xz "../mangohud_${version%-*}.orig.tar.xz"; dpkg-buildpackage -us -uc -sa'
WORKDIR /home/builder
COPY ci/verify.sh /tmp/verify.sh
RUN --network=none bash /tmp/verify.sh
FROM scratch
COPY --from=build /home/builder/out/ /
