using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(GrievanceTracker.Startup))]
namespace GrievanceTracker
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
