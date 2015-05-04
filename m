From: Filipe Brandenburger <filbranden@google.com>
Subject: Re: [PATCH] fix numactl test
Date: Mon, 4 May 2015 13:29:38 -0700
Message-ID: <CADU+-uB91L3UY_E4v1+zmJwK76mp0EEAuWbPdkFAvo8VGeYkCQ@mail.gmail.com>
References: <5546DAF5.1010805@gentoo.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type;
        bh=mXyrcjCoiM9Qtg+xFapkOSAOWBTCEVpHeh3Hx9sy/0Y=;
        b=FGDh41lPyv7FQUIIF18zu5Alj5ALgARYFvzUNrdzQAkmfnxZ2qVVPWmdFAZWD812xD
         lKYJklwVlPoKp23grQHASU2qI61fgd9kAFNLXOK6o8KSOVgS0j5YShZ1uxQ4ysMxpQSK
         Cbd1FDjH4ftojxKDT+Q2wGfN66OItfCdwxFhiN8Yu1KuK0YM6mcmeigdmWgdD2omlw57
         EYcVcyUBqtXeJta9DhzuajM6HpQg/qXtKvyhaCJUvSFoRyRUk5nkcqgWiuDhyeQizE+u
         bD9jczVNj1G+bVw85Od7hb7cDsiMnOCfKAcBzGrazs16tsfCExwGYFDiH66+k1syFQ5p
         TkVw==
In-Reply-To: <5546DAF5.1010805@gentoo.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Rick Zero_Chaos Farina <zerochaos@gentoo.org>
Cc: linux-numa@vger.kernel.org

Hi Rick,

On Sun, May 3, 2015 at 7:35 PM, Rick "Zero_Chaos" Farina
<zerochaos@gentoo.org> wrote:
> I apologize if this is already handled, however, a quick google search
> didn't help me find any version control systems so I'm submitting here.

The numactl sources have been recently uploaded to this git repository:
https://github.com/numactl/numactl

> In Gentoo we got a bug, where numactl fails tests if it isn't already
> installed:
>
> https://bugs.gentoo.org/show_bug.cgi?id=502586
>
> ./bind_range: line 92: numactl: command not found
> ./bind_range: line 93: numactl: command not found
>
> The origin is fairly trivial, it appears that on the noted lines it's
> calling "numactl" instead of "../numactl" like it should.  Which means
> it will try to use an installed numactl (possibly older) and fail if it
> isn't installed at all.

Yes, this was fixed in this commit:
https://github.com/numactl/numactl/commit/25c052affbbcd2df0f67376d18d3ac4028326175

It's more general, as it adds the build directory to $PATH and it also
works when an out-of-tree build is used.

May I suggest that you upgrade to the latest 2.0.10 which does contain this fix?

Cheers,
Filipe
