From: Irsa Lobard <www.upl.com@googlemail.com>
Subject: Fwd: memleak with node_cpu_mask_v2;
Date: Tue, 12 Aug 2014 10:15:23 +0200
Message-ID: <CAM44gSyOiHza9B+pohH18rW6O1md0mS2_+wxhwHCMAnxUt8HEA@mail.gmail.com>
References: <CAM44gSwU2Mg9QTuMyPbhGJ_N_LTszLGAMCqHQSxMFJYGhOaAJw@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :content-type;
        bh=C/wiiW3havKU4DOTtGFQ66f4aIl6O7ytOVj9/m03MIY=;
        b=VqqGkGCTkPOLbWuTEtLiKB2EaN5oxgbyqfvIlkyDvz4NIEmjwPwYxsqdef6wS0hotG
         10MAZ5O0iIPtxiT6+EObjYTSI2rSuurP/vS8jw6ZKiHx0YL6z7IqzZF+HjVcMURll+a/
         VcifhpRP1seCuYYpNV82l21fp7MfFYQ9u9bimu+CFT7qH9wKmPos540eNURngG0Jdtm/
         zJfpumwFBxDYtkL1Mw3W1QzrU4jwo6719RkKb5MmCtMhv5kIVpI9UeIwyzboNgWOzNzF
         LgqghqzJOBvMAyH2TvmbOmhm3fDVYFn+rUlpLTKdQLf0O2o6P74DZIe2eYOSIIzzGP8l
         M/GQ==
In-Reply-To: <CAM44gSwU2Mg9QTuMyPbhGJ_N_LTszLGAMCqHQSxMFJYGhOaAJw@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hello,
if I'm not mistaken, there is a memleak in numa_node_to_cpus_v2():

==8083==    at 0x4C29DB4: calloc (in
/usr/lib/valgrind/vgpreload_memcheck-amd64-linux.so)
==8083==    by 0x9AD0F8: init_node_cpu_mask_v2 (in)
==8083==    by 0x9AD598: numa_node_to_cpus@@libnuma_1.2 (in)
==8083==    by 0x42920B: get_cpu_mask_for_nodes (main.c)

Who will fix it?

Thanks Irsa
