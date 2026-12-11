Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966726;
	b=eVccynjHrkObVhjsAnc77Ur96/XJRlNktYCmLrf/cdAuvnQPxIZDzbqGO/EaRUuzzTYL
	 zcP59jbsF50nOQUk95Jroa0Pjalo6nyQhKNleg/JgAU7wCnMaddL6SWJ8531avhwht68z
	 U7UScAnUkwoVpahBLU2XQ16ibn0ub2FUd+P9lzNztIDH+RGedfIsyhNgyEFbRtW88g41r
	 WondThOIlOV3bip9QxqQVjnSdrCDP5LFi+Qf544olJ2ahYIwKbbzFbtN4YGivJ5mqgIDR
	 OUBriGNLCHQt9kdtOCPEDib4ogeuoDxduWG47on14ulu38/pm7ViOw3nrdXOSgN1Vbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=On6dzb4fpRwQkT7pGNF4hyohK66ZpzJlJbEsHiUFMPc=;
	b=DDZo6psR76p7Mc4uzjJRlBX+Ai7pClxL7iSD9NB/q1tPTwRGEr+FKzV9SdXG9CjyPlx8
	 67WcKneetB/GaMuzY4IrWArp5xGi5kqyflBop0hOlEJlS6PEkP3DsRNJbsnG8B8Yr5UGw
	 PfOw9JlyIHSTEk4yyg7kt8eSGijlkF3HkmuaSZsolWp/7mryKycZ1mPc4xKghKqdpREAP
	 jxw12jj2zVYgO5+g2y7IHMIkq1vtvVl8g266OChyHCEuoR2sMpp79/KHRH3zEbEfq0+Y0
	 8ryHY4d/JOgOzSSppgIq6881yj9e6vaQScrz1YypSQ5SXH8Oj19ES/+WnDkCWIh5Itg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K38kytdz;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66151606A31A
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 05:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66151606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K38kytdz
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso156205a91.1
        for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 21:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966726; x=1797571526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=On6dzb4fpRwQkT7pGNF4hyohK66ZpzJlJbEsHiUFMPc=;
        b=K38kytdzK/SCl2mlI9AC0N5kzyO7EmCnxm/ySpdP2Hmbu0fNmNIJK+zhHMC5edPfJD
         ExCyYTblI72XgeLu6/hIu3ixm99Lli8uCop7UlVngZN+ywZsKsZdjhdGsYSqgug8/Im4
         /Y+4IQ0/GaD7c7TqiViu/gp4u+8GtRRlF/w+AiZkJQpQz9WbcOFwsgzAblzcJMJszkJ4
         8bfe8L8cQIbCJMkI10PEGu8Bn7UvSlB54h/sQoNvm+Rsw0W+ZoMECDO4stxz6XCIKO/D
         lriKZ2+TB2305S7Q77eO6VQ3D7bd9lTjZ3jhbgN/B+aYJmIRy5ZjDj4qtsHu7b/IY1QW
         mnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966726; x=1797571526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=On6dzb4fpRwQkT7pGNF4hyohK66ZpzJlJbEsHiUFMPc=;
        b=IUyNRr6QKoJJsKbSqjsb0ClKKSlX7WvZL4JIAILTjNcLRzbaCowHcFKAe6t6uZSCuk
         4dDKSLOH/FOQ5wvPJ99qXovW3oVGGSQHmxhExqpNhx3t8SeC5ZppkfsigSascyJLYOEo
         Caue4cBwPcwZIyOOzv9ca5vI/71yVgpZNjegikivQtY5/fOSolcHzkOGEg40kDuk9Saj
         cOdModD71z+umKXMhOULk54WUNwHe77EbIBNGYcURR2GrIZ67CzhQtn8RFxN5hNzwu5u
         LwS4OO33BiGOn5ySmYeTcdN8mdGe/ob1G6KejdSIMf5D422wb1hUUGm1R7+U0/KXjI5K
         ixRQ==
X-Forwarded-Encrypted: i=1; AL+hErEX3CURVIzFz9CzwXnan5encjvxZ6LFc0sd6vqlMnrAeTT569uz1QEV8luEnbhPBtcMlpWe7CQrjKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA3DUbsG4P5w8PE9ow1vDy8kgP5GidBRwsEmN+3l2aNZnxt+cU
	qjp9g24IEFFMLXzKo0Oj++k9GobfnbJJOFgpLupKRFM8xtebfUNy9/Au
X-Gm-Gg: AZFdTZcUoIL66BFv8SO9FGRpXbovt3wrQgNMyMoMRIBWzSxqHzqMN88fk/1QHTQE1WH
	msN6ASrmCULpsgidClN9gtfRxkL7odCK54BW+YFAmxh+h5N0fLf67061aDq0vNaNfRBSbkvbP4j
	tEz+lwlnn34hYz8tHq0yJA3BhgFJTRFmOCsWNYXeSdBWkJscgt3oTTfcNlQNy5DGhe47rAH0Km2
	t2NakVtIfFDavyWVM8TQRDwz0N4F+YYm0OtpqLs/RAgl83FVaC7zsenUOXz4LVrzjWV9neipjRz
	rzed62R6UL6g1Mwn7lqIapGHTXVFJYc0vffEja1k7HzvpWW974RatqU4rIrZ2NktCOvHT+ko76H
	J46zIjXbLLoueeCvmxWMjDDbkn4+mNPN5wV6wMbdJj3lnylmyUjaGwR3m+gJt3EXp3yDWv3hbar
	D/J1GEA4/iPsjBxtfKvUNiezA6f6Qbp2fvZporCa+vynFdyXWwl0SntA4x/hlZ5PMRlm9ChOnkE
	9ohcVvaW3RbfePiOc8o2m+m0K9v9WBxRihd/ZVL7cPck78suGaBgPATVEYspECFfydE4gEgEk0n
	1+1Jk5t6wUZjQEblkPU4gVnKJOpVSpL4BaBPowBb2RToOOEqeAnl3ArLohzgPbNK6sDSU/HDacH
	xtNROjdsiNQ==
X-Received: by 2002:a17:90b:4c0d:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b8c311ca5amr357856a91.40.1796966725688;
        Thu, 10 Dec 2026 21:25:25 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm1453982a91.4.2026.12.10.21.25.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:25:25 -0800 (PST)
Message-ID: <64170943-95eb-465e-ac34-e2bcbaabb568@gmail.com>
Date: Fri, 11 Dec 2026 13:25:21 +0800
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
To: Mark Brown <broonie@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
 <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

>> The driver performs every transfer byte by byte in PIO mode, polling the
>> FIFO status between each byte. Since spi-mem operations can span over an
>> entire block (128 or 256 kiB), the CPU may be kept in this loop for a
>> long time.
>>
>> The spi-mem ->exec_op() path does not go through __spi_pump_messages(),
>> which is where the SPI core adds a cond_resched() after a transfer. On
>> kernels without involuntary preemption (unlikely on embedded systems
>> with this controller, but still), nothing would yield in between. To
>> avoid keeping the CPU for ourselves for too long in these cases, add a
>> cond_resched() point every 4 KiB in the data loop.
>>
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>> ---
>>   drivers/spi/spi-ma35d1-qspi.c | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/drivers/spi/spi-ma35d1-qspi.c b/drivers/spi/spi-ma35d1-qspi.c
>> index 1ec631afa403..65dbad6f63c7 100644
>> --- a/drivers/spi/spi-ma35d1-qspi.c
>> +++ b/drivers/spi/spi-ma35d1-qspi.c
>> @@ -328,6 +328,9 @@ static int nuvoton_qspi_txrx(struct nuvoton_qspi *qspi, const void *txbuf,
>>                val = nuvoton_qspi_read(qspi, NUVOTON_QSPI_RX_OFFSET);
>>                if (rxbuf)
>>                        nuvoton_qspi_rx_byte(rxbuf, i, val);
>> +
>> +             if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
>> +                     cond_resched();
> This won't trigger for NUVOTON_QSPI_MAX_TRANSFER_SIZE or smaller
> transfers but the driver asks the core to split the message into chunks
> of that size so it should never trigger.
>
> --
> Mark Brown <broonie@kernel.org>

Hi Mark,

Thanks for taking a look. I agree that the condition won't be reached on 
the regular
SPI message path, where the core splits transfers into chunks of at most 
4 KiB.

For supported SPI-mem operations with native CS, spi_mem_exec_op() calls the
controller's ->exec_op() directly, bypassing that splitting. With patch 
1/3 applied,
the driver passes the entire data phase to nuvoton_qspi_txrx(), so a 
data phase
larger than 4 KiB can reach i == 4096 and call cond_resched().

Since that's the path this patch is meant to cover, I think the code can 
stay as is.


Best regards,
Jacky Huang

