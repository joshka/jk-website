import audit from '../data/manual-ux-audit.json';
import coverage from '../data/manual-coverage.json';
export { coverage };
export const commands = coverage.commands;
export const scenarios = coverage.scenarios;
const openIssues = new Set(
  audit.findings.filter((finding) => finding.release_status.state !== 'fixed').map((finding) => finding.id),
);
/** Whether a known issue still applies to the release the manual describes. */
export const isOpen = (id: string) => openIssues.has(id);
export const supportLabel: Record<string, string> = {
  native: 'jk screen',
  'command-mode': ': prompt',
  unavailable: 'Not in jk',
};
