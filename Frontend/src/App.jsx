
import { useEffect, useState } from "react";
import "./App.css";

function App() {
  // Store project data
  const [projects, setProjects] = useState([]);

  // Store loading status
  const [loading, setLoading] = useState(true);

  // Store error message
  const [error, setError] = useState("");

  // Fetch data from FastAPI
  useEffect(() => {
    fetch("http://127.0.0.1:8000/api/reports/project-progress")
      .then((response) => {
        if (!response.ok) {
          throw new Error("Failed to fetch project data");
        }
        return response.json();
      })
      .then((data) => {
        setProjects(data);
        setLoading(false);
      })
      .catch((err) => {
        setError(err.message);
        setLoading(false);
      });
  }, []);

  // Calculate dashboard totals
  const totalProjects = projects.length;

  const totalPipelines = projects.reduce(
    (sum, project) => sum + project.number_of_pipelines,
    0
  );

  const totalPlanned = projects.reduce(
    (sum, project) => sum + project.planned_length,
    0
  );

  const totalCompleted = projects.reduce(
    (sum, project) => sum + project.completed_length,
    0
  );

  const totalPending = totalPlanned - totalCompleted;

  const overallProgress =
    totalPlanned > 0
      ? ((totalCompleted / totalPlanned) * 100).toFixed(2)
      : "0.00";

  if (loading) {
    return <h2 className="message">Loading project data...</h2>;
  }

  if (error) {
    return <h2 className="message">Error: {error}</h2>;
  }

  return (
    <div className="dashboard">
      <header className="header">
        <h1>GeoInfra Project Dashboard</h1>
        <p>Water Pipeline Project Progress Monitoring</p>
      </header>

      <section className="cards">
        <div className="card">
          <h3>Total Projects</h3>
          <h2>{totalProjects}</h2>
        </div>

        <div className="card">
          <h3>Total Pipelines</h3>
          <h2>{totalPipelines}</h2>
        </div>

        <div className="card">
          <h3>Planned Length</h3>
          <h2>{totalPlanned} m</h2>
        </div>

        <div className="card">
          <h3>Completed Length</h3>
          <h2>{totalCompleted} m</h2>
        </div>

        <div className="card">
          <h3>Pending Length</h3>
          <h2>{totalPending} m</h2>
        </div>

        <div className="card">
          <h3>Overall Progress</h3>
          <h2>{overallProgress}%</h2>
        </div>
      </section>

      <section className="report">
        <h2>Project Progress Report</h2>

        <div className="table-container">
          <table>
            <thead>
              <tr>
                <th>Project Name</th>
                <th>Location</th>
                <th>Pipelines</th>
                <th>Planned (m)</th>
                <th>Completed (m)</th>
                <th>Pending (m)</th>
                <th>Progress</th>
              </tr>
            </thead>

            <tbody>
              {projects.map((project) => (
                <tr
                  key={project.project_name}
                  className={
                    project.progress_percentage < 50
                      ? "below-50"
                      : ""
                  }
                >
                  <td>{project.project_name}</td>
                  <td>{project.location}</td>
                  <td>{project.number_of_pipelines}</td>
                  <td>{project.planned_length}</td>
                  <td>{project.completed_length}</td>
                  <td>{project.pending_length}</td>
                  <td>
                    <div className="progress-container">
                      <div
                        className="progress-bar"
                        style={{
                          width: `${Math.min(
                            100,
                            Math.max(0, project.progress_percentage ?? 0)
                          )}%`,
                        }}
                      ></div>
                    </div>
                    {project.progress_percentage ?? "N/A"}%
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>

      <footer>
        GeoInfra Dashboard | Project Monitoring System
      </footer>
    </div>
  );
}

export default App;
