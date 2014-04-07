From: Christoph Lameter <cl@linux.com>
Subject: Re: numastats updates
Date: Mon, 7 Apr 2014 10:47:05 -0500 (CDT)
Message-ID: <alpine.DEB.2.10.1404071044310.9896@nuc>
References: <533D3BC7.8010309@oracle.com> <20140407013932.GU22728@two.firstfloor.org>
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <20140407013932.GU22728@two.firstfloor.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20140121; t=1396885627;
	bh=skOZnRqh5l16YKUUv3eEYtwi8vWwFJSYmK55wfYa0vU=;
	h=Received:Received:Received:Received:Date:From:To:Subject:
	 Message-ID:Content-Type;
	b=Vee4wl7w4mIBJtY2kLXTWybDoCTNojpely5sXddnqLB8elQQwZy7aHDzhLb58m5Mw
	 RtYzFnW/BmLoR46RKEfWUY0o5gWVFDYimrCMvsdeUVewrdmvpdy7UCPlYlXkcuTLfg
	 LDwLtsSpgAi92FuvI75lCb+K7CGa9fxvXYG74tYb6xmEkfvxGlzbOU3jri7Kr1hAQv
	 ne2EjmPpGJgwP9IEMKeSq40cLMwCJScIh/n23y9SviglEo+whEuf5RoFfWohe4RVap
	 2NfGjhLaw2PZyvCO/zBHxPpoD4xMHbl3tV7JrG/HKID3qNA5VosCPkOWZLQ+3C5qQc
	 3erGS5z0qVieg==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>, linux-numa@vger.kernel.org, ltp-list <ltp-list@lists.sourceforge.net>

On Mon, 7 Apr 2014, Andi Kleen wrote:

> >   * starts a binary with the specified numa memory policy using
> > numactl (or a like):
> >     numactl --interleave=all get_some_memory_with_malloc_and_write_it
> >   * `sleep` for few seconds
> >   * numastat > /tmp/after
> >   * compares /tmp/before and /tmp/after to check that the numa policy
> > was applied the right way
> >
> > But the problem is that on a host with many NUMA nodes (8) the process
> > of updating that numastats statistics takes some time. Even 10 seconds
> > may be not enough. Therefore the test fails.
> >
> > Is there a direct or indirect way to force the kernel to update the
> > NUMA statistics?
>
> Not currently. It depends on how much memory you have and subsequent
> operations. I guess would need to add one.

The kernel vm statistics are brought up to date with the default
settings every 2 seconds.

The interval is controlled via /proc/sys/vm/stat_interval

Check the value that you have setup there.
