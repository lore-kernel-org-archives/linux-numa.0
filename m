From: Alfredo Buttari <alfredo.buttari@enseeiht.fr>
Subject: Re: about the meaning of numactl -i
Date: Fri, 15 Apr 2011 08:39:30 +0200
Message-ID: <BANLkTim=yPnXZTckjf61wpGQw-nf1RHTgg@mail.gmail.com>
References: <BANLkTikq-_Hhr+TAVD7Z34nAiXHHY6SSrA@mail.gmail.com>
	<20110414172922.GI16484@one.firstfloor.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:mime-version:sender:in-reply-to:references:date
         :x-google-sender-auth:message-id:subject:from:to:cc:content-type;
        bh=Rc94/QKp3l6IuKQwm3QWQTTmoRjci1RQBAZUDCANrL4=;
        b=LFgfwDbcsQCyaqSbUz5h07QCIrWvRO66mPymdaqOv/36OtS11idaJFP5SLXcoG1Wyo
         9qaaAMGG/eikmXYVYLjXKNuPs15n8MIP4vQUC1ZQmwmiKc4jE9aqQ4y2CR66WJvQQAQk
         TFJINQ4zdQyukWAdWE3L8aVo+Q63Zgm9telqo=
In-Reply-To: <20110414172922.GI16484@one.firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: linux-numa@vger.kernel.org

Andi,

On Thu, Apr 14, 2011 at 7:29 PM, Andi Kleen <andi@firstfloor.org> wrote:
> Also for a process this happens in first touch fault-order.


does this mean that memory is allocated in rr fashion but the actual
node is only chosen at the moment where the memory is touched for the
first time?

best regards


-- 
-----------------------------------------
Alfredo Buttari, PhD
CNRS-IRIT
2 rue Camichel, 31071 Toulouse, France
http://buttari.perso.enseeiht.fr
