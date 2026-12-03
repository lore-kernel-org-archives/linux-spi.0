Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342192;
	b=WSAPULgqgDSqrut1gas0sZasIDR4ccRFc4fyRphQ2ZiQpWQXg57Zqzu6c5zahovvv4zg
	 8++CLgLYWPak1ywnOFpPsti3rfNfYZbR3l+3DnviXQJOut2uxmk+udYM9bV7tLPFpvJmg
	 Nisia4kfclhF4dXqmI9JelCI+FlVK9Bb/Qk04NYYhsSqcSIUI5Go4aMi/Lxv+FpNY9usF
	 /nIVul1qt2RxuLNmtRCinMz6RNrtqm1dQnCe7vRSdxgXuZtYItbeS2b9cqnKOrUeNDoo8
	 9KP2mcMKIpU9jJ6NtMD9RW/EA2+Fkpi5Rd4RInhAdjyledI5kDbLl26MSLnfmeYOjhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ntvlhbkCn9RgelTcNnIs0rvnT4wTtraTPdofqbwRYmk=;
	b=dfVqXuo2oxwUZHyimXIKqeO67vnboZRMhk0DC7xi5/L3Jfln1D5kvuxLxuoBNh/YELvy
	 tn0WV9d4hwOPSytbjVuggmeS8CCCmbvYKlNEppCsHpxPj39b7jBJuruaysaVD1/HNcTjy
	 qJUJNf34q6cYmQMsFDyJFOqRyq4BNzVNXx1Ze6kPb3lasR/fEur6mI4kd9q91sPu+3H55
	 yu0yZBVKe1XBcfNqO656bb82BrpCmMqp2IFvMM8a28aahUx53o2GTXPJhtTq7MF7+lAwS
	 TscALNCmYN89/mj6bLf7e2g0A7209BBWym6cDmLB2kbiyhX9lSK1OVdI1McHnirEQVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZy+rvlB;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63827606A322
	for <linux-spi@vger.kernel.org>; Thu,  3 Dec 2026 23:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63827606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZy+rvlB
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f01f296937so1038535ad.3
        for <linux-spi@vger.kernel.org>; Thu, 03 Dec 2026 15:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342192; x=1796946992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntvlhbkCn9RgelTcNnIs0rvnT4wTtraTPdofqbwRYmk=;
        b=eZy+rvlBS6+NdljBzQ03Wkza/Q/srR81mJOwuywUWrqcAjvG9ySJBcgzjv3X90YKDr
         TqvElK9oEO5YUsSmUb+cAsryIr8Ax0sFyxqydAjyZT0FEZjI/W/BQHL5R34PXUFL1etE
         UnxuVy1fcZbkk6TEQPQV2O7a1Kq9Fzm/qnwgdOJSlb4cq+A/Jo71tXlT5kz1DYYNwWwX
         YARsGd4ZKpcvenbiTUtAkYcNsbLPQYmuekXzv9MWQaXWrHBe3h21TBfuqWjrEKr9XEXW
         6mmxYPRm4KrnylbQymRhb4qRZbbk+W4Nf68as0rWGIKDn+sWqALqbYBFMIbwV/nPSne5
         m08Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342192; x=1796946992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ntvlhbkCn9RgelTcNnIs0rvnT4wTtraTPdofqbwRYmk=;
        b=kjUp+qzInW6BL+5MOZJPlOzduqZXhyK386er07T9FmAQlWyvRk/6KuKKoqaJbjFINa
         r79xqf7KY38FJ8zCksL8aIWjbqZbaHH+jZ1obqOLk20BfFRo3O5rkx2FwqfZBl1nqs2v
         y17+7ploVsegH7OwlOJ3x3CpymwP1xU7wFCkPv+IkDH5Qhx0HNKCxrnXC1UfzsoJTF2s
         vFVMn+orM3/8kucusYAzN5YNetG8OshM3k4VIeSKdkJbDfvH/bu38XS9/dLDl5FwZ/QC
         TFA2FenwD1aAXbiuCmCgXrK/VNqIGeddGjrV72yqLPqz2o8j8kM7s57avl95xrcYFLzS
         B93A==
X-Gm-Message-State: APuU4Z+3sRQcwDjeWVt7KDktS73JSjFbtMX05GOHhjBdeMnJNDMnVTTa
	5upOwCTwCkm9H9nvUCEV0yu1FihbddXJsU6baExqKCf4YjHVP/tx4ZDY09EAcrws
X-Gm-Gg: AZFdTZdQsf7vC2SD9paYODxg3ern5S4hqQ7VfTAh8QfRmbLhR5qIZ1od9CfRQDC1UVc
	zsnlRYWQ39Qm0SJgXgF3jiqwtwCWjsqnvpk4M792U/EpnmrSi2g0I5HIj/oQHaQm/U1v65238bM
	vBrcva7ZdcgcxlB8Wn3KqvaMgd7ipHban1YNACn8BWUjcncO+bnW2dHzc3VQ2TPoqsfB5FM9nVy
	AzDXhdWEzbTnmda62FGUilR47PNx3jzcquTHLCeIhpQxwLZIRAKJokzYm1o86fD4EBiK5InsAS2
	00J3ET64vHc7oHWPxR8oLVT+GV0ByoXQM6TQ8IHYp023bkdZM5PuW5eV7CLDkBAC7cFkjSYDsuJ
	tUqbXJF1BBl7k2BLxHZFD7mfgk7b7HK3ICvZfBGhuGipM5B3hGHpM+ykMpUu63TUbzFHpQLMhsn
	rD3wcUmSJMoyy8WmfVFMVpNLq9wKXKYnhGM8lFMhVxsNRxq9kEwhpQ7Gobc/Q6qrOY+ScuH9nz6
	sivtG/Awf3jiryeDVU4XnOmx0AwEOI9UKGAZT2qQ8sNBfLaetkt+zp3ElbFiaI1qlZRVaIJH85Z
	g9ZCR4tlgRognADDU6UFiT5f9a5t9Rg3vQEHg+4qmXShPCcvTGSwwxEXHBPRV/KCBnvy0IHs2lN
	JN/UXu1pdTZsKiFGYLtjHI4Uh7TBEdeFHFBUtQTCuxlNmxY8ejNat/XM7OUxwIaWaZayoQvzh2c
	spXQHmFJ5OQ1jUbqBy2MkdppDAYgZleZHry70IQK8rGUyvHAMSAOqmMhDfwuXe+lrYxIY4o/0oN
	XNCxMgGyQeToiY=
X-Received: by 2002:a17:903:22c3:b0:2f0:340d:ddb1 with SMTP id d9443c01a7336-2f1ba13584amr1674055ad.13.1796342191570;
        Thu, 03 Dec 2026 15:56:31 -0800 (PST)
Received: from josephctchan-96c-1t.c.googlers.com.com (95.100.125.34.bc.googleusercontent.com. [34.125.100.95])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967a2bsm1660345ad.68.2026.12.03.15.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:56:31 -0800 (PST)
From: Joseph CT Chan <jctchan@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Joseph CT Chan <josephctchan@google.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/5] spi: spi-mux: release mux when parent setup fails
Date: Thu,  3 Dec 2026 23:56:21 +0000
Message-ID: <20261203235626.1437609-2-jctchan@gmail.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

From: Joseph CT Chan <josephctchan@google.com>

When spi_mux_select() switches to a different child, it locks the mux
with mux_control_select(), copies the child's settings into the spi-mux
device and calls spi_setup() on the parent controller. If spi_setup()
fails, spi_mux_select() returns the error without calling
mux_control_deselect(), so the mux stays locked. The next message on
any child of this mux then blocks forever in mux_control_select(), and
so does every other user of the same mux control.

spi_mux_select() also records the new chip select in current_cs before
spi_setup() runs. After a failure, the next message for the same child
skips the copy and spi_setup(), and is sent with a parent that was
never set up for it.

On spi_setup() failure, set current_cs to SPI_MUX_NO_CS, so the next
message sets up the parent again, and release the mux. Record the new
chip select only after spi_setup() succeeds. Resetting current_cs to
SPI_MUX_NO_CS on failure is also needed because priv->spi was already
overwritten with the failing child's settings: leaving current_cs at
the previous child would skip re-copying the previous child's settings
on the next transfer to it.

Tested with KUnit (spi_mux: spi_mux_error_test, added later in this
series) on ARCH=um and x86_64; that case also needs "spi: spi-mux:
finalize message when forwarding fails" to see the error status. Builds
with W=1 on ARCH=um and x86_64. Not tested on hardware.

Developed with help from the Claude and Gemini AI assistants.

Fixes: 5a5fc308418a ("spi: spi-mux: Fix coverity issue, unchecked return value")
Cc: stable@vger.kernel.org
Signed-off-by: Joseph CT Chan <josephctchan@google.com>
---
v3: Rebased on spi/for-7.5; clarified why current_cs is reset to
    SPI_MUX_NO_CS on failure.

 drivers/spi/spi-mux.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-mux.c b/drivers/spi/spi-mux.c
index 08fe1fa32dea..28d7718138a5 100644
--- a/drivers/spi/spi-mux.c
+++ b/drivers/spi/spi-mux.c
@@ -66,9 +66,16 @@ static int spi_mux_select(struct spi_device *spi)
 	priv->spi->mode = spi->mode;
 	priv->spi->bits_per_word = spi->bits_per_word;
 
+	ret = spi_setup(priv->spi);
+	if (ret) {
+		priv->current_cs = SPI_MUX_NO_CS;
+		mux_control_deselect(priv->mux);
+		return ret;
+	}
+
 	priv->current_cs = spi_get_chipselect(spi, 0);
 
-	return spi_setup(priv->spi);
+	return 0;
 }
 
 static int spi_mux_setup(struct spi_device *spi)
-- 
2.56.1.915.g69d5ec7298-goog

