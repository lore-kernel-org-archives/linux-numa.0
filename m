From: David Rientjes <rientjes@google.com>
Subject: Re: 3.1-rc2: CONFIG_NUMA Question
Date: Fri, 19 Aug 2011 12:25:03 -0700 (PDT)
Message-ID: <alpine.DEB.2.00.1108191223230.20477@chino.kir.corp.google.com>
References: <alpine.DEB.2.02.1108180649040.10458@p34.internal.lan> <CAM_iQpWPaavsa7gSURP5CL8+Es2P5rEdtLRmrOx+wQkThX7v9w@mail.gmail.com> <alpine.DEB.2.02.1108180758290.7903@p34.internal.lan>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1313781907; bh=SvFUEWMX0208AojatL8HFhN+I90=;
	h=Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type;
	b=lNZ5PzrQBUCwEWPhDCqRnFGWEOQi+qVSlYYs80Z3U4+Cwc7/VdryvzkTdVufWjU8r
	 UOPToJqu6hjoV/uFS4Jpg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=beta;
        h=date:from:x-x-sender:to:cc:subject:in-reply-to:message-id
         :references:user-agent:mime-version:content-type;
        bh=bIMehG9TCRne6LOfypxcx6mDaPzTAnbuTIP6jPnS9Pk=;
        b=c2PQuuA2saWdZL1i/GoKmWY4Ocsis3jImnDDD/iu4ovj10arvJS1j3Ml4hGWoLyip8
         7Kvh37jfGfq/KSR+WbMQ==
In-Reply-To: <alpine.DEB.2.02.1108180758290.7903@p34.internal.lan>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Justin Piszcz <jpiszcz@lucidpixels.com>
Cc: =?UTF-8?Q?Am=C3=A9rico_Wang?= <xiyou.wangcong@gmail.com>, linux-kernel@vger.kernel.org, linux-numa@vger.kernel.org, Alan Piszcz <ap@solarrain.com>

On Thu, 18 Aug 2011, Justin Piszcz wrote:

> > The max of NUMA nodes is specified by CONFIG_NODES_SHIFT,
> > in your case, it is 6, which means it supports up to 2^6 nodes.
> Ok, is there any overhead having more than is needed?
> 

Yeah, try to avoid going above 8 because that causes nodemasks that are 
typically allocated on the stack of kernel text to be dynamically 
allocated through the slab allocator to avoid the possibility of overflow.  
I doubt you have the need for more than 64 nodes, so I'd highly recommend 
leaving it at the default unless you want to debug or test some large 
numa=fake settings.
