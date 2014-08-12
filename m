From: Irsa Lobard <www.upl.com@googlemail.com>
Subject: memleak with node_cpu_mask_v2;
Date: Tue, 12 Aug 2014 10:08:39 +0200
Message-ID: <CAM44gSwU2Mg9QTuMyPbhGJ_N_LTszLGAMCqHQSxMFJYGhOaAJw@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20120113;
        h=mime-version:date:message-id:subject:from:to:content-type;
        bh=1z3RKW0lZFPDFlXVOz5XqTA4RsIIEvZI5QKUWAQuls8=;
        b=yngURGPdV7gjHWHjdimI2tQpFT/5hU8pZyiDgBJOoqLwj5Zp6cZPOeoOalguxROpsx
         dXssnNoLwlHxCrr8ZuKBifA1T18Y6HDbUcND/BNvMjUy1uLIZB/BWygY86MmSRXttRhD
         MTOI2j4YZACeWNiS+euw1FsEiW1Lv/Fha+Yo0nIiLKbPi5wl1HTYKutRsZs3Fxf1JNrM
         TzNqUT/Hj9Dcq6dOWVcIm8zTOglYegsH3t527wBlp1IuSVH2aaJU1Pac2qy/ji3Ee7tU
         3jpCGd/swx1b30n5oOf34E7WWo4GbqGwHggaoiSNGPwfnOOpBLnCEbQRgISWssHxUXWh
         18nw==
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

Thanks
