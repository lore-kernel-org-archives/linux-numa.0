From: Jon Stanley <jonstanley@gmail.com>
Subject: numactl using it's own affinity to determine CPU set
Date: Mon, 22 Oct 2012 15:35:42 -0400
Message-ID: <CALY6xnjEHtoTjiPU=jTDSppKkYdCqZMC-tnNYYf54zbMzhZeTQ@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:from:date:message-id:subject:to:content-type;
        bh=p9WLAPWCHcOGWyUcx7Zj056v0QWMwkiWR15ITQ735hI=;
        b=JyJ6rBiV4ZF4beibNe4gXaJpkqpqLVzPvG6I/1npOQLi/dKlVF01atjg1GxpL7raYk
         9jzNC/wWyRGO4fg6Q/LF3SZJOtvrNII4+QJxOE95r+YhQN2O7b7XYKhlJX67bG+v4OZ+
         iYZe0apAlnz0jhRtVzJSRboMW3jA04VvBP10wFonRCG/niqLHlH1z8mVa1mMaV/lRaXD
         vEi41JKwmYtYp05OKHOO0E710UKIOCyJ+dgVQOu+MR8oTWvLkuL6ibzzFBUPSXGmahDM
         p8+uRsaoygr8BUg/U1hMRkLTy3YcfCm+W7/aarb9fsJk10GcAPm8Pzp99OMrkDqTo5cF
         QxEg==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org, pholasek@redhat.com

If you set the affinity of your shell to be a subset of the available
CPUs, and then attempt to use numactl to bind to something that is not
in that affinity mask, the attempt will fail. I thought that this was
fixed in the current numactl 2.0.8, but it doesn't seem to be.

A simple reproducer on a 2-node 8-core system is as such:

$ numactl --physcpubind=5 ls
<see directory goodness>
$ taskset -p f $$
$ numactl --physcpubind=5 ls
libnuma: Warning: cpu argument 5 is out of range
<snip>

Let me know if more info is required.
