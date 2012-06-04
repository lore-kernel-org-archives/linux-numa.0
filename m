From: Wei Chen <acee06.weichen@gmail.com>
Subject: Re: A question about numa_set_membind()
Date: Mon, 4 Jun 2012 10:45:13 +0900
Message-ID: <CADbtAaLFsjk7RUTncdVRqV+aOn_=S3n2gs9FC4gvEdG-JkW3fQ@mail.gmail.com>
References: <CADbtAaKGc_N7xegjDixMiGJK85p0_Hm-O8yYvEA+4QkYQO0uDQ@mail.gmail.com>
	<20120603183146.GE27374@one.firstfloor.org>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type:content-transfer-encoding;
        bh=ulR0v/SushffMMHVimB8iE8DpDqZNwA5+xVrXR2ijW4=;
        b=jW0dgJyyUXvH12IJXiV6crW4pnp4M+ZzNy6jqYvbgQsA/bjjT2p19qetIdc6jbf6VC
         LBqrGmA9LJtw57bLyGDOw6sqXpTNkzy6XFoUgXJgr6V++70J0pHqJFMT4aqAoZlVzBcj
         vpKa+7DGiwDlcISwXJW1sYgIDBiPvZyQQVZEIRY4pc0hsWo/frSJBhZG3vx+bBSj+el8
         VglkTKSPseGNDh7ifI9uMdU9lMBilYVUmMJac9k73SEo9Y9c3Ua672uft21K3+OJQl2+
         qvTqM00joYMQja2QvNyybm7Pc2EkLZPGBkrKkwNqPvl5OgMDSDKQO3D5YVZSpcwNM0O2
         kwfg==
In-Reply-To: <20120603183146.GE27374@one.firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
To: Andi Kleen <andi@firstfloor.org>
Cc: linux-numa@vger.kernel.org

Thank you for your reply, Andi. You mean that the memory for the
global array won't be allocated until the program runs and first
accesses the array, right? So how about ordinary global variable like
"int sum;"? Is it the same with the array, faulted in at first touch?

Thank you.

Best regards,
Chen

On Mon, Jun 4, 2012 at 3:31 AM, Andi Kleen <andi@firstfloor.org> wrote:
> On Sun, Jun 03, 2012 at 12:45:07PM +0900, Wei Chen wrote:
>> Dear all,
>>
>> Recently I am confused about numa_set_membind() for global arrays. I=
f
>> we have a global array and later we call numa_set_membind() in our
>> code, will that global array be set to the node specified by the
>> nodemask_t. As I know, global array is allocated in the global data
>> area by the compiler before program executes. So I wonder whether
>> numa_set_membind() affects global variables and how. Besides, I woul=
d
>> like to know if there is one global data area for each node or all
>> memory only share one global data area. If all memory only share one
>> global data area, how to decide the distance between each node and t=
he
>> global data area?
>
>
> The memory of the global array is only faulted in at first touch.
> That is when the memory policy takes affect.
>
> -Andi
>
> --
> ak@linux.intel.com -- Speaking for myself only.



--=20
Wei Chen

=E5=B9=B3=E6=B2=BB=E9=BD=8A=E4=BF=AE=E6=AD=A3=E8=AA=A0=E8=87=B4=E6=A0=BC
=E5=A4=A9=E5=9C=8B=E5=AE=B6=E8=BA=AB=E5=BF=83=E6=84=8F=E7=9F=A5=E7=89=A9
=E4=B8=8B
