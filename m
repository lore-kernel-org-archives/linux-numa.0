From: Christoph Lameter <cl@linux.com>
Subject: Re: numastats updates
Date: Tue, 8 Apr 2014 13:03:36 -0500 (CDT)
Message-ID: <alpine.DEB.2.10.1404081302570.13065@nuc>
References: <533D3BC7.8010309@oracle.com> <20140407013932.GU22728@two.firstfloor.org> <alpine.DEB.2.10.1404071044310.9896@nuc> <5344288E.3090306@oracle.com> <53442A99.6030208@oracle.com>
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <53442A99.6030208@oracle.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20140121; t=1396980219;
	bh=qCCkzf5II7Fjttuy+Xwguvdk2XYtEkzqWp1AV5RAkbM=;
	h=Received:Received:Received:Received:Date:From:To:Subject:
	 Message-ID:Content-Type;
	b=Xr9mUbN4u1iHgAr1ozmEUnB/zrWRL2QLungaGRdKU/9ZynQNEkijr2aIJSPGHihP1
	 3Hjs1JuCd3l2oaQtzXKW4OjvvaCOj7mgGMT8keED0VjWrvCNFwANn9risUkfj0aPRo
	 vlqbAHkD/+dWazJsJ0FJXPm8h6yullxIHK781ZRRrebeQchNAZCwiqJ6G9+JKAwh7s
	 EoG7slFBa9EtqyBEEgNWpCQoElN7LSg+fRG0K4rjQbB3jviGgymHpV4tYuf+qYr0tE
	 aWsBORbP13/ImbWFs/8IAlqUABb3y+J6xg9EvhsIRAK1uRBAsk4SfhNTbGXU+Fquwz
	 a5g2sq7TmBGZw==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org, ltp-list <ltp-list@lists.sourceforge.net>, vasily Isaenko <vasily.isaenko@oracle.com>

On Tue, 8 Apr 2014, Stanislav Kholmanskikh wrote:

> Forgot to mention. This eight-node system has 8k pages, two-node - 4k pages.

So they are not x86? There are some counter races on !x86.
