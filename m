Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966397;
	b=hVwyGkxh5EcYGPRlqIfk+oCw2bleGoBoOzO0w1oSkg8I7RCFgxP6MGl0RCX1LwR77Flv
	 hJTN+iTM6/lxjyx6GJal/vPSXQhIlnoNC6Ur2aMAwpMGLw+onmnzqzktlR9mQp/cnBPmx
	 rIYL4omXEaThWkccgDfqGebAPzJgzEGS888qDasQjT1NBgthyydUd18ipEDnTZVpQSyKP
	 ctUBNdtXzYPoIXU+fchFbVpTPJ4qu34COdwYsyzPCpD8kencvEk6Qg8Q7c1dC/IEwXFsT
	 HRB1VeB5gh7c2cbODG5cxGPymsVUH1sxnES9lO90SuHGg9NR1vq7Ugf4lumUd0M44SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gteVE9pjkCLQolnHhR+f8eMN+kfnleioiWBF0UIgpvE=;
	b=1oMOFmdG1zvnNoWzVDvWuDjoKrHZocbqI21UXmFWW0WwVYqEOvYb2x8lfrKJ/woeD/bO
	 dmpkf1hrcq+A6xJ2KTCQGEedBSj/MDVPTjTiTlNsjg/BVufMJbP2CbokY2JP3aJAvTeI5
	 aWZ96Ry2rbiyCbowjKE4Ec3cNsMIoqgPEZKd2V1XG75lNbC4vG/ta37jUZkfNNZdJehW5
	 GJTgwy6zGL1vptEfV7utCpywwjgvjsX7KdMxdIzN0IIaCv0ZLAAzR6J4NzR28hK8SCKRt
	 rXyrPsgiTcnx+93egK8SMnPdkva/l9x0g6zMz92CQK5q4X9/sLRSD9brquSOmoWo4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nv5Fzedy;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219B8606A325
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 05:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219B8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nv5Fzedy
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so260897a12.2
        for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 21:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966395; x=1797571195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gteVE9pjkCLQolnHhR+f8eMN+kfnleioiWBF0UIgpvE=;
        b=nv5Fzedyo+glVt2OXcnnf2+wtPzQ1b2qddZimR+UIqPIZ3dggDDphom5mJiPXjW3Wj
         S/oGAI44l0LoUXoOwBSMmhmxfst04UZHR83M0aq+sPcZu2fb6zaIO7dUKDbriPp7Cchu
         GqF4ORlKwTD03VPxt0YjFIvvtdylo/M7YRfsJ3mLtyRTV9/051A04bDzzOSYETCyUqj8
         Lg/OH2esRpsdMO1bYQA0dllT42RnMlMQfJzkGXLvZ0MT1N0yolamL2MtLUd5g7+qUuwg
         X0CfOYn3evre2ZJh7ebaVFbAPfv0Sw0iv4OYfAhsXzRHpwpfFWv9RtBS84ADK1xHUNzh
         OB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966395; x=1797571195;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gteVE9pjkCLQolnHhR+f8eMN+kfnleioiWBF0UIgpvE=;
        b=ZEBLV8Uwbk7a1bdaWKwyjTSBSIff4WFHazEK8TUkU6aICWqas26EIyOYeVq4I10oee
         n4JmjwpGVy97zeK5xoj+9yywmOEabR7vdr63jK2YZ+feMviAUlX+74W+F3YvMRnYQQYW
         3SHavx3InczmiA1oCnlUbGAACa+38NhtF+t7bTQBd+FIa6XvhSoSyeiHBV3iQRf3XahC
         0BdPjKl+Jrf/5EEPQhJ98RIOFzXrFRvGy+obj8NSVRD8C5SSmWDP/+yO6x+vrcQTxH7p
         huQEHOgrLMBRxXY/YZUVwhEcsLCqU/FPdWlQ96Lpr+IurbyxvOC7/5OM6nnWAMcnx+5s
         nuiQ==
X-Forwarded-Encrypted: i=1; AL+hErGjQaO2g0MiWA/vBKO1rsGMuTNI3PHo0/lBOkOGQEgBwbtyHoLIMurbNOU75MnQc8UVnDnhnLPfLCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ji1383S/n6I0jmCaKLw1ujO67jgLAmbniXwoIguTr3JAgMh5
	5dTDQ1v+BTGwWB7UfRGpWl2QmKf2RyS3x0QjY9iBYZVe/Hh6IQH07FV8
X-Gm-Gg: AZFdTZf9ST3PBOByyb1VYjAGAxImLoIkPO1iFY93hc+KKN3bUN+ZNjFtYXf74d7Zx6U
	P81ZuOWArReXdwa/cYx0jfDeEbvSLjoehia+kKHZQiNTSLrmxyziKnZXL8r+VY8R8QWZPwBeBem
	qw64CibZuRBhB6MGPcoMk3+FRalw1+Z+ItAN1waJf2ShM0/sFVzUiiz2UsJwfk3ngtz8aFQn9Um
	jxnpjBaqBWba7bqVa+9SyemYQ0yXawhTY1OUbxAQaBydMeQtLDGkhbv3NfQG1SwTJeUTmRc7UFx
	LlvDDBCT7yOg5b9rCPSogwQcWg0Tqi/rEmmWf8DCNQV8oCa9SBuuLl/QeUjb4/wkvxmjuDHv2SO
	mhRGqKzqj6IBmrgeQHXF36I2hvnk2VUgASNDYOm9aI8oAd7YeAkfj+qvmVwsGdNySUW07IFmRyy
	dbB9Db6nfcg+1ytPQ/zHZZl2iLY0KopuDl36sT3F42UyLEgoq4phgN0PiJfOuYhkzqmxbFx6e3T
	Zmd2G4WwEWw36cdmG5Q+x1kgWxhjWzhXPt6u423urUgoKZahk1w3x1HwFFOJj3t6W5eoldU9IiA
	vYveJGDOprFVnsVHsn3lp0VAn8yvUqC76V6BmorYXFPue6OhDTXhy7C9Ows10AVgljXqerMv2H3
	ujtdgdQ==
X-Received: by 2002:a17:90b:5690:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b8ba6d6849mr1339653a91.13.1796966395166;
        Thu, 10 Dec 2026 21:19:55 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a2308sm760520b3a.17.2026.12.10.21.19.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:19:54 -0800 (PST)
From: Jacky Huang <ychuang570808@gmail.com>
X-Google-Original-From: Jacky Huang <ychuang3@nuvoton.com>
Message-ID: <e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
Date: Fri, 11 Dec 2026 13:19:51 +0800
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
Cc: Shan-Chun Hung <schung@nuvoton.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
 <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Language: en-US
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

Thanks for taking a look. I agree that the condition won't be reached on the
regular SPI message path, where the core splits transfers into chunks of
at most 4 KiB.

For supported SPI-mem operations with native CS, spi_mem_exec_op()
calls the controller's ->exec_op() directly, bypassing that splitting.
With patch 1/3 applied, the driver passes the entire data phase to 
nuvoton_qspi_txrx(),
so a data phase larger than 4 KiB can reach i == 4096 and call 
cond_resched().

Since that's the path this patch is meant to cover, I think the code can 
stay as is.


Best regards,
Jacky Huang
