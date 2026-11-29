using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace NtuDocumentManagement.Infrastructure.Migrations
{
    /// <inheritdoc />
    public partial class ConfigurableClassifications : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<Guid>(
                name: "AccessEntryId",
                table: "Documents",
                type: "uniqueidentifier",
                nullable: true);

            migrationBuilder.AddColumn<Guid>(
                name: "UrgencyEntryId",
                table: "Documents",
                type: "uniqueidentifier",
                nullable: true);

            migrationBuilder.AddColumn<int>(
                name: "Behavior",
                table: "CatalogEntries",
                type: "int",
                nullable: true);

            migrationBuilder.CreateIndex(
                name: "IX_Documents_AccessEntryId",
                table: "Documents",
                column: "AccessEntryId");

            migrationBuilder.CreateIndex(
                name: "IX_Documents_UrgencyEntryId",
                table: "Documents",
                column: "UrgencyEntryId");

            migrationBuilder.AddForeignKey(
                name: "FK_Documents_CatalogEntries_AccessEntryId",
                table: "Documents",
                column: "AccessEntryId",
                principalTable: "CatalogEntries",
                principalColumn: "Id",
                onDelete: ReferentialAction.Restrict);

            migrationBuilder.AddForeignKey(
                name: "FK_Documents_CatalogEntries_UrgencyEntryId",
                table: "Documents",
                column: "UrgencyEntryId",
                principalTable: "CatalogEntries",
                principalColumn: "Id",
                onDelete: ReferentialAction.Restrict);
            migrationBuilder.InsertData("CatalogEntries", new[] { "Id", "Kind", "Name", "Active", "Behavior" }, new object[] { new Guid("30000000-0000-0000-0000-000000000001"), "Urgency", "Bình thường", true, 0 });
            migrationBuilder.InsertData("CatalogEntries", new[] { "Id", "Kind", "Name", "Active", "Behavior" }, new object[] { new Guid("30000000-0000-0000-0000-000000000002"), "Urgency", "Khẩn", true, 1 });
            migrationBuilder.InsertData("CatalogEntries", new[] { "Id", "Kind", "Name", "Active", "Behavior" }, new object[] { new Guid("30000000-0000-0000-0000-000000000003"), "Urgency", "Hỏa tốc", true, 2 });
            migrationBuilder.InsertData("CatalogEntries", new[] { "Id", "Kind", "Name", "Active", "Behavior" }, new object[] { new Guid("30000000-0000-0000-0000-000000000004"), "AccessLevel", "Nội bộ", true, 0 });
            migrationBuilder.InsertData("CatalogEntries", new[] { "Id", "Kind", "Name", "Active", "Behavior" }, new object[] { new Guid("30000000-0000-0000-0000-000000000005"), "AccessLevel", "Hạn chế", true, 1 });
            migrationBuilder.Sql("UPDATE d SET UrgencyEntryId=c.Id FROM Documents d JOIN CatalogEntries c ON c.Kind='Urgency' AND c.Behavior=d.Urgency;");
            migrationBuilder.Sql("UPDATE d SET AccessEntryId=c.Id FROM Documents d JOIN CatalogEntries c ON c.Kind='AccessLevel' AND c.Behavior=d.Access;");
            migrationBuilder.Sql("IF NOT EXISTS(SELECT 1 FROM CatalogEntries WHERE Kind='Channel' AND Name=N'Điện tử') INSERT INTO CatalogEntries(Id,Kind,Name,Active) VALUES(NEWID(),'Channel',N'Điện tử',1);");
            migrationBuilder.Sql("IF NOT EXISTS(SELECT 1 FROM CatalogEntries WHERE Kind='Channel' AND Name=N'Trực tiếp') INSERT INTO CatalogEntries(Id,Kind,Name,Active) VALUES(NEWID(),'Channel',N'Trực tiếp',1);");
            migrationBuilder.Sql("IF NOT EXISTS(SELECT 1 FROM CatalogEntries WHERE Kind='Channel' AND Name=N'Bưu chính') INSERT INTO CatalogEntries(Id,Kind,Name,Active) VALUES(NEWID(),'Channel',N'Bưu chính',1);");
            migrationBuilder.Sql("IF NOT EXISTS(SELECT 1 FROM CatalogEntries WHERE Kind='Tag' AND Name=N'Đào tạo') INSERT INTO CatalogEntries(Id,Kind,Name,Active) VALUES(NEWID(),'Tag',N'Đào tạo',1);");
            migrationBuilder.Sql("IF NOT EXISTS(SELECT 1 FROM CatalogEntries WHERE Kind='Tag' AND Name=N'Hành chính') INSERT INTO CatalogEntries(Id,Kind,Name,Active) VALUES(NEWID(),'Tag',N'Hành chính',1);");
            migrationBuilder.Sql("IF NOT EXISTS(SELECT 1 FROM CatalogEntries WHERE Kind='Tag' AND Name=N'Nghiên cứu') INSERT INTO CatalogEntries(Id,Kind,Name,Active) VALUES(NEWID(),'Tag',N'Nghiên cứu',1);");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_Documents_CatalogEntries_AccessEntryId",
                table: "Documents");

            migrationBuilder.DropForeignKey(
                name: "FK_Documents_CatalogEntries_UrgencyEntryId",
                table: "Documents");

            migrationBuilder.DropIndex(
                name: "IX_Documents_AccessEntryId",
                table: "Documents");

            migrationBuilder.DropIndex(
                name: "IX_Documents_UrgencyEntryId",
                table: "Documents");

            migrationBuilder.DropColumn(
                name: "AccessEntryId",
                table: "Documents");

            migrationBuilder.DropColumn(
                name: "UrgencyEntryId",
                table: "Documents");

            migrationBuilder.DropColumn(
                name: "Behavior",
                table: "CatalogEntries");
        }
    }
}
