using Avalonia.Controls;
using Avalonia.Platform;

namespace Robin;

internal static class RobinAppIcon
{
    public static WindowIcon Create()
    {
        using var stream = AssetLoader.Open(new Uri("avares://robin/Assets/robin.ico"));
        return new WindowIcon(stream);
    }
}
