From: Filipe Brandenburger <filbranden@gmail.com>
Subject: libnuma/numactl 2.0.14 available
Date: Thu, 17 Sep 2020 20:29:54 -0700
Message-ID: <CABe66sVC1mDRr0BMB+JsbmxmAC4nDhpuvNj+6_J4mTb3H6dR_A@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20161025;
        h=mime-version:from:date:message-id:subject:to;
        bh=ow4qp6l+6o8CNGO2pU4FboUgcRC1XVV7JJw2lcMn+Zg=;
        b=lHOAjbdtjuTdiFYmd2HaKWj4Q49MJ0dy5ZqCA3hNwrqiwmRHt3wl1/d+mC6tWqc52e
         HxkcI09rM4nh+x8jjPwg3j0DparH/ppPVqUEBWYL6qUO0MfYpRHlW/apsvU8hHnnDvqi
         4YQ7DCD3czvCSJWOYg4n6cL2MT1U3QnKRmTxDv3jA5vcsRsOg0nk91RismagkjiWBunN
         BsVpvqRk+iEyxsbL0Gr01wB3H4zvHnAMThAT+l3rOX9SjiYrz5gFC4N8EE0HVflCvFCU
         mDkCKuYTevGlG6/f7yQ6iM2nJl8MkpJRJxvn+ishrLNkuBsjQlRZr55sJd60i1MYYvqK
         CnAw==
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

The current version of libnuma and numactl is now released as 2.0.14.

Among other fixes, the current version fixes the LTO build under gcc 10.

The latest tarball is available for download at:
https://github.com/numactl/numactl/releases/download/v2.0.14/numactl-2.0.14.tar.gz

Which is a build of the git repo at tag v2.0.14:
https://github.com/numactl/numactl/releases/tag/v2.0.14

The changes since last release can be seen here:
https://github.com/numactl/numactl/compare/v2.0.13...v2.0.14

To report issues and send PRs:
https://github.com/numactl/numactl

Thanks!
Filipe
