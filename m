Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504101;
	b=pyDmSmgK5Dp9HDVJiiJDW8m/3YwJIuAE9001DJTDFJBGVLOb/QaZ46SXP69KQcWvwTUE
	 16dw/L2lmhYM1n/uMICsP9QA2fIGT0nMEUDe7WGLLkFTjYEdY2IDegdAxvVncBgenL0JR
	 Q5ZmcwRCAya///ebmowpUhqcwitb7RMcDnGDqw8vt5C/HWSPeSzIXKrbNum7KYdrN1YKj
	 fQxDD4fJmnwrhnSBUMI7b5MGo0jv25wQIjNqnlk5/hxvMFcRuLM55uL/RQ569dT+twAcO
	 g8FTGtJPM8PgFSDESF1MT2/CCs2dol4WjzmLivNt7M0CzbQaJ8d8IAu/h81cj5YmUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504101;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=GuEKMA81x4UirGa++no2GEZk5rPCg+6rH7R+gWi/PS4=;
	b=VxakypIMdo7DsC4W72AH/zGep58A+nSfps/0/gKJ0Mq0HhuTIptmVo4KJb8beb32p08H
	 Um+gXk193YHnpUuIiP0TukpPIcOssQWwDvtM7J4dsBFmdLX0iIFDZcZsUH5R07KS3YNar
	 8IkPf22g4cScFpg51Is58XhEc8CV+Ktow5g5kkUJrArCiP+JeaQiZ85r2uy2iJNU0p/F1
	 wDmYx6Olgqd2zU2nzmL8PXPdqqFg81WsYpRC/IR9GUX812X9ZUlJ+Dt7N0c/kw/2Okn9h
	 pwNQxIhIOH7a72lRejwgxUsjsN7mI7aIuffmycs22h0VTAXYUGfYutt/QbiBltvfRNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DlrY9SRM;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF66606A31D;
	Thu, 17 Dec 2026 10:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DlrY9SRM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id AC8394E41A00;
	Thu, 17 Dec 2026 10:41:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7ADE7604ED;
	Thu, 17 Dec 2026 10:41:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1C7EB103C1F6E;
	Thu, 17 Dec 2026 11:41:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797504097; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GuEKMA81x4UirGa++no2GEZk5rPCg+6rH7R+gWi/PS4=;
	b=DlrY9SRMGsrtDBoQ2gdgQGwV3ne+ra36LegVtl5T4xHUy9ix0BNmu0l2oDRbp+2UgumLVd
	JF+LUrIsbIecPNr9YxtMJwqvpj96mEPWblMWO4K4YqlYq8FsWewqtfKi4t1jyHg9i3hgCH
	kIh0qkfOcTmAVGqKROIRaOa7NFVXMBqllVxSh6dEsAzGmGrZE4MkwzDD1GrtoFqMiwzlLd
	6SRcbWogyu3jxctgQNqvHuwsEuRmtuqnatI6HE2znDoVDJh4mG+9WcWv2Cz4VmdTA7btc7
	arWEl8H1S3F/4FENxBz4sTJVx6bwe945mUDtVvoBNmQWPV9rpgIGYtGLx6cFog==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Jacky Huang <ychuang570808@gmail.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Steam Lin <stlin2@winbond.com>,  linux-spi@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO transfers
In-Reply-To: <c352e98d-18d6-4fc2-aa06-76a31407d9f4@sirena.org.uk> (Mark
	Brown's message of "Wed, 16 Dec 2026 12:00:55 +0000")
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
	<20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
	<179692142444.176092.15328537165369399840.b4-review@b4>
	<e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
	<8e654b1f-061d-413a-8c75-267687cbda63@sirena.org.uk>
	<874icdebg9.fsf@bootlin.com>
	<c352e98d-18d6-4fc2-aa06-76a31407d9f4@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 11:41:34 +0100
Message-ID: <87jyl8fau9.fsf@bootlin.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 16/12/2026 at 12:00:55 GMT, Mark Brown <broonie@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 12:01:26PM +0100, Miquel Raynal wrote:
>> On 11/12/2026 at 12:36:18 GMT, Mark Brown <broonie@kernel.org> wrote:
>> > On Fri, Dec 11, 2026 at 01:19:51PM +0800, Jacky Huang wrote:
>
>> >> For supported SPI-mem operations with native CS, spi_mem_exec_op()
>> >> calls the controller's ->exec_op() directly, bypassing that splitting.
>> >> With patch 1/3 applied, the driver passes the entire data phase to
>> >> nuvoton_qspi_txrx(),
>> >> so a data phase larger than 4 KiB can reach i =3D=3D 4096 and call
>> >> cond_resched().
>
>> >> Since that's the path this patch is meant to cover, I think the code =
can
>> >> stay as is.
>
>> > You just need to pick a slightly different number (say subtract 1) her=
e.
>
>> Are you sure about that? I tend to agree with Jacky. Regular SPI
>> transfers are not concerned by this, it is mostly to allow scheduling on
>> big spi-mem transfers (several pages, up to a block). In this path,
>> spi_split_transfers_maxsize() is not called. The only size limitation
>> that was enforced (through spi_mem_adjust_op_size()) has been dropped in
>> patch 1/3.
>
> This is also called from _transfer_one() which will have an issue if you
> get something like a firmware download going through the device.  It's
> not going to be the common case, it's far more likely that a flash would
> see large transfers, but for how simple the change would be it seems
> reasonable.

Ah yes, I now see what you mean!

Reducing by one the threshold in this helper does not work well, because
it would lead to a double cond_resched() at the end of every spi-mem
transfer, but I do agree that we could have one at the end of
_transfer_one() directly (the existing one in the txrx helper would be
kept, but never reached as you pointed out). With this approach, a big
firmware transfer would also see those cond_resched(). A single 4kiB
spi_transfer as well, but that is slightly less impacting, more
readable, and anyway unavoidable. So I will go for this little change
indeed.

Thanks,
Miqu=C3=A8l
