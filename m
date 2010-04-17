From: Andi Kleen <andi@firstfloor.org>
Subject: Re: Memory policy question for NUMA arch....
Date: Sat, 17 Apr 2010 08:35:23 +0200
Message-ID: <20100417063523.GC18855@one.firstfloor.org>
References: <243351.5510.qm@web111910.mail.gq1.yahoo.com> <368225.78206.qm@web111904.mail.gq1.yahoo.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <368225.78206.qm@web111904.mail.gq1.yahoo.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Chetan Loke <generationgnu@yahoo.com>
Cc: rick.sherm@yahoo.com, andi@firstfloor.org, linux-numa@vger.kernel.org, linux-kernel@vger.kernel.org

> I may be wrong but I think there's a difference. system-wide run-time default policy is M_PREFERRED | M_LOCAL and not Interleaving.

The policy at early kernel boot time (before mounting root) is interleaving.

-Andi
