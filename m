Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373155;
	b=yQHXoa4KhZEiWhQ4FA8M2W/HlWilf/yxNyFu4vVPpDSDrEek1wE0vCMwFBbCFJyRom2K
	 cw63jWYzeo/PTnSf4OxBqS3eI/eC4sLjDdMeNDSFDAetwhcsnrLkP0N3t5PfSmbvHNBi7
	 qmdgOmpuXmjZTKqDKABh2xvGL6fjA7/KkbMVyStEkvJ385EHAoMrcx5O+V+oKYnLHJUJx
	 HORHUa7V5UInw8/5wABXHAi5W8oG/5oYhoypu3dkQe5W5Nni+k/NBWyJKQ8SXwKP17hZ+
	 I+26GxmlSIEteJQ7W6dlX+QCuICJpZSH0O9TKwwfNz1ko8HEX+Pg164zOUFCIv2cTcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kOq4Rivtbyemew36DDhy3JN6Kw5GFWe6suokxoj7pFI=;
	b=bRsOiV77rgRO7RXaDHs6IxA3D0KZCRDPvwPPnWqH1sHF2rc2xmP8BHBmAjNXr6xm3Tgd
	 4+B1VuiXacAlJrNvBVWl2NF/BI5HuJdneGbhH1MhkBj48eb/UitxNbZpLfjT3iyKSxEQ/
	 Fx+EXXionjjkRGsW432w0yayUNa1JycoC0ZV/nfk3RoXNxHYk84xlt8zM94P/dq8YbX63
	 /fHVnP2iGjMj/GucatFR9T+y5PP0Cgp3P7f+5QoyY4BWtDvRXZZzMKYRdB5oSY315uX09
	 3UA43wPI0ZbL78HPSO6yERyjYyAGZReKaHhBN/k1Exy34aqJQwcrm3EnEak46aGws4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DaRjqFNz;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4915606A31D
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 22:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4915606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DaRjqFNz
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so663398a91.2
        for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 14:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373154; x=1797977954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOq4Rivtbyemew36DDhy3JN6Kw5GFWe6suokxoj7pFI=;
        b=DaRjqFNz2/ABq8ZLmr1vtGc2xdS+wP9ZOcfnFQFKd6/c5Y4vTC2NVbmiKZCKIRLnwi
         s9Tm9p4gTy+IeXw2EMA3lNz+6THm1qLQ+Rgeo17iRxH+X/9p2hE6PEtCndLCRXVNSQ3l
         j+Leg6rWFTbSoiFQ+pHVaXXgKUQNCzRk0QEXNRlm4T2kPEWVWxIToI1hsizPLkwue4VF
         M6A4bziC3EJ4jcpKIMrPCPeutsZMkGjmeXz53ySBFmyFnZ4YnNwXzS8gvg8dExLbQG7B
         JQ7jKocM0EWjdhP0+Z3z813qGQ8Q1ikWclLs/Gyuv9+Lv5C6acZIDylFcToKAiBSzryY
         uv0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373154; x=1797977954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOq4Rivtbyemew36DDhy3JN6Kw5GFWe6suokxoj7pFI=;
        b=10H2vzilmNK2nO6fVj2+2PvHhdzHvPXsV59SP5Q82ajTX6QXuhBWPKRsR3Lj1E4e59
         xQWh5KdPFVTpJntUPIhPja9a5hQ/NCTzXTQwea2NivpIw4f64BUPI/r4m1E09gAYLn7a
         KKom1vmeLMPpdvpAt90JTEueWVTdIzQYFZL4y9v6B89mMTiy/VM+aO8dz8/XknsmP7Jg
         LG0TicE3wIUF312V+Q3xdcutDmB4+qvm4cgwR4qYmyLAx3OFQ7NqDR8e9m5T0rj09BFd
         7mnSVZYgiqdIGVAGfIVvdhAaqn4KZc0zCi0OVrmfh3pU36zQQnH7BTf0eZKrg/omQXsp
         HGZw==
X-Gm-Message-State: AB4q+uFSdFXX5wJ9zjKIoYYasiSNVzrcvWiRO29KU4yfc8kThIKhvI2r
	fuisvsC7R6T+l/d0x2ekapU3Gprtn8viQf55m/9HtNgW0+zMhWvldWm7
X-Gm-Gg: AZFdTZfjvQ5hBdUJBOYlXAaT+PH3Dl/AfwG75Gt04Gp75ozCZIB9Ke6nIC2yx9kMTh3
	YWcyRn2TtsHeMmqzScGwmhjNe7l/vr1t0JJZRGQSNwcCRwQYX3NYVesKoopDepVUOla922vpH93
	UqMrYw7KEeeTFQeJ5Ubpi9ggQ4+oC3Plp6VSPibf6b4B+h7pviD1pWKowIa1kSANkGQVjkpFJk3
	NWyMYghaTtzMk8ieGWkvWNtpgjmYvGO/A7XSwlRKOL6FF3ul22vxGFCVeT+Q9kzkAdQAH2ERsyF
	0ptvFmqP5AdkAxU8mhMo9FTTqLoDMjE+ttmA23WOeYS0M+2qAQpJv/zTpW6nVPI7iNBTznu7EAc
	pvivfSpn7flBJOf9kcbbCfX3eq+oVQAY9EiGOOD1GJWuYo4I6DoTUkun5cvmsTXIzXkbBgNhGrL
	YqOSv1jZmyh0EVa6Sdzuuyi1PKjoOOVewTOkN3GlxE2HxjaCRxqJ7jb2v/TsqW9EbESfrUkHkVc
	Mf5skHyf1KxSqH6PX9ENZrVvM4f/GuZts9+/lf4m/2gddK4jCZB3QPdvex4S+32POaHDT5pKtpz
	ToGy4gPcuumBPFzNmHYGtArauhx/p4MnqTjMiVq0EXFDp23nAlk8m8A+8KKf4vepRXa/m6uXDPy
	Frq2ZWByDZApsjZ9wpNs9fxVi5d70SLxPTdb4jhWnByBpHMRIZUohOHVWXFMdcHyWeJ+qbs7LE1
	q/UDbViilH/x5CmCDQmRxi1YnKJwpCnKIclzhqSmX7fOAUnDUlrGqiLjHfo4Sm57eDSeCxLCzma
	NMPjRxt3nYy/u0=
X-Received: by 2002:a17:90b:1e50:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b94c9ff7d6mr44957a91.65.1797373154131;
        Tue, 15 Dec 2026 14:19:14 -0800 (PST)
Received: from josephctchan-96c-1t.c.googlers.com.com (95.100.125.34.bc.googleusercontent.com. [34.125.100.95])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm6140174a91.14.2026.12.15.14.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:19:13 -0800 (PST)
From: Joseph CT Chan <jctchan@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Joseph CT Chan <josephctchan@google.com>
Subject: Re: [PATCH v3 0/5] spi: spi-mux: error handling and delay fixes
Date: Tue, 15 Dec 2026 22:19:08 +0000
Message-ID: <20261215221908.2186920-1-jctchan@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261203235626.1437609-1-jctchan@gmail.com>
References: <20261203235626.1437609-1-jctchan@gmail.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mark,

Gentle ping on this v3 spi-mux series in case it fell through the cracks:
https://lore.kernel.org/r/20261203235626.1437609-1-jctchan@gmail.com

I verified today that all five patches still apply cleanly with git am
on current spi/for-7.5 (c8281933d3b6) and spi/for-next (c7b36e715e8b).
Please let me know if any changes or a rebase are needed, or if this
should wait for the next cycle.

Thanks,
Joseph
