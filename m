From: Petr Holasek <pholasek@redhat.com>
Subject: [PATCH] Makefile: install all available man pages
Date: Fri, 06 Jan 2012 09:38:53 -0500 (EST)
Message-ID: <3d1494e9-1997-4fd9-bdba-8020e1f1eea6@zmail15.collab.prod.int.phx2.redhat.com>
References: <36c3f964-bfa2-4840-8231-da19eccd99df@zmail15.collab.prod.int.phx2.redhat.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <36c3f964-bfa2-4840-8231-da19eccd99df@zmail15.collab.prod.int.phx2.redhat.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: cpw@sgi.com
Cc: linux-numa@vger.kernel.org

From: Petr Holasek <pholasek@redhat.com>

Current Makefile doesn't install man pages migspeed, migratepages
and numastat although they are in tarball.

--
--- Makefile.orig	2012-01-04 12:34:48.644982374 +0100
+++ Makefile	2012-01-06 14:19:03.987233904 +0100
@@ -147,7 +147,10 @@ install: numactl migratepages migspeed n
 	install -m 0755 numademo ${prefix}/bin
 	install -m 0755 memhog ${prefix}/bin
 	mkdir -p ${prefix}/share/man/man2 ${prefix}/share/man/man8 ${prefix}/share/man/man3
+	install -m 0644 migspeed.8 ${prefix}/share/man/man8
+	install -m 0644 migratepages.8 ${prefix}/share/man/man8
 	install -m 0644 numactl.8 ${prefix}/share/man/man8
+	install -m 0644 numastat.8 ${prefix}/share/man/man8
 	install -m 0644 numa.3 ${prefix}/share/man/man3
 	( cd ${prefix}/share/man/man3 ; for i in $$(./manlinks) ; do ln -sf numa.3 $$i.3 ; done )
 	mkdir -p ${libdir}
