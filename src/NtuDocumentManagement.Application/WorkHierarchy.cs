using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Application;

public static class WorkHierarchy
{
    public static bool CanAddChild(Document document, Guid parentId)
    {
        var seen = new HashSet<Guid>(); Guid? current = parentId;
        while (current.HasValue)
        {
            if (!seen.Add(current.Value)) return false;
            var parent = document.WorkItems.SingleOrDefault(w => w.Id == current.Value);
            if (parent == null || parent.Status is not (WorkStatus.Waiting or WorkStatus.InProgress)) return false;
            current = parent.ParentId;
        }
        return true;
    }

    public static bool HasOpenDescendants(Document document, Guid workId)
    {
        var seen = new HashSet<Guid> { workId }; var queue = new Queue<Guid>(); queue.Enqueue(workId);
        while (queue.TryDequeue(out var parent))
            foreach (var child in document.WorkItems.Where(w => w.ParentId == parent))
            {
                if (!seen.Add(child.Id) || child.Status != WorkStatus.Completed) return true;
                queue.Enqueue(child.Id);
            }
        return false;
    }

    public static void RefreshDocumentState(Document document)
    {
        if (document.Direction != DocumentDirection.Incoming || document.WorkItems.Count == 0) return;
        document.Status = document.WorkItems.All(w => w.Status == WorkStatus.Completed) ? DocumentStatus.Completed
            : document.WorkItems.All(w => w.Status is WorkStatus.Submitted or WorkStatus.Completed) ? DocumentStatus.ResultSubmitted
            : document.WorkItems.Any(w => w.Status != WorkStatus.Waiting) ? DocumentStatus.Processing
            : DocumentStatus.Assigned;
    }
}
