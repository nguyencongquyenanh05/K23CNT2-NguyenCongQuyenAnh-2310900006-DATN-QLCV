using System.IO.Compression;
using System.Text;
using System.Xml;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;

public static class ExcelExporter
{
    // OOXML inline strings never become formulas, including values starting with =,+,-,@.
    public static byte[] Export(IReadOnlyList<DocumentRow> rows, string title)
    {
        using var output = new MemoryStream();
        using (var zip = new ZipArchive(output, ZipArchiveMode.Create, true))
        {
            void Part(string name, string body) { using var writer = new StreamWriter(zip.CreateEntry(name).Open(), new UTF8Encoding(false)); writer.Write(body); }
            Part("[Content_Types].xml", "<Types xmlns=\"http://schemas.openxmlformats.org/package/2006/content-types\"><Default Extension=\"rels\" ContentType=\"application/vnd.openxmlformats-package.relationships+xml\"/><Default Extension=\"xml\" ContentType=\"application/xml\"/><Override PartName=\"/xl/workbook.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml\"/><Override PartName=\"/xl/worksheets/sheet1.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml\"/><Override PartName=\"/xl/styles.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml\"/></Types>");
            Part("_rels/.rels", "<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\"><Relationship Id=\"rId1\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument\" Target=\"xl/workbook.xml\"/></Relationships>");
            Part("xl/workbook.xml", "<workbook xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\" xmlns:r=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships\"><sheets><sheet name=\"Sổ công văn\" sheetId=\"1\" r:id=\"rId1\"/></sheets></workbook>");
            Part("xl/_rels/workbook.xml.rels", "<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\"><Relationship Id=\"rId1\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet\" Target=\"worksheets/sheet1.xml\"/><Relationship Id=\"rId2\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles\" Target=\"styles.xml\"/></Relationships>");
            Part("xl/styles.xml", "<styleSheet xmlns=\"http://schemas.openxmlformats.org/spreadsheetml/2006/main\"><fonts count=\"1\"><font><sz val=\"11\"/><name val=\"Calibri\"/></font></fonts><fills count=\"2\"><fill><patternFill patternType=\"none\"/></fill><fill><patternFill patternType=\"gray125\"/></fill></fills><borders count=\"1\"><border/></borders><cellStyleXfs count=\"1\"><xf/></cellStyleXfs><cellXfs count=\"2\"><xf xfId=\"0\"/><xf numFmtId=\"14\" applyNumberFormat=\"1\" xfId=\"0\"/></cellXfs></styleSheet>");
            using var sheet = XmlWriter.Create(zip.CreateEntry("xl/worksheets/sheet1.xml").Open(), new XmlWriterSettings { Encoding = new UTF8Encoding(false), CloseOutput = true });
            sheet.WriteStartDocument(); sheet.WriteStartElement("worksheet", "http://schemas.openxmlformats.org/spreadsheetml/2006/main");
            sheet.WriteStartElement("cols"); for (int i = 1; i <= 8; i++) { sheet.WriteStartElement("col"); sheet.WriteAttributeString("min", i.ToString()); sheet.WriteAttributeString("max", i.ToString()); sheet.WriteAttributeString("width", i == 3 ? "70" : "23"); sheet.WriteAttributeString("customWidth", "1"); sheet.WriteEndElement(); }
            sheet.WriteEndElement();
            sheet.WriteStartElement("sheetData");
            void Row(params string[] values) { sheet.WriteStartElement("row"); foreach (var value in values) { sheet.WriteStartElement("c"); sheet.WriteAttributeString("t", "inlineStr"); sheet.WriteStartElement("is"); sheet.WriteElementString("t", value); sheet.WriteEndElement(); sheet.WriteEndElement(); } sheet.WriteEndElement(); }
            Row(title); Row($"Ngày lập: {DateTime.UtcNow.Local():dd/MM/yyyy HH:mm}"); Row("Số/ký hiệu", "Luồng", "Trích yếu", "Đơn vị", "Loại", "Ngày văn bản", "Trạng thái", "Độ khẩn");
            foreach (var row in rows)
            {
                sheet.WriteStartElement("row");
                var values = new[] { row.OfficialNumber.Length > 0 ? row.OfficialNumber : row.Reference, row.Direction == DocumentDirection.Incoming ? "Đến" : "Đi", row.Subject, row.Department, row.Type, "", row.Status.Vi(), row.UrgencyName ?? row.Urgency.Vi() };
                for (var i = 0; i < values.Length; i++) { sheet.WriteStartElement("c"); if (i == 5) { sheet.WriteAttributeString("s", "1"); sheet.WriteElementString("v", row.DocumentDate.ToDateTime(TimeOnly.MinValue).ToOADate().ToString(System.Globalization.CultureInfo.InvariantCulture)); } else { sheet.WriteAttributeString("t", "inlineStr"); sheet.WriteStartElement("is"); sheet.WriteElementString("t", values[i]); sheet.WriteEndElement(); } sheet.WriteEndElement(); }
                sheet.WriteEndElement();
            }
            sheet.WriteEndElement(); sheet.WriteEndElement(); sheet.WriteEndDocument();
        }
        return output.ToArray();
    }
}
