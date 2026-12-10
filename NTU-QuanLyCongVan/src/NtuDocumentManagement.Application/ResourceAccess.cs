using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Application;

public static class ResourceAccess
{
    // A relationship can grant visibility without delegating management of the unit.
    public static bool CanManageUnit(Actor actor,Document document) =>
        actor.SchoolScope || actor.DepartmentId == document.DepartmentId;

    public static bool CanManageIncoming(Actor actor,Document document) =>
        document.Direction == DocumentDirection.Incoming && actor.Can("Incoming.Assign") && CanManageUnit(actor,document);

    public static bool CanReviewWork(Actor actor,Document document,WorkItem work) =>
        CanManageIncoming(actor,document) && work.AssigneeId != actor.Id;
}

public static class ActionValidation
{
    public static int NoteLimit(string operation) => operation switch
    {
        "recipient" => 300,
        "assign" or "extension" or "approve" or "changes" or "reject" => 1000,
        _ => 2000
    };
}
