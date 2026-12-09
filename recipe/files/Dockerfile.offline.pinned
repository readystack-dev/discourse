# GENERATED L-009 hermetic Ruby build (--network=none, SBOM+SLSA-attestation-producing).
# Compiles CRuby 4.0.10 from the vendored ruby-lang.org tarball and the native gems from vendor/cache, then
# copies Ruby + the installed bundle onto the pinned base with only runtime debs: no compiler, headers or Node.
FROM ubuntu:24.04@sha256:261d8cb462e9e7dba34577fd5e443220b1d9cc650157958bbab4523a5c5124e2 AS rubybuild
ENV DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8
RUN --mount=type=bind,source=vendored/debs,target=/tmp/debs --mount=type=bind,source=vendored/build-debs,target=/tmp/bdebs \
    set --; for f in /tmp/debs/*.deb /tmp/bdebs/*.deb; do [ -e "$f" ] && set -- "$@" "$f"; done; \
    for pass in 1 2 3 4 5; do [ $# -eq 0 ] || dpkg -i --skip-same-version "$@" >/dev/null 2>&1 && break; done; \
    dpkg --configure -a && bad= && for d in "$@"; do p=$(dpkg-deb -f "$d" Package) v=$(dpkg-deb -f "$d" Version); \
      case "$(dpkg-query -W -f='${Version} ${db:Status-Abbrev}' "$p" 2>/dev/null)" in "$v ii"*) ;; *) bad="$bad $p=$v" ;; esac; done && \
    { [ -z "$bad" ] || { echo "vendored debs not installed at their vendored version:$bad" >&2; false; }; }
ARG SOURCE_DATE_EPOCH=1796822769
ENV SOURCE_DATE_EPOCH=${SOURCE_DATE_EPOCH}
COPY vendored/ruby/ /tmp/ruby/
RUN cd /tmp/ruby && echo 'b53eef3371fa5d3e3b74340edcd015f06d5d8853968d4e539a5264fce41ed9f1  ruby-4.0.10.tar.gz' | sha256sum -c - && \
    tar -xzf ruby-4.0.10.tar.gz && cd ruby-4.0.10 && \
    ./configure --prefix=/usr/local --enable-shared --disable-install-doc --disable-install-static-library --enable-yjit && \
    make -j"$(nproc)" && make install && \
    cd / && rm -rf /tmp/ruby && \
    find /usr/local/lib/ruby \( -name gem_make.out -o -name mkmf.log \) -delete && \
    ruby --version | grep -qF 'ruby 4.0.10'
COPY kitforge-ruby-gems.rb /tmp/kitforge-ruby-gems.rb
COPY vendored/ruby-gems/ /tmp/ruby-gems/
RUN ruby /tmp/kitforge-ruby-gems.rb install /tmp/ruby-gems json=2.21.2 && \
    find /usr/local/lib/ruby \( -name gem_make.out -o -name mkmf.log \) -delete && \
    rm -rf /tmp/ruby-gems /tmp/kitforge-ruby-gems.rb
WORKDIR /var/www/discourse
COPY vendored/discourse-src/ /var/www/discourse/
RUN bundle install --local --jobs "$(nproc)" && bundle check && \
    rm -rf vendor/cache vendor/bundle/ruby/*/cache && \
    find vendor/bundle \( -name '*.o' -o -name '*.a' -o -name mkmf.log -o -name gem_make.out \) -delete && \
    chmod -R go-w vendor/bundle && \
    bundle check
COPY vendored/downloads/ /downloads/
RUN cd /downloads && printf '%s\n' '5ba807e38a6bcb7c3c96a166485e270c5017aaa6b166f0440dc4b2badf6e6167  ImageMagick-7.1.2-36.tar.gz' | sha256sum -c -
RUN mkdir -p /tmp/im && tar -xzf /downloads/ImageMagick-7.1.2-36.tar.gz -C /tmp/im --strip-components 1 --no-same-owner && cd /tmp/im && ./configure --prefix=/usr/local --without-gcc-arch --disable-shared --enable-static --enable-delegate-build --enable-bounds-checking --enable-hdri --enable-hugepages --with-threads --with-modules --with-quantum-depth=16 --without-magick-plus-plus --with-bzlib --with-zlib --without-autotrace --with-freetype --with-jpeg --without-lcms --with-lzma --with-png --with-tiff --with-heic --with-rsvg --with-webp && make -j"$(nproc)" && make install DESTDIR=/opt/imagemagick && cd / && rm -rf /tmp/im
RUN cd /opt/imagemagick/usr/local && rm -rf include lib/pkgconfig share/doc share/man bin/MagickCore-config bin/MagickWand-config && rm -f lib/*.a lib/*.la
RUN ! grep -E -e '-m(tune|arch|cpu)=' /opt/imagemagick/usr/local/lib/ImageMagick-7.1.2/config-Q16HDRI/configure.xml && /opt/imagemagick/usr/local/bin/magick -version | grep -q '^Version: ImageMagick 7.1.2-36 ' && test "$(/opt/imagemagick/usr/local/bin/magick -version | grep -o -e png -e tiff -e jpeg -e freetype -e heic -e webp | sort -u | wc -l)" -eq 6
RUN mkdir -p /opt/imagemagick/usr/local/share/readystack && printf '%s\n' '{"bomFormat":"CycloneDX","specVersion":"1.5","version":1,"metadata":{"properties":[{"name":"readystack:declared-by","value":"strategies/discourse.json source.offline_build_cmds"}]},"components":[{"type":"application","name":"imagemagick","version":"7.1.2-36","cpe":"cpe:2.3:a:imagemagick:imagemagick:7.1.2-36:*:*:*:*:*:*:*","purl":"pkg:generic/imagemagick@7.1.2-36"}]}' > /opt/imagemagick/usr/local/share/readystack/imagemagick.cdx.json
FROM ubuntu:24.04@sha256:261d8cb462e9e7dba34577fd5e443220b1d9cc650157958bbab4523a5c5124e2
ENV DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8 RAILS_ENV=production RAILS_LOG_TO_STDOUT=1 LOAD_PLUGINS=1 UNICORN_BIND_ALL=true UNICORN_PORT=3000 UNICORN_SIDEKIQS=1 DISCOURSE_SERVE_STATIC_ASSETS=true RUBY_YJIT_ENABLE=1 DISCOURSE_ENABLE_VIPS_IMAGE_PROCESSING=false
RUN --mount=type=bind,source=vendored/debs,target=/tmp/debs \
    set --; for f in /tmp/debs/*.deb; do [ -e "$f" ] && set -- "$@" "$f"; done; \
    for pass in 1 2 3 4 5; do [ $# -eq 0 ] || dpkg -i --skip-same-version "$@" >/dev/null 2>&1 && break; done; \
    dpkg --configure -a && bad= && for d in "$@"; do p=$(dpkg-deb -f "$d" Package) v=$(dpkg-deb -f "$d" Version); \
      case "$(dpkg-query -W -f='${Version} ${db:Status-Abbrev}' "$p" 2>/dev/null)" in "$v ii"*) ;; *) bad="$bad $p=$v" ;; esac; done && \
    { [ -z "$bad" ] || { echo "vendored debs not installed at their vendored version:$bad" >&2; false; }; } && \
    rm -rf /var/lib/apt/lists/* \
           /var/log/dpkg.log /var/log/alternatives.log /var/log/apt /var/cache/ldconfig/aux-cache /var/cache/fontconfig
ARG SOURCE_DATE_EPOCH=1796822769
RUN groupadd -r discourse && useradd -r -g discourse -s /bin/sh -d /home/discourse -m discourse && \
    : "${SOURCE_DATE_EPOCH:?SOURCE_DATE_EPOCH must be set for a reproducible build}" && \
    sed -ri "s/^([^:]*:[^:]*):[0-9]*:/\1:$((SOURCE_DATE_EPOCH/86400)):/" /etc/shadow && \
    rm -f /etc/passwd- /etc/shadow- /etc/group- /etc/gshadow-
COPY --from=rubybuild /usr/local/bin/ /usr/local/bin/
COPY --from=rubybuild /usr/local/lib/ /usr/local/lib/
COPY --from=rubybuild --chown=discourse:discourse /var/www/discourse /var/www/discourse
COPY --from=rubybuild /opt/imagemagick/usr/local/ /usr/local/
COPY discourse-entrypoint.sh /usr/local/bin/discourse-entrypoint.sh
RUN ! ldd /usr/local/bin/magick | grep -F 'not found' && magick -version | grep -q 'ImageMagick 7.1.2-36 ' && magick -list font | grep -q NimbusSans-Regular && \
    test -s /var/www/discourse/docs/ADMIN-QUICK-START-GUIDE.md && \
    test -s /var/www/discourse/vendor/runtime_node_modules/moment/moment.js && test -d /var/www/discourse/vendor/runtime_node_modules/highlightjs/languages && test -s /var/www/discourse/frontend/discourse/app/loader.js && \
    mkdir -p /var/www/discourse/public/uploads /var/www/discourse/public/backups /var/www/discourse/tmp /var/www/discourse/log && chown -R discourse:discourse /var/www/discourse/public/uploads /var/www/discourse/public/backups /var/www/discourse/tmp /var/www/discourse/log && \
    chmod 0755 /usr/local/bin/discourse-entrypoint.sh && \
    ldconfig && rm -f /var/cache/ldconfig/aux-cache && \
    ruby --version | grep -qF 'ruby 4.0.10'
LABEL org.opencontainers.image.title="Discourse"
LABEL org.opencontainers.image.description="Discourse built from source on Ubuntu 24.04: non-root Pitchfork web server with supervised Sidekiq; needs PostgreSQL (pgvector) and Redis"
LABEL org.opencontainers.image.version="v2026.11.0-CE-ubuntu24.04-r4"
LABEL org.opencontainers.image.revision="d452f325649fb2daae49cdc103180b10a3bd0f14"
LABEL org.opencontainers.image.licenses="GPL-2.0-or-later"
LABEL org.opencontainers.image.source="https://github.com/readystack-dev/discourse"
LABEL org.opencontainers.image.vendor="ReadyStack.dev"
LABEL readystack.product="discourse"
LABEL readystack.edition="CE"
LABEL readystack.build_method="source-rebuild-ruby"
LABEL readystack.upstream.source="https://github.com/discourse/discourse"
LABEL org.opencontainers.image.url="https://readystack.dev/products/discourse"
LABEL org.opencontainers.image.documentation="https://github.com/readystack-dev/discourse#readme"
LABEL org.opencontainers.image.authors="ReadyStack <contact@readystack.dev>"
HEALTHCHECK --interval=10s --timeout=30s --start-period=600s \
  CMD curl -fsS -o /dev/null http://127.0.0.1:3000/srv/status || exit 1
USER discourse
WORKDIR /var/www/discourse
EXPOSE 3000
ENTRYPOINT ["/usr/local/bin/discourse-entrypoint.sh"]
CMD ["bin/pitchfork", "-E", "production", "-c", "config/pitchfork.conf.rb"]
