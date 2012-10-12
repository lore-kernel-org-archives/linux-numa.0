From: Andi Kleen <andi@firstfloor.org>
Subject: Re: [PATCH] Rewrite numastat to also show per-node process stats
Date: Fri, 12 Oct 2012 17:49:35 +0200
Message-ID: <20121012154935.GD16230@one.firstfloor.org>
References: <507114C6.5070505@redhat.com> <20121010184940.GA4612@sgi.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20121010184940.GA4612@sgi.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Cliff Wickman <cpw@sgi.com>
Cc: Bill Gray <bgray@redhat.com>, linux-numa@vger.kernel.org

On Wed, Oct 10, 2012 at 01:49:40PM -0500, Cliff Wickman wrote:
> Hi Bill,
> 
> Thanks.  This numastat works fine in my tests.
> It is included in numactl-2.0.8-rc6.tar.gz 
> at ftp://oss.sgi.com/www/projects/libnuma/download/
> 
> To all on linux-numa:
> 
> This makes 22 patches since release 2.0.7 in April of 2011. 
> It's way past due to release this as version 2.0.8.
> 
> I will do that very soon, unless any of you have found any reason not to. 

I'm not sure, did the IO affinity ever work on your SLES system?
iirc there were still some issues.

-Andi
