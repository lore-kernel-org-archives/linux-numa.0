From: Christoph Lameter <cl@linux.com>
Subject: Re: numastats updates
Date: Thu, 10 Apr 2014 20:48:04 -0500 (CDT)
Message-ID: <alpine.DEB.2.10.1404102046170.4702@nuc>
References: <533D3BC7.8010309@oracle.com> <20140407013932.GU22728@two.firstfloor.org> <alpine.DEB.2.10.1404071044310.9896@nuc> <5344288E.3090306@oracle.com> <53442A99.6030208@oracle.com> <alpine.DEB.2.10.1404081302570.13065@nuc>
 <53462FC7.1020701@oracle.com>
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <53462FC7.1020701@oracle.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20140121; t=1397180886;
	bh=eEG5ucQLBhU/aAIZtwl1X9A8Tb2Lp2aZoYgV8CGvKqI=;
	h=Received:Received:Received:Received:Date:From:To:Subject:
	 Message-ID:Content-Type;
	b=vtcX+mrRZjn4XStKIUZv25lCKSMJvzNSlEZBI4eMFFO880qBVZhnNKP4DjG1jvP+0
	 azlqTsBnpHHR8Iiyka34AwtBzT/pcqFksPuQvYtYYX/2qSgtBGlhfMW/ckJfBc4StG
	 mTY+E7OosGHn3K05F/HRH/kjMWP+OTTdr/jnX34Lzi2vMUisdLBDudq22EVquk3HHd
	 RNgCjsLfFeo24cePALgx9rD1cheMWcOeDZ+mjcB4xIlO/eL5sY6nSDbaGfNQBH5rYF
	 XQtD3JagfnD/rphQenTQZvv9y+surEiZaWn5sBwUAumbmQkog+FRTjDJDfcuzOFHju
	 2Y5Vf7ChspawQ==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org, ltp-list <ltp-list@lists.sourceforge.net>, vasily Isaenko <vasily.isaenko@oracle.com>

On Thu, 10 Apr 2014, Stanislav Kholmanskikh wrote:

> On 04/08/2014 10:03 PM, Christoph Lameter wrote:
> > On Tue, 8 Apr 2014, Stanislav Kholmanskikh wrote:
> >
> > > Forgot to mention. This eight-node system has 8k pages, two-node - 4k
> > > pages.
> >
> > So they are not x86? There are some counter races on !x86.
>
> Yes. This is Linux on SPARC.

Hmmm... I just got the infrastructure merged to define fast counter
updates. If we would define raw_cpu_ops for sparc then we could fix
the issue. Sparc has atomics that can increment a register relative to a
percpu base register right?
