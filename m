From: Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH] Do not use cpu_to_node() to find an offlined cpu's node.
Date: Wed, 10 Oct 2012 12:07:00 +0200
Message-ID: <1349863620.7880.119.camel@twins>
References: <1349665183-11718-1-git-send-email-tangchen@cn.fujitsu.com>
			 <1349780256.7880.12.camel@twins>
			 <alpine.DEB.2.00.1210091328030.32588@chino.kir.corp.google.com>
			 <1349815676.7880.85.camel@twins>
			 <alpine.DEB.2.00.1210091617260.10143@chino.kir.corp.google.com>
		 <1349860216.7880.105.camel@twins> <507540F5.7040501@cn.fujitsu.com>
	 <1349862694.7880.114.camel@twins> <50754981.80900@cn.fujitsu.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 7BIT
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <50754981.80900@cn.fujitsu.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Wen Congyang <wency@cn.fujitsu.com>
Cc: David Rientjes <rientjes@google.com>, Tang Chen <tangchen@cn.fujitsu.com>, mingo@redhat.com, miaox@cn.fujitsu.com, linux-kernel@vger.kernel.org, linux-numa@vger.kernel.org

On Wed, 2012-10-10 at 18:10 +0800, Wen Congyang wrote:
> I use ./scripts/get_maintainer.pl, and it doesn't tell me that I should cc
> you when I post that patch. 

That script doesn't look at all usage sites of the code you modify does
it?

You need to audit the entire tree for usage of the interfaces you change
and email all relevant people for whoem you're planning to break stuff
-- preferably with a proposed fix.

That's manual work, no script will ever do this for you.
