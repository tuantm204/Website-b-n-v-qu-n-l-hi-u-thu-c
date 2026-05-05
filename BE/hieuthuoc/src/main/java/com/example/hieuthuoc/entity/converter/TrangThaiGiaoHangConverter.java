package com.example.hieuthuoc.entity.converter;

import java.text.Normalizer;
import java.util.Locale;

import com.example.hieuthuoc.entity.DonHang.TrangThaiGiaoHang;

import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter
public class TrangThaiGiaoHangConverter implements AttributeConverter<TrangThaiGiaoHang, String> {

	@Override
	public String convertToDatabaseColumn(TrangThaiGiaoHang attribute) {
		return attribute == null ? null : attribute.name();
	}

	@Override
	public TrangThaiGiaoHang convertToEntityAttribute(String dbData) {
		if (dbData == null || dbData.isBlank()) {
			return null;
		}

		String value = dbData.trim();
		try {
			return TrangThaiGiaoHang.valueOf(value);
		} catch (IllegalArgumentException ex) {
			String normalized = normalize(value);

			if (normalized.contains("dang xu ly") || normalized.contains("xu ly")) {
				return TrangThaiGiaoHang.DANG_XU_LY;
			}
			if (normalized.contains("dang giao") || normalized.contains("ang giao")) {
				return TrangThaiGiaoHang.DANG_GIAO;
			}
			if (normalized.contains("da huy") || normalized.endsWith("huy")) {
				return TrangThaiGiaoHang.DA_HUY;
			}
			if (normalized.contains("tra hang")) {
				return TrangThaiGiaoHang.TRA_HANG;
			}
			if (normalized.contains("da giao") || "giao".equals(normalized)) {
				return TrangThaiGiaoHang.DA_GIAO;
			}

			throw new IllegalArgumentException("Giá trị trạng thái giao hàng không hợp lệ: " + dbData, ex);
		}
	}

	private String normalize(String value) {
		String normalized = Normalizer.normalize(value, Normalizer.Form.NFD);
		normalized = normalized.replaceAll("\\p{M}+", "");
		normalized = normalized.toLowerCase(Locale.ROOT);
		normalized = normalized.replaceAll("[^a-z0-9]+", " ").trim();
		normalized = normalized.replaceAll("\\s+", " ");
		return normalized;
	}
}
