From: Filipe Brandenburger <filbranden@google.com>
Subject: Re: [PATCH] fix numactl test
Date: Tue, 5 May 2015 08:55:44 -0700
Message-ID: <CADU+-uB0T3L5qMbpBEVNWvL1OSXRCS079Bq19HHSscHeVBvX_g@mail.gmail.com>
References: <5546DAF5.1010805@gentoo.org>
	<CADU+-uB91L3UY_E4v1+zmJwK76mp0EEAuWbPdkFAvo8VGeYkCQ@mail.gmail.com>
	<554847E7.7080300@gentoo.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type;
        bh=/vCYOP1iTsuIIZ15nA49tdZb3x9wGUE756xooO46W6c=;
        b=ia85DwbpgLjswQQf9ALOXlUxhN1eEGDVFMG+n+0SlR4YX5SuEAZeqUjM8U7aULLFbU
         ZS38W0A5J6oP6wSwc8j+rcyI75yyoatWWNwWDlfotHmq81S7vrODOo+It6iCeAZDK7Oo
         6IIF0w76wZUJA415k/ib81G+V2qdxmLI8i629AtLBe53zptR6BUjvvX+kFDBpgea4HBS
         yKMSFIzPLz8BNhpejZ4NGFkXwzizb1Z82ldWBBiYdfiEeLFgw+RN1Qychn38xWKB1db8
         IDDnTWR0o5dROzXqOSZ4YE4Iabc7Nx212ILAmfjq8sDrKwm+JOdAB3/rUljAdTCUBaKE
         zTHQ==
In-Reply-To: <554847E7.7080300@gentoo.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Rick Zero_Chaos Farina <zerochaos@gentoo.org>
Cc: linux-numa@vger.kernel.org

Hi Rick,

On Mon, May 4, 2015 at 9:32 PM, Rick "Zero_Chaos" Farina
<zerochaos@gentoo.org> wrote:
> 2.0.10 has a bug related to gentoo which I haven't figured out yet
> (doesn't appear to be upstream related afaict so far so don't worry
> about it)

Do you have a Gentoo bug tracking the issue?

2.0.10 was the first version that switched the build to use autotools
so the .ebuild probably needs to be updated to include a call to
./configure in the build process...

Cheers,
Filipe
