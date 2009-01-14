From: Cliff Wickman <cpw@sgi.com>
Subject: Re: Unexpected warning on non-NUMA host
Date: Wed, 14 Jan 2009 08:23:36 -0600
Message-ID: <20090114142336.GA17286@sgi.com>
References: <496741AD.7020006@sm.sony.co.jp> <20090109151536.GA8939@sgi.com> <496BF521.8000101@sm.sony.co.jp>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <496BF521.8000101@sm.sony.co.jp>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Kazunori Asayama <asayama@sm.sony.co.jp>
Cc: linux-numa@vger.kernel.org

On Tue, Jan 13, 2009 at 10:57:53AM +0900, Kazunori Asayama wrote:
> Cliff,
> 
> Cliff Wickman wrote:
> > In doing so, it emits the warning you see if it cannot open
> > /sys/devices/system/node.
> > It sets  maxconfigurednode = 0
> > Perhaps it shouldn't complain, but just go on quietly to avoid
> > the noise on a non-NUMA platform.
> > 
> > Any objection?
> 
> Sounds good for me.

That change is in the numactl-2.0.3-rc1.tar.gz

There will be more changes soon, as Andi and Bernhard have posted some
patches that I haven't gotten to yet.

-Cliff
-- 
Cliff Wickman
Silicon Graphics, Inc.
cpw@sgi.com
(651) 683-3824
