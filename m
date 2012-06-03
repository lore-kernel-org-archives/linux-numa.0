From: Wei Chen <acee06.weichen@gmail.com>
Subject: A question about numa_set_membind()
Date: Sun, 3 Jun 2012 12:45:07 +0900
Message-ID: <CADbtAaKGc_N7xegjDixMiGJK85p0_Hm-O8yYvEA+4QkYQO0uDQ@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:date:message-id:subject:from:to:content-type;
        bh=yw8oKpe3a+B0jtuonrceSJzBAmGD9Pu/NzVacvPbvQc=;
        b=ngB/fNEllz8CXWRtN7iE1bt5KzgIuSPyn4my3ihsFUW9P7JvUecQsZRrXuO8yBgj8M
         Z7xEUcGhLB9Iijog0dAYAJIp6+dklrBESl4AtjCThtjzRkiXnYSQg4/qaf+W4HA78GX5
         ugR9pui8KnUzDzVi+IfDCdvDsniAGEsEPd2vTsyTS2BBExKJ327A1TkfFmGqe4waGx1q
         XAr03TLlKo1Nld1L0/oNHddgoEScv0vExmnqVy1M9CtXiflUR5uh3HiEtG31xg2kA3Ev
         IyGh+gEiSFGb6o+KjTHnYFZxlV5ZszWirrVm1YOP1qoOWzrjuPmIBNAqSHyh88x+ggSb
         nyoA==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Dear all,

Recently I am confused about numa_set_membind() for global arrays. If
we have a global array and later we call numa_set_membind() in our
code, will that global array be set to the node specified by the
nodemask_t. As I know, global array is allocated in the global data
area by the compiler before program executes. So I wonder whether
numa_set_membind() affects global variables and how. Besides, I would
like to know if there is one global data area for each node or all
memory only share one global data area. If all memory only share one
global data area, how to decide the distance between each node and the
global data area?

Thank you. I am looking forward to hearing from you.

Best regards,
Chen
