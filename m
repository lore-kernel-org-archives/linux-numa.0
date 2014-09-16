From: Ganapatrao Kulkarni <gpkulkarni@gmail.com>
Subject: move_pages fails on 2 node system
Date: Tue, 16 Sep 2014 15:28:43 +0530
Message-ID: <CAFpQJXUR_ghZVhgtxi6X7gvmk2mbA1gTYzd47ohv65ex63rAbw@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:date:message-id:subject:from:to:content-type;
        bh=CdEpak8Qakmy2HLdEMO5pkIj1CeudHa3LLKMmgqt/SM=;
        b=SvIyfD3OTOSu84JF5SAxWks7/st/gO0pqhCZ5rO/DbaPDKZQYSQc7H+CPk+Kq8jpLb
         lBzbeuMOgR4P+lcr28XkB4TJOSezPaMshEcZ7Kb+t9W+v7DOudKhZ/p3V0G1PZBfmt1V
         t6nvsrTAEQhsHbLuMQTCYthRIGVfvl/ChDRF1Cjo2URWwoeiXf4P4XZt+1zhLAXjiZT2
         kjN20Q69Ft/s0Hwa4nOVm1UnrXprI297ENWa/0oQut9TnntdXUK+pKjUHdn5+12wjyZZ
         FGHEJOGgvTBCOCkXLDRrEWuylx8rSYoBFpSEZELLZ0B0eCAT/5F5A1tBz1tCzpy/+KyV
         6IUw==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hi,

i have come across a bug(likely) when ran move_pages test for 2 node system.
below patch fixes the issue.


diff --git a/test/move_pages.c b/test/move_pages.c
index 70c6556..bab152d 100755
--- a/test/move_pages.c
+++ b/test/move_pages.c
@@ -29,6 +29,7 @@ int main(int argc, char **argv)
        pagesize = getpagesize();

        nr_nodes = numa_max_node();
+       nr_nodes = nr_nodes + 1;

        if (nr_nodes < 2) {
                printf("A minimum of 2 nodes is required for this test.\n");
gkulkarni@mypc>numactl-2.0.9>>




thanks
Ganapat
