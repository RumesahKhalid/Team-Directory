import React, { useState, useEffect } from 'react';
import axios from 'axios';
import EmployeeList from './components/EmployeeList';
import SearchBar from './components/SearchBar';
import './App.css';

function App() {
  const [employees, setEmployees] = useState([]);
  const [filteredEmployees, setFilteredEmployees] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetchEmployees();
  }, []);

  const fetchEmployees = async () => {
    try {
      setLoading(true);
      const response = await axios.get(
        'http://127.0.0.1:8080/employees.cfc?method=getAllEmployees'
      );
      if (response.data.error) throw new Error(response.data.message);

      setEmployees(response.data);
      setFilteredEmployees(response.data);
      setError(null);
    } catch (err) {
      setError('Failed to fetch employees. Make sure the server is running.');
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  const handleSearch = async (searchTerm) => {
    if (!searchTerm.trim()) {
      setFilteredEmployees(employees);
      return;
    }

    try {
      setLoading(true);
      const response = await axios.get(
        `http://127.0.0.1:8080/employees.cfc?method=searchEmployees&searchTerm=${encodeURIComponent(searchTerm)}`
      );
      if (response.data.error) throw new Error(response.data.message);
      setFilteredEmployees(response.data);
      setError(null);
    } catch (err) {
      setError('Search failed. Please try again.');
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  const handleRefresh = () => fetchEmployees();

  return (
    <div className="app">
      <header className="app-header">
        <h1>👥 Team Directory</h1>
        <p>Find and connect with your colleagues quickly</p>
      </header>

      <main className="app-main">
        <div className="controls">
          <SearchBar onSearch={handleSearch} />
          <button onClick={handleRefresh} className="refresh-btn">↻ Refresh</button>
        </div>

        {loading && (
          <div className="loading">
            <div className="spinner"></div>
            <p>Loading employees...</p>
          </div>
        )}

        {error && (
          <div className="error">
            <p>⚠️ {error}</p>
            <button onClick={fetchEmployees} className="retry-btn">Retry</button>
          </div>
        )}

        {!loading && !error && (
          <>
            <div className="results-info">
              <p>Showing {filteredEmployees.length} employee{filteredEmployees.length !== 1 ? 's' : ''}</p>
            </div>
            <EmployeeList employees={filteredEmployees} />
          </>
        )}
      </main>

      <footer className="app-footer">
        <p>© 2026 Team Directory • Built with React & ColdFusion</p>
      </footer>
    </div>
  );
}

export default App;
