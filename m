From: Chris Worley <worleys@gmail.com>
Subject: Re: Memory latency tests on NUMA
Date: Sun, 14 Dec 2014 06:10:09 -1000
Message-ID: <CANWz5fjCirpRHduYzHZExhYA+aKKaWzzn1fKq+y3Bsn4-NHDeg@mail.gmail.com>
References: <CAFpQJXV5C_bQ9MHCtZKN9452zBkSgdq8DqgF_pQ+cekNDvGUKQ@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type;
        bh=+Vscz9UYzoZT6nMUmXtiJf+Hak1lb9LOnSelP+oxii8=;
        b=GU923fT4Hd1ELcR1GF0IeFDWr71VeUIfSD9ucM9R/1u3GrC/Ej5XxuK6auJClbLibC
         2AWegXBjipOEVksTeNL7Uzbf6FKXpft13EjCJSPqkPRcv2oZ6eDaxLWbABwf2aN3vSM7
         5RUe38/x5/T+ZO3IJGTUNrONx03CK4p20Z3H8rRdZsCYzjw2ome0ImGxlt5rR1RRm9Vi
         +ybNNakGmu3TQ69SgbGBJMwhhCVKgGYCZoBe+P7jvSw3oSKbZJepO5MhYRjdShKfx1V/
         8BVjZCj2hmHr1dTco4F23k6cKAPS79Jxkbk91KuilLzw7U1Hll8xm1NuEfNi/I5cfhLP
         g4Gw==
In-Reply-To: <CAFpQJXV5C_bQ9MHCtZKN9452zBkSgdq8DqgF_pQ+cekNDvGUKQ@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Ganapatrao Kulkarni <gpkulkarni@gmail.com>
Cc: linux-numa@vger.kernel.org

I've always used "stream" (http://www.cs.virginia.edu/stream/) to
measure NUMA memory throughput, but it doesn't measure latency.  You'd
be surprised how many systems and memory configurations don't get peak
performance.

On Sat, Dec 13, 2014 at 3:30 PM, Ganapatrao Kulkarni
<gpkulkarni@gmail.com> wrote:
> Hi,
>
> are there any tests which we can run to get the inter node memory
> read/write latency on numa system.
>
> is lmbench works well with NUMA kernel, if i a use with numactl command?
> any one tried?
>
> thanks
> ganapat
> --
> To unsubscribe from this list: send the line "unsubscribe linux-numa" in
> the body of a message to majordomo@vger.kernel.org
> More majordomo info at  http://vger.kernel.org/majordomo-info.html
