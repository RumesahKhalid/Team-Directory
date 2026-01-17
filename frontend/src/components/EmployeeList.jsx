import React from 'react';
import EmployeeCard from './EmployeeCard';

const EmployeeList = ({ employees }) => {
  if (employees.length === 0) {
    return <div className="no-results"><p>No employees found.</p></div>;
  }

  return (
    <div className="employee-list">
      {employees.map(emp => <EmployeeCard key={emp.id} employee={emp} />)}
    </div>
  );
};

export default EmployeeList;
