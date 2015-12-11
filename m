From: Filipe Brandenburger <filbranden@google.com>
Subject: Re: [PATCH] libnuma: supress warnings for non-existing node
Date: Fri, 11 Dec 2015 07:48:14 -0800
Message-ID: <CADU+-uBCyf92ugPZ14nE3RMcN8ZsY7=L=wgKiqkGx96U4iCnVA@mail.gmail.com>
References: <1449498749-22377-1-git-send-email-pholasek@redhat.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type;
        bh=g8wpzSNidOuKLiZcmB0KCM+JzqTqj/Tk/KdoL9QAiTc=;
        b=nMgMJ4DBewA711UygBoMGzpySFc9IuSL9BcayIs/waZk2/q2ySiITdVkXJ+HQEW4B/
         HLjSCjzUqi2zgTd5mi8SbevNLruKjPGZojo44Os/9B+By4Ae4FzwKqoKWvo9C76RLevX
         qQEQTqcU9CtaEpdKgS9gMui9jNLTtkFhfZxmjacZWodbGuljPjRDxaarm2CeL1R9VWle
         OZd61INs/sZX0/RRU+UWnjy8Bt2RjCOU153zWG5OmfXwQBZPfEgPncZ+Ss4urVvYbmt/
         sDL//ZNUOoyEVJ4Y+MJf7z4Gpjgm9LZkMzlu/2EvX+FdH21hlSUAouIeva6+0gInGyCi
         9i7A==
In-Reply-To: <1449498749-22377-1-git-send-email-pholasek@redhat.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Petr Holasek <pholasek@redhat.com>
Cc: linux-numa@vger.kernel.org, Cliff Wickman <cpw@sgi.com>

On Mon, Dec 7, 2015 at 6:32 AM, Petr Holasek <pholasek@redhat.com> wrote:
> When calling numa_node_to_cpus on non-existing node number (e.g. for
> non-contiguous node numbers), a bit confusing warning is supressed. Since
> warnings are implemented as weak functions they cannot be overriden when
> using dlsym interface.
>
> Signed-off-by: Petr Holasek <pholasek@redhat.com>

Applied in 2.0.11
