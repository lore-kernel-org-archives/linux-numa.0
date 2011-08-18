From: =?UTF-8?Q?Am=C3=A9rico_Wang?= <xiyou.wangcong@gmail.com>
Subject: Re: 3.1-rc2: CONFIG_NUMA Question
Date: Thu, 18 Aug 2011 19:51:10 +0800
Message-ID: <CAM_iQpWPaavsa7gSURP5CL8+Es2P5rEdtLRmrOx+wQkThX7v9w@mail.gmail.com>
References: <alpine.DEB.2.02.1108180649040.10458@p34.internal.lan>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type:content-transfer-encoding;
        bh=WPQX9UI0A0Pvl4795DeV6w3w9nlMll2Sa15lVCWzvrk=;
        b=YfRLyeItg3evm1Z/Cg3yJvmuRrLvJELED6rHukh8ctwMkAeIwS0jzWV5oFytmgHsh3
         4vWjisWSMCOwI96sS1dNtLadvORe85L++vSjsKSXNe9bA3I9+Fus9XbL6HbecUM+md/o
         /J4SeBCzJZxrCJ6Y+lSoQa9LJvq0xbU97juu4=
In-Reply-To: <alpine.DEB.2.02.1108180649040.10458@p34.internal.lan>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
To: Justin Piszcz <jpiszcz@lucidpixels.com>
Cc: linux-kernel@vger.kernel.org, linux-numa@vger.kernel.org, Alan Piszcz <ap@solarrain.com>

On Thu, Aug 18, 2011 at 6:51 PM, Justin Piszcz <jpiszcz@lucidpixels.com=
> wrote:
> Hi,
>
> I have a SuperMicro X8DTH-6F motherboard with 2 cpus it has NUMA opti=
ons in
> the BIOS; what parameters/should I be using for the NUMA options in t=
he
> kernel?
>
> =C2=A0| | =C2=A0 =C2=A0[*] Numa Memory Allocation and Scheduler Suppo=
rt =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | |
> =C2=A0| | =C2=A0 =C2=A0[ ] Old style AMD Opteron NUMA detection =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | |
> =C2=A0| | =C2=A0 =C2=A0[*] ACPI NUMA detection =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| |
> =C2=A0| | =C2=A0 =C2=A0[ ] NUMA emulation =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | |
> =C2=A0| | =C2=A0 =C2=A0(6) Maximum NUMA Nodes (as a power of 2) =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 | |
>

That is Intel processor, right? If so, the things you selected here are=
 enough,
the rest two is not what you need.

> Specifically, the maximum number of NUMA nodes? =C2=A0Will this help =
to increase
> performance of large memory allocations/is there any downside
> to enabling this feature?

The max of NUMA nodes is specified by CONFIG_NODES_SHIFT,
in your case, it is 6, which means it supports up to 2^6 nodes.

If your hardware supports NUMA, yes, that certainly help to increase
the performance.

Thanks.
