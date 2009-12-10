From: Andi Kleen <andi@firstfloor.org>
Subject: [PATCH] Fix make clean for tests in numactl-2.0.4-rc1
Date: Thu, 10 Dec 2009 15:11:33 +0100
Message-ID: <20091210141133.GA11144@basil.fritz.box>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: cpw@sgi.com, linux-numa@vger.kernel.org


"make clean" leaves test/move_pages around. Add it to CLEANFILES

-Andi

---

--- numactl-2.0.4-rc1/Makefile~	2009-08-31 14:37:13.000000000 +0200
+++ numactl-2.0.4-rc1/Makefile	2009-12-10 15:08:14.000000000 +0100
@@ -30,7 +30,8 @@
 	      .depend .depend.X test/nodemap test/distance test/tbitmap \
 	      test/after test/before threadtest test_move_pages \
 	      test/mbind_mig_pages test/migrate_pages \
-	      migratepages migspeed migspeed.o libnuma.a
+	      migratepages migspeed migspeed.o libnuma.a \
+	      test/move_pages
 SOURCES := bitops.c libnuma.c distance.c memhog.c numactl.c numademo.c \
 	numamon.c shm.c stream_lib.c stream_main.c syscall.c util.c mt.c \
 	clearcache.c test/*.c

-- 
ak@linux.intel.com -- Speaking for myself only.
