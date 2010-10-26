From: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Subject: NUMA page allocation from next Node
Date: Tue, 26 Oct 2010 21:57:53 +0530
Message-ID: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:received:mime-version:received:from:date
         :message-id:subject:to:content-type;
        bh=aUIyvInAAWxJn0DBDg3NItJv4q7z6KAtzmTz+jyKmjU=;
        b=sURaXCB0wdZLdcuNH7x36YSyD2M6Hg937HNcNpwjhHX3edKXZRF+IwRPr82EyQTY2L
         ABNXrKylt2Sz/FsZzaUAKwY1wD1X+Wx5Io7vrEK0vC1Xg+0X72iCo+IFyM3HNpluS5JY
         v0jtdgz5wE62Pup2ul2C++JPXnEda2jHZlVy4=
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Dear All,

Today, we experienced abnormal memory allocation behavior.
I do not know whether this is the expected behavior or due to misconfiguration.

I have two node NUMA system and 100G TMPFS mount.

1. When "dd" running freely (without CPU affinity) all memory pages
were allocated from NODE 0 and then from NODE 1.

2. When "dd" running bound (using taskset) to CPU core in NODE 1 ....
    All memory pages were started to be allocated from NODE 1.
    BUT machine stopped responding after exhausting NODE 1.
    No memory pages were started to be allocated from NODE 0.

Why "dd" cannot allocate memory from NODE 0 when it is running bound
to NODE 1 CPU core ?

Please help.
I am using SLES 11 with 2.6.27 kernel.
__
Tharindu R Bamunuarachchi.
