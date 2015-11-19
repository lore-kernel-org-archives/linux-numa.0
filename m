From: Thierry Fauck <tfauck@free.fr>
Subject: [PATCH] Subject: [PATCH] /sys not mounted on non sequential cpus list
Date: Thu, 19 Nov 2015 12:41:16 +0100
Message-ID: <1447933276-18804-1-git-send-email-tfauck@free.fr>
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org
Cc: ianw@debian.org, hannsj_uhl@de.ibm.com, tfauck@free.fr

	On multiple node systems like ppc64, node numbers are not sequentials
	and an error message libnuma: Warning: /sys not mounted or invalid
	appears when looking for secondary nodes.
	and cpu numbers are n necessarily sequential, or node numbers
.
---
 libnuma.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

Signed-off-by: Thierry Fauck <tfauck@free.fr>

diff --git a/libnuma.c b/libnuma.c
index 091261c..d8f771a 100644
--- a/libnuma.c
+++ b/libnuma.c
@@ -1274,11 +1274,13 @@ numa_node_to_cpus_v1(int node, unsigned long *buffer, int bufferlen)
 	sprintf(fn, "/sys/devices/system/node/node%d/cpumap", node);
 	f = fopen(fn, "r");
 	if (!f || getdelim(&line, &len, '\n', f) < 1) {
-		numa_warn(W_nosysfs2,
-		   "/sys not mounted or invalid. Assuming one node: %s",
-			  strerror(errno));
-		numa_warn(W_nosysfs2,
-		   "(cannot open or correctly parse %s)", fn);
+		if (f) {
+		   numa_warn(W_nosysfs2,
+		      "/sys not mounted or invalid. Assuming one node: %s",
+			     strerror(errno));
+		   numa_warn(W_nosysfs2,
+		      "(cannot open or correctly parse %s)", fn);
+		}
 		bitmask.maskp = (unsigned long *)mask;
 		bitmask.size  = buflen_needed * 8;
 		numa_bitmask_setall(&bitmask);
@@ -1353,11 +1355,13 @@ numa_node_to_cpus_v2(int node, struct bitmask *buffer)
 	sprintf(fn, "/sys/devices/system/node/node%d/cpumap", node); 
 	f = fopen(fn, "r"); 
 	if (!f || getdelim(&line, &len, '\n', f) < 1) { 
-		numa_warn(W_nosysfs2,
-		   "/sys not mounted or invalid. Assuming one node: %s",
-			  strerror(errno)); 
-		numa_warn(W_nosysfs2,
-		   "(cannot open or correctly parse %s)", fn);
+		if (f) {
+		   numa_warn(W_nosysfs2,
+		      "/sys not mounted or invalid. Assuming one node: %s",
+			     strerror(errno)); 
+		   numa_warn(W_nosysfs2,
+		      "(cannot open or correctly parse %s)", fn);
+		}
 		numa_bitmask_setall(mask);
 		err = -1;
 	} 
-- 
1.8.3.1
