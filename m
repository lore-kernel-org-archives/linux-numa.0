From: Petr Holasek <pholasek@redhat.com>
Subject: [PATCH] libnuma: more verbose warning
Date: Fri, 06 Jan 2012 09:38:47 -0500 (EST)
Message-ID: <aa03bce8-6569-41fc-a4d8-2a9335a6eafa@zmail15.collab.prod.int.phx2.redhat.com>
References: <131ed8d9-5673-47c6-bf20-d523729fab22@zmail15.collab.prod.int.phx2.redhat.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <131ed8d9-5673-47c6-bf20-d523729fab22@zmail15.collab.prod.int.phx2.redhat.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: cpw@sgi.com
Cc: linux-numa@vger.kernel.org

From: Petr Holasek <pholasek@redhat.com>

This patch fix warning message in numa_node_to_cpus_v1 function
to be more verbose like in its v2.
--
--- libnuma.c.orig	2012-01-04 12:34:56.020982842 +0100
+++ libnuma.c	2012-01-06 15:04:24.774418535 +0100
@@ -1287,6 +1287,8 @@ numa_node_to_cpus_v1(int node, unsigned 
 		numa_warn(W_nosysfs2,
 		   "/sys not mounted or invalid. Assuming one node: %s",
 			  strerror(errno));
+		numa_warn(W_nosysfs2,
+		   "(cannot open or correctly parse %s)", fn);
 		bitmask.maskp = (unsigned long *)mask;
 		bitmask.size  = buflen_needed * 8;
 		numa_bitmask_setall(&bitmask);
 
