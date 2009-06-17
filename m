From: KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>
Subject: Re: [RFC PATCH 0/4]: affinity-on-next-touch
Date: Wed, 17 Jun 2009 10:22:45 +0900
Message-ID: <20090617102245.2aec2e6e.kamezawa.hiroyu@jp.fujitsu.com>
References: <000c01c9d212$4c244720$e46cd560$@rwth-aachen.de>
	<87zldjn597.fsf@basil.nowhere.org>
	<000001c9eac4$cb8b6690$62a233b0$@rwth-aachen.de>
	<20090612103251.GJ25568@one.firstfloor.org>
	<004001c9eb53$71991300$54cb3900$@rwth-aachen.de>
	<1245119977.6724.40.camel@lts-notebook>
	<003001c9ee8a$97e5b100$c7b11300$@rwth-aachen.de>
	<1245164395.15138.40.camel@lts-notebook>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <1245164395.15138.40.camel@lts-notebook>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Cc: Stefan Lankes <lankes@lfbs.rwth-aachen.de>, 'Andi Kleen' <andi@firstfloor.org>, linux-kernel@vger.kernel.org, linux-numa@vger.kernel.org, Boris Bierbaum <boris@lfbs.rwth-aachen.de>, 'Brice Goglin' <Brice.Goglin@inria.fr>

On Tue, 16 Jun 2009 10:59:55 -0400
Lee Schermerhorn <Lee.Schermerhorn@hp.com> wrote:

> On Tue, 2009-06-16 at 15:58 +0200, Stefan Lankes wrote:
> > > 
> > > I would like to get these patches working with latest mmotm to test on
> > > some newer hardware where I think they will help more.  And I would
> > > welcome your support.  However, I think we'll need to get Balbir and
> > > Kamezawa-san involved to sort out the interaction with memory control
> > > group.
> > > 
> > > I can send you the more recent rebase that I've done.  This is getting
> > > pretty old now:  2.6.28-rc4-mmotm-081110-081117.  I'll try to rebase to
> > > the most recent mmotm [that boots on my platforms], at least so that we
> > > can build and boot with migrate-on-fault disabled, within the next
> > > couple of weeks.
> > > 
> > 
> > Sounds good! Send me your last version and I will try to reconstruct your
> > problems. Afterwards, we could try to solve these problems.
> > 
> 
> Stefan:
> 
> I've placed the last rebased version in :
> 
> http://free.linux.hp.com/~lts/Patches/PageMigration/2.6.28-rc4-mmotm-081110/
> 
> As I recall, this version DOES bug out because of reference count
> problems due to interaction with the memory controller.
> 
please report in precise if memcg has bug.
An example of test is welcome.

Thanks,
-Kmae

