From: Ahmad Nouralizadeh <ahmad.mlists@gmail.com>
Subject: Reusing NUMA Subsystem
Date: Sun, 5 Jul 2020 02:10:10 +0430
Message-ID: <CAMYFX7k==W59rZhVGfS+W2tfp=mJPnh9W0R7bXtBvmKRjC1VVw@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20161025;
        h=mime-version:from:date:message-id:subject:to;
        bh=dHd7OlMJbRVL+WwzcOX/spXjtt8CGGJ+LUaRL7HUsBo=;
        b=nZS+YPsa5wv2ZOVf18SE397WUb9uULvbpYtRNw44OKs0aOkqUeR3WOrvC6yZK70vXF
         GcHW9LAQRLOQcdPU1vyrT7yGvZqgg4NvBnB+WrUG63617T1SdiFZFbGj64u/NZekdfeQ
         H6JRaUgHbaNkcBDeCYqvR7stKMzNLtTDlHpHoBv0sansZmCMmIMOo8NVtlpd/UeZzkg4
         v2Kw/puW0XLR/7HINXaq1zCUaAt9gIZQKsFas6jXc1TrsLubd8J4wqlmkY8LDer/Hl3m
         3CuZZDFrkXgNSJS1ba3PS2CWTeloB7E74JgmJQNYkf9poEM5qG3hnL46JmC9d73VfPke
         iQaQ==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hi,

I have to isolate part of my DRAM (e.g., a rank) and allocate data,
selectively, only from that portion. It seems that the NUMA subsystem
will be a suitable option. Am I right? Could somebody tell me where
should I start? Should I use "CONFIG_NUMA" or "CONFIG_NUMA_EMU"?
Any help would be greatly appreciated!

Regards.
