From: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Subject: Re: NUMA page allocation from next Node
Date: Mon, 1 Nov 2010 19:25:01 +0530
Message-ID: <AANLkTingS2GWgfpQotJhQqCzf47qrByoiqNgO5j3Jfd_@mail.gmail.com>
References: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com>
 <20101027213652.GA12345@sgi.com> <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
 <20101029195235.GA3769@tpepper-t61p.dolavim.us> <1288384217.82570.210.camel@useless.localdomain>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:received:mime-version:received:in-reply-to
         :references:from:date:message-id:subject:to:cc:content-type
         :content-transfer-encoding;
        bh=we2ru8gNfRRanWgjrUnUfH2kn2iD1MksH57umA8w/8k=;
        b=RKRSzZX2VeLj4cGDZDMS8ri2A3IryrKSrNf/CcqaBJ8PlsZXeEqpbiTVfxx+nkTZAG
         CTrluH7NWrRVb05TJQ0HHKyv+Vnzkn99b0YHzDE+O7ysHqLgqiu2JkcBgK9S8YX+IKab
         A0jyqqyvCTzCnurDPly0WEilSVKd9p7XKJcSQ=
In-Reply-To: <1288384217.82570.210.camel@useless.localdomain>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
To: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Cc: Tim Pepper <lnxninja@linux.vnet.ibm.com>, linux-numa@vger.kernel.org

Dear All,

On Sat, Oct 30, 2010 at 2:00 AM, Lee Schermerhorn
<Lee.Schermerhorn@hp.com> wrote:
>
> Also, if you could add "mminit_loglevel=3D2" to the boot command line=
, and
> grep for 'zonelist general'. =C2=A0The general zonelists for the Norm=
al zones
> will show the order of allocation for the two nodes. =C2=A0On a 2 nod=
e [AMD]
> platform, I see:
>

Output of "mminit_loglevel=3D2" ...

mminit::zonelist general 0:DMA =3D 0:DMA
mminit::zonelist general 0:DMA32 =3D 0:DMA32 0:DMA
mminit::zonelist general 0:Normal =3D 0:Normal 1:Normal 0:DMA32 0:DMA
mminit::zonelist general 1:Normal =3D 1:Normal 0:Normal 0:DMA32 0:DMA

>
> And, just to be sure, you could suspend your dd job [^Z] and take a l=
ook
> at it's mempolicy and such via /proc/<pid>/status [Mems_allowed*] and
> it's /proc/<pid>/numa_maps. =C2=A0 If you haven't changed anything yo=
u should
> see =C2=A0both nodes in Mems_allowed[_list] and all of the policies i=
n the
> numa_maps should show 'default'.
>

/proc/<PID>/numa_maps shows "default".

Both nodes are shown in "Mems_allowed*".

Mems_allowed:	00000000,00000000,00000000,00000000,00000000,00000000,000=
00000,00000000,00000000,00000000,00000000,00000000,00000000,00000000,00=
000000,00000003
Mems_allowed_list:	0-1


> Andi already mentioned zone_reclaim_mode. =C2=A0You'll want that set =
to '0'
> if you want allocations to overflow/fallback to off-node without
> attempting direct reclaim first. =C2=A0E.g., set vm.zone_reclaim_mode=
 =3D 0 in
> your /etc/sysctl.conf and reload via 'sysctl -p' if you want it to
> stick.
>

I set zone_reclaim_mode to zero.

It is working fine. :-)
DD can allocate remaining memory from other node.



BTW, I have tried several vanilla kernels and Issue is not visible
after 2.6.31.
Is there anyway to identify the patch which should have fix this in
2.6.31* trees?




Thankx a lot for your support.
Tharindu.
