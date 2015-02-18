From: Filipe Brandenburger <filbranden@google.com>
Subject: Re: [PATCH] Fix a SEGV due to uninitialised mask
Date: Wed, 18 Feb 2015 13:39:09 -0800
Message-ID: <CADU+-uAkabE80TjG1T-20G9xCZZyMRqu89gOQtqcyFZ9vpatPg@mail.gmail.com>
References: <1424146011-28317-1-git-send-email-daniel@numascale.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type;
        bh=P/t+JyxZdhG67i/PLd08GvnzEMqIz4QwkZDU6WKYAk4=;
        b=AWhshNf5O1sCJVQcl2QBVT9iYABx+oxosFpZcqP3QrT/lT57u0gxZ8A+jExpon8pRr
         5d3YgDuspwk+yLER17APkbktjm7a0QpNJDbbw7/cRWkhQp62JNWisAiTwjtNnmduocpg
         q/iJ3HW2jw7i0L3G725w83IrgylfDUAn9Twh1vOzGJurudT0ZA+p8zK6DzPOO9PM+NRp
         qlzAxLuSIHP5kn46C6lSUIDWiqmHA98cFmdokjiVDC1FZkWo0zq8I0au50wCmhA8fZp7
         B9TGlLW55BWZAypRFnqThV7bWZH41VNuhcyfgseaPUe0k0qUmskoe6awSyrSmnhMuum2
         wgXQ==
In-Reply-To: <1424146011-28317-1-git-send-email-daniel@numascale.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Daniel J Blueman <daniel@numascale.com>
Cc: linux-numa@vger.kernel.org, Steffen Persvold <sp@numascale.com>, Cliff Wickman <cpw@sgi.com>

Hi,

On Mon, Feb 16, 2015 at 8:06 PM, Daniel J Blueman <daniel@numascale.com> wrote:
> As node_cpu_mask_v2 is not defined as local to the compilation unit with
> 'static', it is not guaranteed to be initialised to zero (ie in the .bss).
> This was leading to some SEGVs we've seen.
>
> Also mark another internal function local to the compilation unit.
>
> Signed-off-by: Daniel J Blueman <daniel@numascale.com>

Pushed. Thanks for the contribution!

Cheers,
Filipe
