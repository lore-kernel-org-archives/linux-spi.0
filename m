Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132206;
	b=q/h6WkRMZqQ0yRSo4dhlsDXLLcTuFEK6UxdV/tyBiXqhrGMvmeCOQvhUMHfEP3eKfRLJ
	 p2KBbW5L67FqCYXjW0GJGWc6MuXfUgmDx01oN2xdBuU7asJp5FBMcK0Q4xdfTrB8Pl2kh
	 ZpFuoVdEqk12aOgxgPA6Fzky8Dk83qf7V2tsb907rCo/cD2919MZdwfe0vYAPnN0gG0MQ
	 LzrNETfXe4cYQJSjdjAFUuzSWuURgJV9m67HeVnobTp87GT4tUUn2rfloZsWGRgjRvHtf
	 O3CGLqVTMyu2c5f3M3tZbdJKFVIYvCGsHq3GUTCTfw6uHk0TjqRNJLWXJvgeU0jQuGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132206;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=ynAT34gnJZmqIStm000AAwf0rOCdV/73OZ+PXrkok2Y=;
	b=SGpr0tCd/cP4g5CCPBGm++IthojlGmlAJv/Yh2ofPc//+/xGCurNNwn0WJ6FJolxo5jV
	 rBi+t62qtdxumv2YO5PXdzZVab10UhS7WuKtwCttHKrsajNQpONgonROdTrEmPb9biv3B
	 FohvbQ6pduQDwxeoZt3VoRsV/vwNS+Q4ZVxWMC+fMlvOD7zLtd2/XNSreSCjUEVWoXN5O
	 biRYAAJXXrOfj3Q9pBJDEgtsJ/6LG8GuG8wCq4PZL/9VA/yvzHg4A9gSybv2i3aqprVgj
	 pOAwqbk/W09P5DyDLQyHAVchbss7iJ96eI18t2Er8eFuFW1ThD1hTscUSP52YDtAWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Gksxr2Vg;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8E3606A32E
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 13:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8E3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Gksxr2Vg
DKIM2-Signature:  i=1; m=1; t=1796132203;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:MLE6En+LTXdS6U7jUx0NnrblwUJh
   TfQj5WBeU6ogSAs0nwyxXNCMQFgW/sfdMUBnWCXYRaHW4PVf7z+TaGueHlIccqm2USlPDeCZx7F
   B252R/iiHM2pwF1qKnx7scHLXjFLKA0RuhHLOP1oDZCwoV+Ae/3YAGFvRd9LNgynoieCD5+77fm
   13XZl9vGl+MJ7ocow/CM/8/vnupK3CTlK3WERmOzVNVREA5ZmeH2ZYdaTVQ/h5TTiKslNLDXO7/
   PpGIqtiY4LPB+D7+PtW92gUo0fHR96fz3w+DRwCbUxRDZruZSqSKXAgyn5HHGQ+Vqds0+MC+y6s
   tNWXIC0o89c/Sw==;
Message-Instance:  m=1;
 h=sha256:
   AY0Y9M0K77DjKpoTW0hJXXVgJyH8iBpxFWAyspUIhTs=:
   ynAT34gnJZmqIStm000AAwf0rOCdV/73OZ+PXrkok2Y=,
  sha512:
   7flWDr+BR0jDS+QeydBYdAP8oJoJnSfL44I14ff+dgvwb6fMhePe51eJ22RuXDzmNgctjdpS2/+BRVmFx3JgDA==:
   P8p1HzL+lD44kH+n+OgkHLdBain0KjcQ7Je4ljdZnXz/Nj35q62goCFyPz+MrDpADi30lwx5+R6s/wrmDoQseQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796132196; x=1796736996; i=markus.elfring@web.de;
	bh=ynAT34gnJZmqIStm000AAwf0rOCdV/73OZ+PXrkok2Y=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Gksxr2VgQ7qxEhXrPAC0KVkKZNzyAT4hks4rAa+8ERilpD9X0gsvRrEwdox76oFt
	 crVuZL2tFHEPNmjqtuRQAqLoWPDqbSJXz0vdacVQCOOf7jBV7WW5Qg26Qs9RjbImT
	 yJWPWepbx7RQWgmdRMLXLPumaQYspwCjn2TOslDn6i9bOAd4cEPYaQ7oP3PcVyePY
	 YwDaC8WAy45jBhtKXFCHESQDn7l+RhdM9FTjP6KglOcoXEB7Qg8MJh5dYjD9R2Ixv
	 KoYq5Vtv6P20vz9TJETSz5wvKUHh0z3SS1r+ZWYT66GGoKXMJZB6iMg4jJTlAgWHd
	 +nQ7BIh3MqmsJqfIag==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M5j5k-1xa3023NBi-002wws; Tue, 01
 Dec 2026 14:36:36 +0100
Message-ID: <bca79ec2-e973-4f3f-b58b-99c599754349@web.de>
Date: Tue, 1 Dec 2026 14:36:34 +0100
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
To: Jiawen Liu <1298662399@qq.com>, linux-spi@vger.kernel.org,
 Mark Brown <broonie@kernel.org>, Yinbo Zhu <zhuyinbo@loongson.cn>
Cc: LKML <linux-kernel@vger.kernel.org>
References: <tencent_AA4757DB890E10E977AE52B19EA0C80D9205@qq.com>
Subject: Re: [PATCH 2/2] spi: loongson: handle suspend failures before saving
 registers
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <tencent_AA4757DB890E10E977AE52B19EA0C80D9205@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DEPoDyBQOuxfV4NHn/soRRmpRlTGXzJqz3TVb70gNZHYU6468x9
 R9Ok4SKNBOMREbLeHa+76Fq/8X+baCSa9EDYYPG2l3SqWeYH7v5cbM2KbEdbjGD3V8P6Im9
 aTyS6xI/zgRa1Nds9ovxdRKwD6yXB06c/TClEeSZKGSuPv4y2uMmezd001Pf06v1nSSIUYU
 pdYHmhCN1TDhxwdN0rc3Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:RXt6AbZiB/Q=;hxjoPa5AM/zUSjcwpqTR+o2EcPs
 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

> loongson_spi_suspend() ignores a failure to stop the controller queue,
=E2=80=A6

I suggest to refine the summary phrase for the final commit.

Regards,
Markus
