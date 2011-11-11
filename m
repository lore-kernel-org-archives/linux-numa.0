From: Almaz Mirgasimov <mirgasimov.almaz@gmail.com>
Subject: libnuma: Problem with static library
Date: Fri, 11 Nov 2011 13:35:42 +0300
Message-ID: <CAL-T5KnJkA1uCowPEaR+TMAVfiYJW1GH5BxXyu1LuV5PdAoe8A@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=mime-version:date:message-id:subject:from:to:content-type;
        bh=/mYIJFT3dYES03SqVsxe/tgVrMN032zvFgReSiaJPfw=;
        b=P1Dya/j2+0+8oLmr16wJfQ0fMjHjDBCiE72aIDmt7BxyyjftrBeRlX1VKD53a+gP8Y
         sB4TVi1g+z8yTyJdXlsd6vgZQnWRTn/hddXs3JRVfPmOjCLPkyWIfQT+NH9nOyqSua0T
         ic9orD0yGkVGu/HUqX4hRW0kiRiyE8yOMMIW4=
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hi all,

I have some problem when running my program statically linked with libnuma.
When I try to run it I get following error message

 request to allocate mask for invalid number; abort

I think the reason for such behavior is not initialized 'cpumask_sz',
because 'numa_init' was not called automatically.

To solve this problem I slightly patched numactl sources and called
'numa_init' in my program manually.
But is there any better way?

To link statically I passed '-Wl,-Bstatic -lnuma' to 'ld' linker.
My numactl version is 2.0.7

Best regards

Almaz Mirgasimov
