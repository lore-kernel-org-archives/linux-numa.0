From: Filipe Brandenburger <filbranden@google.com>
Subject: Re: Build failure on armhf
Date: Wed, 30 Dec 2015 09:06:46 -0800
Message-ID: <CADU+-uBzna7Gv=Oo50=zo-Ti2e6rjeJEEQys2fns5FT8eFw1hw@mail.gmail.com>
References: <20151212135721.GA18797@debian>
Mime-Version: 1.0
Return-path: <guix-devel-bounces+gcggd-guix-devel=m.gmane.org@gnu.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=q2usd8n+F+EZwVpsYDzLGB7MMY9y3YVwHaVI+POOUpY=;
	b=Ewk6HKcjj4Yc9anQi4IrqgoPKW/As2L3pECaB4EFe62J9KyHv/sjbd952CfN0pHTmN
	PTMqx8GcRJ5c9DroDq5yyxT7BQD/pZ1WinnG1MRdJuAS3X9SCkZwCjQIAvo4ckimh/0I
	kJsakpYD1ZB0uSHXZQwWb8H7FjpqOV8r7Pv5U7YwDkjEn+pzzrBq4T9Khum5cA7xbXhj
	pFi5gXaC5BjYyA3dt2Q0JHn67YfEFXSJFJQSzRZf6qw/3thn6b2h2gR5bY/QEUC6dkH7
	4z5EEa4czOwZpTJzwInJtzNTmJFmJL9n+lD9HRsJ0suC5eEOIiL1cJRm4U6vOgQm6TLl
	nvtg==
In-Reply-To: <20151212135721.GA18797@debian>
List-Id: <linux-numa.vger.kernel.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/guix-devel>,
	<mailto:guix-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/guix-devel>
List-Post: <mailto:guix-devel@gnu.org>
List-Help: <mailto:guix-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/guix-devel>,
	<mailto:guix-devel-request@gnu.org?subject=subscribe>
Errors-To: guix-devel-bounces+gcggd-guix-devel=m.gmane.org@gnu.org
Sender: guix-devel-bounces+gcggd-guix-devel=m.gmane.org@gnu.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andreas Enge <andreas@enge.fr>
Cc: guix-devel@gnu.org, linux-numa@vger.kernel.org

Hi Andreas,

On Sat, Dec 12, 2015 at 5:57 AM, Andreas Enge <andreas@enge.fr> wrote:
> numactl fails to build on armhf:
>    http://hydra.gnu.org/build/866208/log/raw
> with the following error message:
> syscall.c:113:2: error: #error "Add syscalls for your architecture or update kernel headers"
>  #error "Add syscalls for your architecture or update kernel headers"
>
> Is this a known limitation?

So syscall.c defines the syscall numbers for syscalls such as
set_mempolicy, migrate_pages, etc. The syscalls numbers are different
on different Linux platforms, so it's only currently defined for a
handful of platforms.

As the error message says, if you find that error, maybe you should
consider adding the syscall numbers for your platform there?

> If yes, could it maybe be detected during the
> call to "configure"?

The detection is fairly complex, it mainly depends on compiler macros
being defined for your platform. Furthermore, adding platform
detection code to configure would probably create duplication, in that
both configure.ac and syscalls.c would need to be updated to add
support for a new platform.

What is the problem you are trying to solve?

Cheers,
Filipe

