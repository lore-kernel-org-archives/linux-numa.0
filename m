From: Andi Kleen <andi@firstfloor.org>
Subject: Re: utility for numa placement of POSIX shared memory segments
Date: Sat, 15 Jan 2022 08:09:48 -0800
Message-ID: <20220115160946.uwur26u3zyzcwvzo@two.firstfloor.org>
References: <D6DA3DAD-286C-4D15-A394-447546711B79@grapentin.org>
 <20220115100542.qanbvb6dhz27sdyj@parabolabook-BM15.localdomain>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=firstfloor.org;
        s=mail; t=1642262988;
        bh=VfY6YB6nwgu6cb/yp4t7tnlSByg407hDsB9E4Wl6LEM=;
        h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
        b=tpPyNPBLqc3LuSqE4n2uk4+NRz7v02sNcpv0JPwUKc3WJEWQfaWWhKV0nHPE5zuNH
         TYBYalVFEBkrbe91L3dHXFzUXxVgBU0XuFYyUhbVwX6GlvRuO2IQ+lEBCTFPQJxXyo
         2JreekvF3QsrM1Ya+Q1WpkuKEE36Y11K26iByjYI=
Content-Disposition: inline
In-Reply-To: <20220115100542.qanbvb6dhz27sdyj@parabolabook-BM15.localdomain>
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andreas Grapentin <andreas@grapentin.org>
Cc: linux-numa@vger.kernel.org

On Sat, Jan 15, 2022 at 11:05:42AM +0100, Andreas Grapentin wrote:
> On Tue, Jan 11, 2022 at 07:28:37AM +0100, Andreas Grapentin wrote:
> > Hello,
> > 
> > I recently wrote out of necessity a small utility to move memory pages
> > of a posix named shared memory segment between NUMA nodes. A friend
> > pointed out that this utility could make a good addition to numactl,
> > maybe as a separate executable alongside migratepages.
> > 
> > The repository of the tools in question is already public and
> > available on github:
> > https://github.com/oaken-source/move_shmem_pages
> > 
> > Would this be a welcome addition to numactl? If so, I could prepare a
> > PR or two to the numactl github repository to add this functionality.

Thanks for the offer.

It could be useful, but numactl itself already has file shared memory
policy support, just not support for moving (and migrate_pages only
supports pid). So if it was added I would prefer having it as a new
argument to numactl instead of proliferating commands with different
syntax. It should be fairly straight forward there because
all the infrastructure to parse the arguments and map the pages is
already there.

-Andi
