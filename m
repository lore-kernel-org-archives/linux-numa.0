From: "Jan Beulich" <JBeulich@novell.com>
Subject: [PATCH] libnuma: fix memory corruption
Date: Tue, 22 Jun 2010 07:58:51 +0100
Message-ID: <4C207B4B02000078000078DB@vpn.id2.novell.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 8BIT
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: linux-numa@vger.kernel.org
Cc: Thomas Renninger <trenn.EMEA5-1.EMEA5@suse.de>

Applying strlen() to the result of strncpy() isn't valid...

Signed-off-by: Jan Beulich <jbeulich@novell.com>
Cc: Thomas Renninger <trenn@suse.de>

--- 2.0.4-rc2.orig/libnuma.c	2010-04-09 14:25:48.000000000 +0200
+++ 2.0.4-rc2/libnuma.c	2010-06-09 10:22:33.000000000 +0200
@@ -461,10 +461,13 @@ set_task_constraints(void)
 				read_mask(mask, numa_all_nodes_ptr);
 		}
 		if (strncmp(buffer,"Mems_allowed_list:",18) == 0) {
-			nodes_allowed_list = malloc(strlen(buffer)-18);
-			strncpy(nodes_allowed_list, buffer + 19,
-				strlen(buffer) - 19);
-			nodes_allowed_list[strlen(nodes_allowed_list)-1] = '\0';
+			size_t len = strlen(mask);
+
+			nodes_allowed_list = malloc(len);
+			if (nodes_allowed_list) {
+				memcpy(nodes_allowed_list, mask, len-1);
+				nodes_allowed_list[len-1] = '\0';
+			}
 		}
 	}
 	fclose(f);

