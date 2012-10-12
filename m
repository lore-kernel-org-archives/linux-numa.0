From: Cliff Wickman <cpw@sgi.com>
Subject: Re: [PATCH] Rewrite numastat to also show per-node process stats
Date: Fri, 12 Oct 2012 11:49:03 -0500
Message-ID: <20121012164903.GA15601@sgi.com>
References: <507114C6.5070505@redhat.com> <20121010184940.GA4612@sgi.com> <20121012154935.GD16230@one.firstfloor.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20121012154935.GD16230@one.firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: Bill Gray <bgray@redhat.com>, linux-numa@vger.kernel.org

Hi Andi,

On Fri, Oct 12, 2012 at 05:49:35PM +0200, Andi Kleen wrote:
> On Wed, Oct 10, 2012 at 01:49:40PM -0500, Cliff Wickman wrote:
> > Hi Bill,
> > 
> > Thanks.  This numastat works fine in my tests.
> > It is included in numactl-2.0.8-rc6.tar.gz 
> > at ftp://oss.sgi.com/www/projects/libnuma/download/
> > 
> > To all on linux-numa:
> > 
> > This makes 22 patches since release 2.0.7 in April of 2011. 
> > It's way past due to release this as version 2.0.8.
> > 
> > I will do that very soon, unless any of you have found any reason not to. 
> 
> I'm not sure, did the IO affinity ever work on your SLES system?
> iirc there were still some issues.
> 
> -Andi

Yes, test/regress-io still fails for me.

> ./regress-io
testing ./node-parse file:.
libnuma: Warning: Cannot find block device 7:7 in sysfs for `.'
Failed to convert `file:.'
failed
testing ./node-parse ip:8.8.8.8
libnuma: Warning: Kernel does not know node mask for device
`/devices/pci0001:00/0001:00:04.0/'
Failed to convert `ip:8.8.8.8'
failed
...

I could use some help to fix that.  I haven't dug into it.
But IMO that shouldn't hold up all the other fixes that have been
accumulated in 2.0.8.

-- 
Cliff Wickman
SGI
cpw@sgi.com
(651) 683-3824
