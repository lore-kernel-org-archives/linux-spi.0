Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883174;
	b=orb6YO+Jn9IK96dEjF0qU0xbqBnc4ABZHdX5a4q+tdZfs5CLd7Sx7IEtokNbYIue4XqO
	 AAUJD/DZOvz7FcUBHX1xQGJeArCaAW1K1VhmcpW79Nj8glV6+fteiIbAcucOjKz4DB0UQ
	 WmNabyCOsBcSxgnTWaAQCTj2klOKW6ssBfWuwp43oOmO5kbTgS7fR7U+yyGQqRQ+KhREz
	 +BcvdDkDIcThFEeatj7mPpb/GS7y69bLZTiLyLHp/99DNTrX2mTdCA9ZI2J83eeyNMw1D
	 sUk2je7BqKnpW4lFkJU2pNYOFF8jzCRLjwByGI2SP1lnbOh29qqBGvhWwKHSgs1BETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IRtlGaipgRwcOwYt4/fJfDydOoeHjIvfi9G80ATAaWg=;
	b=V4Cp/MJwnNI6nnYbkVCDWchMaCT7tUg/SkcgIDPAG7RnfeZ7MowmBSGyKY0xL3Gdi+B9
	 K7Gk5SaFhn15bWd3ROM5hOpQ+sNcCCJbwW7YedEKGl548BOlUP2dERsL7wWIkQr82hJDG
	 rFTWylG5hIkHzuth+74XJpvXk3sU35Lub/rQBDcC2NboaqnRyC92oZk/S4F8ToRY0Fe9G
	 AwZyER2Pbn9Eh8Sl5M9MNygQcdDHYZuCLujjE5BUXSK6f+5ANZ+YgEEdJsVmNlREK/9th
	 H81c8I/TLqNGb7UEXGhqDcmReFyw6UQOcZQvkJGAZQ2IrTc0AtXAs0CBxiL2ODCo4kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMUeH+fL;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C728606A31D
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 06:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C728606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMUeH+fL
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1152612b3a.0
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 22:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883172; x=1797487972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRtlGaipgRwcOwYt4/fJfDydOoeHjIvfi9G80ATAaWg=;
        b=qMUeH+fLKIGFq0RYvh6Gi9QsaBiQ3dSD1XkmDNJcXaCzFUawL7DreomO71wBrwS36A
         dHXfcRL0Ibt8RpfONbaGZt7zL5eq81dxIoHpXdqY+pikukHI6e5zbos4GtcBo5KigONB
         +pTrADFsVMqdKBbTdUBkV9gsbBlPOMBexERbGDfi2rEYQ/L7GT4iw99dFop1CgDENOfF
         rd/0gwwseSKLbXqbcmC/kibCF8is1MECvI4BQhmSdG2N1oQzcpbRTnt0drXkh/i6Pnpv
         RXuMp/dW2k794NVRk5nQzUkzzVYqOjcBsiaPbGKOl+9WQPcXOr1zWEVFTMANFkv4q3Es
         SvlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883172; x=1797487972;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRtlGaipgRwcOwYt4/fJfDydOoeHjIvfi9G80ATAaWg=;
        b=evWXKTqJbmQftREHQSxLlm7E5BjXE0pwV4NJfE+imtpG43oOqQ7OkbPsm1j1/1QqAN
         j9stp7ermaC1FlsFxjlNutBhGXGo4TPYANlJnSNNzkNVI8FRggbxRjQXj22jp2jlp8L5
         E6Y9XGF5EHnwO3d5oVjYJDI6qBFTj/eRzqVWdd/afdtb5UCK6oz+Y7c+9OlZeC8bYbVW
         UTKI0OPvqDS2m+LIOuiDdyz1tIFQkMlfrq6f9pvTSSby2le7M33NbZxBzXUPsrx6CCR4
         6Obluu8Zk644WVCZMA/6aNrx5zgHTQ+WGt9Wfh4gQcpB6CMTKZtGw3VWp4dxXS0yQB0D
         vJOA==
X-Forwarded-Encrypted: i=1; AL+hErGo+aC4TvhFIEJJGkpsAgWFZBfW8M+jLd4jQXTErCiuYkhxsW+rihTZJgE/GYLhEYJRi6AjGAHyNg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo3qXQd7Vz5C0b96DFudrysjuss9x3IY48rFnSwqP5418Y/jpm
	OwOEGyzB2jJNgp+5Rh9ZOMMHlVqY5R/SzlY3bTsKlCb4o8ov6SWIx3xC
X-Gm-Gg: AZFdTZfVv6xiYFDyrPsMRYKsptXvhFVkzbe+/h/BM0nA/D3sYfER2Tyv/JAoSU2wPTW
	8Ph3L4m+ixBq5x6yivCUx25YxT7vKidZ8foNVZAP2ROOeN+xQS5lbX1/pOZnrabMQBEImKOJ2My
	xLroNJJ3mg9pY70vT1AbayvCo0iZhSHhdyeteDXXcvHyEKXammu2Y4pvIb6n4D7rMO/73lKci6+
	IBVkxxyJTMhDdyFWrvgxscEkt3vbi9yQTnpoLn0q5nZWTD6TIuY6Ajxe9nJebb7D3sTfwZwL78K
	rjq3YcCfE24bh5J4Yf2GUXDJNTVOV0/uO7W3zQiryAwDB6UOOmkOXuSrBrnWZc0MeKNgBzJw4TG
	01A64AlDWahCBokJMKKpSNB0+FLMFT/mdMkfb+YP+DDoPXP7akgORIf4wc4zex+wa7LKV394VTj
	evvGLp3xZn9tPv+5EMf4TTIXeyqUjw5dl8nXyEPFC7XrgIzAJT2Fl4bXwQ1JryX9tGk6ZOPFie7
	lizLgWxOIUp2im8+wNBVsuyMmqP4lnxWKJyV+bkZLujVEPPeGWqh6LD+T21Md0XASRnU8QyJhFB
	cRrn9p6flgoUdziskF5lcu0t3GjkZROeIKrABs7mE8z5rR7chPPHniXyaBCsjoDmzSiATFt8tOP
	8wClUvLSokg==
X-Received: by 2002:a05:6a00:1494:b0:8e4:6372:e22c with SMTP id d2e1a72fcca58-8e4fdb4c34emr5596668b3a.38.1796883172515;
        Wed, 09 Dec 2026 22:12:52 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm1331066b3a.57.2026.12.09.22.12.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:12:51 -0800 (PST)
Message-ID: <e75c8dbf-3742-4708-8665-2189d0bc5b77@gmail.com>
Date: Thu, 10 Dec 2026 14:12:47 +0800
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
Subject: Re: [PATCH 1/3] spi: ma35d1-qspi: Drop a pure software limitation
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-1-e5066ad2efe3@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-1-e5066ad2efe3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On Wed, Nov 18, 2026, Miquel Raynal wrote:
> Link: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Flinux-mtd%2F20261030144108.2211604-1-miquel.raynal%40bootlin.com%2FT%2F%23u&data=05%7C02%7Cychuang3%40nuvoton.com%7C4856747dbc1d47e1ecf408df457b9152%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639306069209928459%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=DjlE6a4YnrEtufhSuar9zul2T4hgmPs9S83mdMlDcPA%3D&reserved=0
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   drivers/spi/spi-ma35d1-qspi.c | 13 -------------
>   1 file changed, 13 deletions(-)
>
>
Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>


Best regards,
Jacky Huang

