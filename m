From: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Subject: Re: NUMA page allocation from next Node
Date: Mon, 1 Nov 2010 19:48:08 +0530
Message-ID: <AANLkTi=s47jwWEDkUpUQGxZjf=oojyDUj74HKBhi-Tnv@mail.gmail.com>
References: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com>
 <20101027213652.GA12345@sgi.com> <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
 <20101029195235.GA3769@tpepper-t61p.dolavim.us>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:received:mime-version:received:in-reply-to
         :references:from:date:message-id:subject:to:cc:content-type
         :content-transfer-encoding;
        bh=EbGXJuVnuv6D1WfToZOd3vxuOOk/Cdk70Y4WtrVZB3c=;
        b=SDsP/cfJEMR0NstvIy9646es3CaZCC+cCiW9pFkHi8sULFVLuKOjyQlc8lJLG+yYpM
         MqWbNdHdEc+sg04r/jzJjdZVx/SdMZIFy5ODNr3Ey+PgntpMOqlr50ti3oKry51b+V1j
         RQUMyw/BT4E0NLpm5jd5VvL1/KfRNL1Ni6Bsg=
In-Reply-To: <20101029195235.GA3769@tpepper-t61p.dolavim.us>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="iso-8859-1"
To: Tim Pepper <lnxninja@linux.vnet.ibm.com>
Cc: linux-numa@vger.kernel.org

Tim,

I found that default value for "zone_reclaim_mode" is zero in HP
machine. But It is one in IBM.
Why does it set 1 or 0 in different hardware ?

On Sat, Oct 30, 2010 at 1:22 AM, Tim Pepper <lnxninja@linux.vnet.ibm.co=
m> wrote:
>
> It would be interesting to see the output of "numactl --hardware" for=
 each
> of these scenarios.
>

1. SLES11 + IBM HW
After consuming all memory in node1, it shows following ...

available: 2 nodes (0-1)
node 0 cpus: 0 1 2 3 4 5
node 0 size: 24564 MB
node 0 free: 23025 MB
node 1 cpus: 6 7 8 9 10 11
node 1 size: 24576 MB
node 1 free: 16 MB
node distances:
node   0   1
  0:  10  21
  1:  21  10


2. SLES 11 + HP

available: 2 nodes (0-1)
node 0 cpus: 0 2 4 6
node 0 size: 24565 MB
node 0 free: 19929 MB
node 1 cpus: 1 3 5 7
node 1 size: 24575 MB
node 1 free: 3043 MB
node distances:
node   0   1
  0:  10  20
  1:  20  10

available: 2 nodes (0-1)
node 0 cpus: 0 2 4 6
node 0 size: 24565 MB
node 0 free: 19912 MB
node 1 cpus: 1 3 5 7
node 1 size: 24575 MB
node 1 free: 335 MB
node distances:
node   0   1
  0:  10  20
  1:  20  10

available: 2 nodes (0-1)
node 0 cpus: 0 2 4 6
node 0 size: 24565 MB
node 0 free: 17066 MB
node 1 cpus: 1 3 5 7
node 1 size: 24575 MB
node 1 free: 16 MB
node distances:
node   0   1
  0:  10  20
  1:  20  10

available: 2 nodes (0-1)
node 0 cpus: 0 2 4 6
node 0 size: 24565 MB
node 0 free: 10468 MB
node 1 cpus: 1 3 5 7
node 1 size: 24575 MB
node 1 free: 16 MB
node distances:
node   0   1
  0:  10  20
  1:  20  10



> --
> Tim Pepper =C2=A0<lnxninja@linux.vnet.ibm.com>
> IBM Linux Technology Center
>
