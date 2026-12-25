Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218335;
	b=fMwqc+MTTTGH1mzydyiYdIm78lMCc0dNgxi/pdXsxsGYMoXHXMIJQRc53w/t9W7hHUbk
	 CgZ1tL1S5uHNUTdeBeBRqiuDnNvmyyDkv6R0t6ivvxirj2ki+v/aTgoseuMdUlY3kx8HD
	 h5zi9UQUP96ScHa+1j8/rzXPJFYGQ1ofQSgf31Az4hzP+LJUwmDHHm1GLcVDpod+fvdn3
	 0wJo/eW3TCiGyhBUaqyXbdyXC2U45XtFIk0e3Cj7m7oArUEX7cdlSWtFbiM2TbWLcwgF0
	 4zGfxhlIH9wWnNL26a5UFhVAY7Gre67kfVAK1SEa5oMUIRB++jMgzsEKMNcM9lmfXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218335;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=dCxGtmRm7z/lGzAMnAEMS4MryBNiom3gl25uuQf5eEs=;
	b=s3I++3yBmTGlYsnIm70BH2A4LuVBAhVcUcfRlOcHq20xu/JLYjr5vRGQOXc0SuySXBWI
	 s4+GRuhl9zcBqYfxoOh2kQrwEaHGQDIu+i6QpOeyK4nMAaR0d5wrINXuOfHs8l31B6wIm
	 OX1FYU5Dlw1X4ujsxGiV+SbkCzUhtxPbHN013UR96tnFcCHhLk1pyfzcp/Q5sk+PcbRJm
	 rJWFZMxmqdM7apUQC/nKv2Q24B4hPdfhkU8FKSb39X01HrZlHvAlO4wjjYmj1eESgjGqK
	 Vpzfh++rwMRpADVFyp/NuWkCKlwRXi/EKvspZE++rXeM6KTCRn1+GzykUCDaCYqL71g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Gm8jfdXR;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0D9606A327
	for <linux-spi@vger.kernel.org>; Fri, 25 Dec 2026 17:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0D9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Gm8jfdXR
DKIM2-Signature:  i=1; m=1; t=1798218332;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:HuCrpoiyQL+egwEcaZz98duNj0k1
   bmp2wNJAz5EG9L3hVuto7uvwDpLwbv7RCxO+JKwJ5UpL/yrrZAW+nr3cgwfMfMWZp/E6V1vRRgd
   4ncUPyj/QIn7Je+kprgu4yklmk2xDiRkakliteyKkDWcMcZqz4uNgPiPalUsFllje3YmVZyXoL1
   PMBQwiJLtelTxejWTHZLXM76WoeBYCMUmf48gwHaXuvPl8hFNeaV/2egvrzfKWgJPXM5289p7Pi
   uUTs+BInXZFPfXad33DfwAzGI+db+ggyjBkn8NkrCw3s8tedGJLBNtbeWlVJB5NFduM0Nxwpfso
   +tSn56P57z2xWQ==;
Message-Instance:  m=1;
 h=sha256:
   O5p7bv4vJz/HFAqlCZMGGLkFF34oLHDe3BGgxPDPM6Y=:
   rU9IWnYp7JIr3gXjXqlByBD0x35TDEzt2lPvP1BNir8=,
  sha512:
   LdAwYe+CS2mYDRLb6Ybg+RKT2gtejR8dQGEw/52MnwnQ2NZFWzolt9Y3ci1dHR/Ld/FQeJyzdLtuauNX1JJI9w==:
   vfPzkbPzIcdLl5E5ik/p8mvyhYXRu3Au46r0N825YQmEcG/9iYUhV8bHoa+jCDttbwsDwg3movlRjiFyxckVcQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798218322; x=1798823122; i=markus.elfring@web.de;
	bh=dCxGtmRm7z/lGzAMnAEMS4MryBNiom3gl25uuQf5eEs=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Gm8jfdXRMj05rEfEBPGGP4Y6vuF+bAYYiMYPR4b3/8lnpxr0hqr5hq2JamQ2NTmw
	 AocnNh0qxN9SlNm4SYDk2cygXqhNmPP6m4SbPBcMj7EO3oUO/pviJKlXr4XK1R18G
	 AEbDmYpSyTCoEyw2PBFCERuPUM9YEJBR2jMOz3uNpbNa1nG2k5x/grIYPC4RSqqKY
	 SxatBxaEWhaqhjJhLuIf1aeSD81LSXqY7EgFhbDjlxLU30ZsjGROd8WbJef5g22td
	 ELl3poTnI7B7Im2dVpn2x+dhm9uZfAjTULWp6x1es9COMd8eAA6ZRP0Gz3cDi+9oP
	 tGumOBG4SsqdQpjYsA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MbkWK-1yCMU232hq-00bwqV; Fri, 25
 Dec 2026 18:05:21 +0100
Message-ID: <18ebff42-8f21-4d54-98a5-df6b01b789ff@web.de>
Date: Fri, 25 Dec 2026 18:05:18 +0100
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
To: Prakriti Sharma <prakriti@synopsys.com>,
 Siddhant Kumar <sidkumar@synopsys.com>, linux-spi@vger.kernel.org,
 devicetree@vger.kernel.org, Mark Brown <broonie@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Jose Abreu <Jose.Abreu@synopsys.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Nelson Costa <Nelson.Costa@synopsys.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
References: <20261225045916.410247-6-prakriti@synopsys.com>
Subject: Re: [PATCH v5 5/5] spi: dw-g2: Add support for memory-mapped XIP
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261225045916.410247-6-prakriti@synopsys.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:aHUe/2TupDB8WUtLhQUuD1leMTkLpHHsKwiz/Ug3YIgP4HKveJ5
 AgglREiq1/GZhooqDlmv7aWslbiZzT4FObujYdFmOM0Sw9n+ZNAi2aPwTQVBBGcTzQ9QDvQ
 GUDNcLkKW6kyL9oeDCfnXXB4Hax/BBUV4lWxylzqHJ73Ub2sXFRVjLHuiR72t1P/oANFTqU
 vLsjOTrBLRBs7EckVKYsw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:E6O7TUbyOU8=;ActT+gC6Vyc3lo/Ow5ZqkQ5JSmk
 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

=E2=80=A6
> +++ b/drivers/spi/spi-dw-g2-mmio.c
=E2=80=A6
> +static ssize_t xip_mode_show(struct device *dev,
> +			     struct device_attribute *attr, char *buf)
> +{
=E2=80=A6
> +	guard(mutex)(&dws->xip_lock);
> +	return sysfs_emit(buf, "%d\n", dws->use_xip);
> +}
> +
> +static ssize_t xip_mode_store(struct device *dev,
> +			      struct device_attribute *attr,
> +			      const char *buf, size_t count)
> +{
=E2=80=A6
> +	mutex_lock(&dws->xip_lock);
> +	ret =3D dw_spi_g2_xip_mode_set(dws, val);
> +	mutex_unlock(&dws->xip_lock);
> +
> +	return ret ? ret : count;
> +}
=E2=80=A6

What did hinder the application of lock guards at any more source code pla=
ces?

Regards,
Markus
