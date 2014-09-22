From: Ganapatrao Kulkarni <gpkulkarni@gmail.com>
Subject: tshared fails
Date: Mon, 22 Sep 2014 09:35:08 +0530
Message-ID: <CAFpQJXXR5quD-1wfagtao8SBDt3+SsEjVmt4t-YTqyBtPCV95w@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:date:message-id:subject:from:to:content-type;
        bh=hMaLtXzUzToPnUvpSY2NO81uddmilJIFuCqe3PGsdos=;
        b=lSghz8XYFR1avob5ssG6ijLyQP8IC3JxyxpBYeQUnmm0i6PM0vQTDMOUpNVH2AliiS
         VeNBjEp8/z1jb2ljRdTB+/MrRTx1XlPV7l3gENS4tcFDYw3upgjXNsb1bDgsj5KtpCdv
         z2IXTKNduf7IwS4dpv+WcrfRkjNuFTA9wxyPOmtQ5RIS0q5FeWpbG13rUe4ZVIVlmkZw
         13ugHpNz8koGhrUNFLcxVDDTHWtsyvCkyCxZflhgiUj28QDrl4mJZSMUTItJVdoyr9ju
         vU8pFLZKqweeCSkonnffUoFASZYe30rOopQP3cbHDbcgn0LiLAkBP2BSNSjLw97h4BKB
         r8tg==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hi,

i am trying to run numactl test tshared on our platform for which i
have ported numa support.
i am trying this with kernel version 3.17

the issue is numa_alloc_interleaved() fails. however same test case
passes, if  i do below changes.

1 if i just remove fork() in the tshared.c code. then this test passes.

2. also if i just change the flag of mmap to MAP_SHARED instead  MAP_PRIVATE
in function numa_alloc_interleaved_subset_v2, then test passes.

i don't see any dependency/relation on the arch specific code that i
have ported to this to fail.
any idea what is going wrong? has any one tested this test on x86 with
3.17 kernel?

i am using numactl 2.0.9

thanks
Ganapat
