import recordings from '../data/manual-media.json';
import { base } from './manual';
import { jkVersion } from './release';

export interface Recording {
  id: string;
  title: string;
  group: string;
  manual_slugs: string[];
  path: string;
  video: string;
  checkpoints: { id: string; png: string; state: string; text: string }[];
  metadata: string;
  metadata_sha256: string;
  review: string;
  assertions: string[];
  logs: string[];
  artifacts: { path: string; sha256: string; bytes: number }[];
  duration: number;
}
export const media = recordings as { version: string; scenarios: Recording[] };
/** Whether the recordings show the release that the manual describes, and so the same keys. */
export const recordingsAreCurrent = media.version.startsWith(`v${jkVersion}`);
export const recordedVersion = media.version.match(/^v(\d+\.\d+\.\d+)/)?.[1] ?? media.version;
export const checkpointAnchor = (recording: Recording, checkpointId: string) =>
  `${recording.id}--${checkpointId}`;
const encodedPath = (path: string) => path.split('/').map(encodeURIComponent).join('/');
export const mediaLink = (recording: Recording, file: string) =>
  `${base}assets/${encodedPath(recording.path)}/${encodedPath(file)}`;
