From: Andrew Morton <akpm@linux-foundation.org>
Subject: Re: Is it possible to disable numa_balance after boot?
Date: Mon, 6 Jan 2014 12:33:37 -0800
Message-ID: <20140106123337.c75b78bae6f1258065729ff0@linux-foundation.org>
References: <CAGz0_-2mkN=KCp=3WkPPVo2_JAtNJAkVpBcwfQ4LVr8R40P=tQ@mail.gmail.com>
	<20140104182235.GT20765@two.firstfloor.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <20140104182235.GT20765@two.firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Andi Kleen <andi@firstfloor.org>
Cc: Andreas Hollmann <hollmann@in.tum.de>, linux-numa <linux-numa@vger.kernel.org>, linux-mm@kvack.org, mgorman@suse.de

On Sat, 4 Jan 2014 19:22:35 +0100 Andi Kleen <andi@firstfloor.org> wrote:

> On Sat, Jan 04, 2014 at 06:46:55PM +0100, Andreas Hollmann wrote:
> > Hi,
> > 
> > is possible to turn of numa balancing (introduced in 3.8) in a running kernel?
> 
> 
> I submitted a patch to do it some time ago
> 
> https://lkml.org/lkml/2013/4/24/529
> 
> But it didn't seem to have made it in. Andrew? Mel?

Mel acked it and provided a followup documentation patch.  Redo and
resend, please?
