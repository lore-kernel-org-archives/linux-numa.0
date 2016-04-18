From: Mike Frysinger <vapier@gentoo.org>
Subject: [PATCH] fix building as PIEs on x86
Date: Mon, 18 Apr 2016 18:56:22 -0400
Message-ID: <1461020182-20317-1-git-send-email-vapier@gentoo.org>
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

You can't declare ebx as clobbered with most versions of gcc when you
build as PIC/PIE.  Save/restore the code ourselves using xchg & esi.

Signed-off-by: Mike Frysinger <vapier@gentoo.org>
---
 clearcache.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/clearcache.c b/clearcache.c
index 82469c1..4acf024 100644
--- a/clearcache.c
+++ b/clearcache.c
@@ -57,7 +57,7 @@ void clearcache(unsigned char *mem, unsigned size)
 #if defined(__i386__) || defined(__x86_64__)
 	unsigned i, cl, eax, feat;
 	/* get clflush unit and feature */
-	asm("cpuid" : "=a" (eax), "=b" (cl), "=d" (feat) : "0" (1) : "cx");
+	asm("xchg %%ebx, %%esi; cpuid; xchg %%esi, %%ebx;" : "=a" (eax), "=S" (cl), "=d" (feat) : "0" (1) : "cx");
 	if (!(feat & (1 << 19)))
 		fallback_clearcache();
 	cl = ((cl >> 8) & 0xff) * 8;
-- 
2.7.4
