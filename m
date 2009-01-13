From: Kazunori Asayama <asayama@sm.sony.co.jp>
Subject: Re: Unexpected warning on non-NUMA host
Date: Tue, 13 Jan 2009 10:57:53 +0900
Message-ID: <496BF521.8000101@sm.sony.co.jp>
References: <496741AD.7020006@sm.sony.co.jp> <20090109151536.GA8939@sgi.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <20090109151536.GA8939@sgi.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Cliff Wickman <cpw@sgi.com>
Cc: linux-numa@vger.kernel.org

Cliff,

Cliff Wickman wrote:
> In doing so, it emits the warning you see if it cannot open
> /sys/devices/system/node.
> It sets  maxconfigurednode = 0
> Perhaps it shouldn't complain, but just go on quietly to avoid
> the noise on a non-NUMA platform.
> 
> Any objection?

Sounds good for me.

Thanks,
-- 
(Kazunori Asayama
  (asayama@sm.sony.co.jp))
t
