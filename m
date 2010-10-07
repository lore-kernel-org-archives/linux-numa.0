From: Cliff Wickman <cpw@sgi.com>
Subject: [PATCH] libnuma: numa_node_to_cpus() warning
Date: Thu, 07 Oct 2010 08:25:34 -0500
Message-ID: <E1P3qTW-0008PA-CA@eag09.americas.sgi.com>
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

From: Cliff Wickman <cpw@sgi.com>

We have occasionally seen the "/sys not mounted or invalid. Assuming one node:"
warning from numa_node_to_cpus_v2(). But we have no clue why.
This patch adds a bit more verbosity to the warning message.

Signed-off-by: Cliff Wickman <cpw@sgi.com>
---
 libnuma.c |    2 ++
 1 file changed, 2 insertions(+)

Index: numactl-dev/libnuma.c
===================================================================
--- numactl-dev.orig/libnuma.c
+++ numactl-dev/libnuma.c
@@ -1342,6 +1342,8 @@ numa_node_to_cpus_v2(int node, struct bi
 		numa_warn(W_nosysfs2,
 		   "/sys not mounted or invalid. Assuming one node: %s",
 			  strerror(errno)); 
+		numa_warn(W_nosysfs2,
+		   "(cannot open or correctly parse %s)", fn);
 		numa_bitmask_setall(mask);
 		err = -1;
 	} 
