From: Petr Holasek <pholasek@redhat.com>
Subject: [PATCH 7/7] libnuma: no warnings when there are holes in numbering of nodes
Date: Thu, 16 Aug 2012 17:16:36 +0200
Message-ID: <1345130196-24180-8-git-send-email-pholasek@redhat.com>
References: <1345130196-24180-1-git-send-email-pholasek@redhat.com>
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <1345130196-24180-1-git-send-email-pholasek@redhat.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Cliff Wickman <cpw@sgi.com>
Cc: linux-numa@vger.kernel.org, Anton Arapov <anton@redhat.com>, Petr Holasek <pholasek@redhat.com>

Some machines don't even export their 0th node to acpi tables when there
is no memory installed. This patch removes warning in such cases.

Signed-off-by: Petr Holasek <pholasek@redhat.com>
---
 numactl-2.0.8-rc4/distance.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/numactl-2.0.8-rc4/distance.c b/numactl-2.0.8-rc4/distance.c
index 2b48f97..4a26972 100755
--- a/numactl-2.0.8-rc4/distance.c
+++ b/numactl-2.0.8-rc4/distance.c
@@ -64,7 +64,7 @@ static int read_distance_table(void)
 		sprintf(fn, "/sys/devices/system/node/node%d/distance", nd);
 		dfh = fopen(fn, "r");
 		if (!dfh) {
-			if (errno == ENOENT && nd > 0)
+			if (errno == ENOENT)
 				err = 0;
 			if (!err && nd<maxnode)
 				continue;
-- 
1.7.11.4
