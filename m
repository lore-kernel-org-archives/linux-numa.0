From: Christoph Lameter <cl@linux.com>
Subject: Re: numastats updates
Date: Tue, 8 Apr 2014 11:57:58 -0500 (CDT)
Message-ID: <alpine.DEB.2.10.1404081153460.12735@nuc>
References: <533D3BC7.8010309@oracle.com> <20140407013932.GU22728@two.firstfloor.org> <alpine.DEB.2.10.1404071044310.9896@nuc> <5344288E.3090306@oracle.com>
Return-path: <owner-linux-mm@kvack.org>
In-Reply-To: <5344288E.3090306@oracle.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20140121; t=1396976281;
	bh=wq/PlV4KUNRNY/VXRziSpoWQsx97u2cABua8uvbwQc8=;
	h=Received:Received:Received:Received:Date:From:To:Subject:
	 Message-ID:Content-Type;
	b=l0Nn2X6WVmqkeon3MqyejV39V2adYrd8XhFlthrDT2w1p3QVJNNGhCDxZ1tl5TtIy
	 pnrIMmSd8Awj6vTMberEbDH7Vj4mWYq1McKyztZ2c+y7+85Jmel953cyBk/I+yVu2B
	 Ff11KDj4adGV73TP+XcqnhiEGstFb8zeQzzzQMpYbOf5fC1UbizBewil8Qjayf7AbP
	 CnvT1lTy099fa9nSmpFRJqWa6QAktoUuERkc6BvYda2w2ARC0wecpbmT0dFhw7BHok
	 zdQ8TCUMEtQVeuEoqzXhZS9z/2zHwESlF/G9UB+8SIiGNJFIGFNX2D4QqrsFxf3zIc
	 G6Y6hGh5774+Q==
Sender: owner-linux-mm@kvack.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org, ltp-list <ltp-list@lists.sourceforge.net>, vasily Isaenko <vasily.isaenko@oracle.com>, Frederic Weisbecker <fweisbec@gmail.com>, linux-mm@kvack.org

On Tue, 8 Apr 2014, Stanislav Kholmanskikh wrote:

> On a two-node system it prints:
> 1: 294
..

> 20: 294
>
> i.e. everything is ok.
>
> But on an eight-node system:
> 1: 173
> 2: 0
> 3: 0
> 4: 173
> 5: 173


> So in general we can't rely on stat_interval value. Correct?

Owww... This could have something to do with the tick being disabled on
idle without regard for pending vmstat updates. The processor goes to
sleep and never updates the global counters. Once in awhile the processor
wakes up to deal with the statistics.

The idle logic needs to check that all differentials are folded before
going to slee. Frederic: Can we add such a check?

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
