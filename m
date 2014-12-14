From: Ganapatrao Kulkarni <gpkulkarni@gmail.com>
Subject: Memory latency tests on NUMA
Date: Sat, 13 Dec 2014 17:30:20 -0800
Message-ID: <CAFpQJXV5C_bQ9MHCtZKN9452zBkSgdq8DqgF_pQ+cekNDvGUKQ@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:date:message-id:subject:from:to:content-type;
        bh=pe+NIMfPrg4tU7lR4P/fPz/WkdfuNS7nOMYj8G2DjY4=;
        b=P3Ed0vhYflx3bDljkSc/Y51OrAPYK1LGw92YTy3+maCM3yyyK3J4LlUps3MCZTwQgj
         d3FS0ia6hXjXeZwAUeOlVwtknAYDNlYAefy0Re31wmXwLf5nJinCDEdAnH69LD0Qe9ja
         dUydXRByjyLqUt+KEyRlJ09SCLvvKKDxwAX1yELeoWxZQ2xh0MZs4MUB9nx2xUEgeXET
         BrNSfA6kUs7jLLoOYd04Ed0UlKND2GVZwKL/c8h1vOroOal8JvVwHvitsSe4LmcVMbRA
         ZJ/xn3d4rwcPPE7BMzT9HHpqLmP78+xN0Tb54qUwNTwIOs4sxvT923f3a6FyBKrwDJ3i
         pGoA==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hi,

are there any tests which we can run to get the inter node memory
read/write latency on numa system.

is lmbench works well with NUMA kernel, if i a use with numactl command?
any one tried?

thanks
ganapat
