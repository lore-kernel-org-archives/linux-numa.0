From: Ganapatrao Kulkarni <gpkulkarni@gmail.com>
Subject: Re: tshared fails
Date: Mon, 22 Sep 2014 14:12:16 +0530
Message-ID: <CAFpQJXVV8CD1gZfX1q2ePjG2=Xk9Qi59JAyWa5xtSVSDs9RWzQ@mail.gmail.com>
References: <CAFpQJXXR5quD-1wfagtao8SBDt3+SsEjVmt4t-YTqyBtPCV95w@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :content-type;
        bh=fnjaYAhRk86XWi1jZdkaIi4DmsDJ005oqpIGFflIAos=;
        b=hoTDABNftLIlefG5kNbfEhS0zfVmyoALf6qYkdA+s2bIss/Rqyvqo1CIB7o2vZCUaa
         XOjWp8iZEItz8pqQx7+fx5UnxiDgvVAmzKtM6GjhlVJlKutar/xCtbN6TobwWEH47oYL
         IJntyJ4NrZ5UM3E8lM13aE5Lazc3sLlui+X3MXdMDnJxQqfe9IKMlHIbWc/RKfjeJTid
         cWDaO4QOPK/YjD9fyKlU9Dp/ZrTbkClc86lHXExjdQZ0L/NzjNLTr+i/8V7eMtH3Ui5a
         ZwunZMpdYJwBrIYwAiSr/CQOU44BuRuke9zqeGPlSnMUWcMJqiJC4lR0mkxSiYdcmPzy
         A8Gg==
In-Reply-To: <CAFpQJXXR5quD-1wfagtao8SBDt3+SsEjVmt4t-YTqyBtPCV95w@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

On Mon, Sep 22, 2014 at 9:35 AM, Ganapatrao Kulkarni
<gpkulkarni@gmail.com> wrote:
> Hi,
>
> i am trying to run numactl test tshared on our platform for which i
> have ported numa support.
> i am trying this with kernel version 3.17
>
> the issue is numa_alloc_interleaved() fails. however same test case
> passes, if  i do below changes.
>
> 1 if i just remove fork() in the tshared.c code. then this test passes.
>
> 2. also if i just change the flag of mmap to MAP_SHARED instead  MAP_PRIVATE
> in function numa_alloc_interleaved_subset_v2, then test passes.
>
> i don't see any dependency/relation on the arch specific code that i
> have ported to this to fail.
> any idea what is going wrong? has any one tested this test on x86 with
> 3.17 kernel?
>
> i am using numactl 2.0.9
>
this test case looks to me not correct.
The VM which is set as COW are written in child process gets there own
page from respective nodes,
however Parent VM is not mapped since it is not doing any writing and
expecting the pages to be mapped from respective nodes.

> thanks
> Ganapat
