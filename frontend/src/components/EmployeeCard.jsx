import React from 'react';
import { FaUserTie, FaEnvelope, FaIdBadge } from 'react-icons/fa';

const EmployeeCard = ({ employee }) => {
  const roleColors = {
    'Software Developer': '#4f46e5',
    'Project Manager': '#10b981',
    'UI/UX Designer': '#f59e0b',
    'Quality Assurance': '#ef4444',
    'DevOps Engineer': '#8b5cf6',
    'Business Analyst': '#06b6d4',
    'Team Lead': '#ec4899',
  };

  const color = roleColors[employee.role] || '#6b7280';

  return (
    <div className="employee-card" style={{ borderLeftColor: color }}>
      <div className="card-avatar" style={{ background: color + '20' }}>
        {employee.firstName.charAt(0)}{employee.lastName.charAt(0)}
      </div>

      <div className="card-body">
        <h3>{employee.firstName} {employee.lastName}</h3>
        <p className="employee-role" style={{ color }}>{employee.role}</p>

        <div className="employee-id">
          <FaIdBadge /> {employee.id}
        </div>

        <div className="employee-contact">
          <FaEnvelope /> {employee.firstName.toLowerCase()}.{employee.lastName.toLowerCase()}@company.com
        </div>
      </div>
    </div>
  );
};

export default EmployeeCard;
