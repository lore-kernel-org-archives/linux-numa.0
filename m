From: Christoph Lameter <cl@linux.com>
Subject: Re: numastats updates
Date: Thu, 10 Apr 2014 21:12:23 -0500 (CDT)
Message-ID: <alpine.DEB.2.10.1404102110590.9150@nuc>
References: <533D3BC7.8010309@oracle.com> <20140407013932.GU22728@two.firstfloor.org> <alpine.DEB.2.10.1404071044310.9896@nuc> <5344288E.3090306@oracle.com> <53442A99.6030208@oracle.com> <alpine.DEB.2.10.1404081302570.13065@nuc> <53462FC7.1020701@oracle.com>
 <alpine.DEB.2.10.1404102046170.4702@nuc>
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <alpine.DEB.2.10.1404102046170.4702@nuc>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20140121; t=1397182345;
	bh=+LnXqKJoKwxnZE0MmGGUAPcMK1o7lFpVhOfYrvpck7M=;
	h=Received:Received:Received:Received:Date:From:To:Subject:
	 Message-ID:Content-Type;
	b=Y3cIFd3Pxfd8F4BO2eca3AA+y7dHiC+Wkh50m1OjKDNJ/TwPXarTszBXCDBNDZdLx
	 n/Fl+mJWcRqkyfOZbORtgVNx/5weV30DlwuFP8/H3tuoWtZTgVGF0D0nys8USkzl9p
	 TE+JkGe9+5lbliTqbYntN3iZh56lStCr6loim9s7chHtxaEAf0wjMAyuaQarz4jsjY
	 aNOyNKg17XERPbggZrCo03uwCkroZ3RVLPMPWolFPRFb20UAgzRv+Dbrcv6YNyKKl5
	 93xnAlNa81/kzI7ZBbtapYpn2XntNrED+JwptPpVw8GZ43TRe8yQO+dh5VP9PgNBVl
	 3YRB39wkFss7w==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org, ltp-list <ltp-list@lists.sourceforge.net>, vasily Isaenko <vasily.isaenko@oracle.com>

Interrupts are disabled when the hit and miss statistics are
incremented. SO no problem there. Weird situation.
