// Mirrors the backend's authorize(...) role checks (see backend/src/routes/*.routes.js)
// so the UI doesn't show actions a user's role will just get a 403 for.
export const canMutate = (role, allowedRoles = ['admin', 'manager']) => allowedRoles.includes(role);
