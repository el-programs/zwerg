<script setup>
// Notizen und Kommentare einer Idee (dieselben Kommentare wie auf der Ideenseite), mit Eingabefeld.
import { computed, onMounted, ref, watch } from 'vue';
import { addComment, commentsOf, deleteComment, markSeen, newComments, profile, state } from '../lib/store.js';
import { relativ } from '../lib/format.js';

const props = defineProps({ ideaId: { type: String, required: true } });
const idea = computed(() => state.ideas.find((i) => i.id === props.ideaId));
const comments = computed(() => commentsOf(props.ideaId));
const text = ref('');
const neuSeit = ref('');

onMounted(() => {
  if (!idea.value) return;
  const ungelesen = newComments(idea.value);
  neuSeit.value = ungelesen.length ? ungelesen[0].created_at : '';
  markSeen(props.ideaId);
});
// Kommen neue Kommentare herein, während die Seite offen ist, gelten sie als gelesen.
watch(() => comments.value.length, () => { if (idea.value) markSeen(props.ideaId); });

function senden() {
  if (!text.value.trim()) return;
  addComment(props.ideaId, text.value);
  text.value = '';
}
function loeschen(c) {
  if (confirm('Diesen Eintrag löschen?')) deleteComment(c.id);
}
</script>

<template>
  <div class="thread">
    <form class="eingabe" @submit.prevent="senden">
      <label class="visually-hidden" :for="`notiz-${ideaId}`">Notiz oder Kommentar</label>
      <textarea
        :id="`notiz-${ideaId}`"
        v-model="text"
        class="textarea"
        rows="2"
        placeholder="Notiz oder Kommentar schreiben …"
        @keydown.enter.meta.prevent="senden"
        @keydown.enter.ctrl.prevent="senden"
      ></textarea>
      <button class="btn primary" type="submit" :disabled="!text.trim()">Speichern</button>
    </form>
    <p v-if="!comments.length" class="small muted">Noch keine Einträge.</p>
    <div v-for="c in [...comments].reverse()" :key="c.id" class="eintrag">
      <span class="avatar">{{ profile(c.author_id)?.kuerzel }}</span>
      <div class="grow">
        <div class="row small kopf">
          <strong>{{ profile(c.author_id)?.name }}</strong>
          <span class="muted">{{ relativ(c.created_at) }}</span>
          <span v-if="neuSeit && c.created_at >= neuSeit && c.author_id !== state.me?.id" class="badge-new">neu</span>
          <span class="grow"></span>
          <button v-if="c.author_id === state.me?.id" class="link-btn small" type="button" @click="loeschen(c)">löschen</button>
        </div>
        <p class="body">{{ c.body }}</p>
      </div>
    </div>
  </div>
</template>

<style scoped>
p { margin: 0; }
.grow { flex: 1; min-width: 0; }
.thread { display: flex; flex-direction: column; gap: 12px; }
.eingabe { display: flex; flex-direction: column; gap: 8px; align-items: flex-end; }
.eingabe .textarea { width: 100%; }
.eintrag { display: flex; gap: 10px; }
.eintrag .avatar { width: 30px; height: 30px; flex: none; }
.kopf { gap: 8px; }
.body { white-space: pre-wrap; overflow-wrap: anywhere; margin-top: 2px; }
.link-btn { border: 0; background: none; padding: 0; color: var(--muted); cursor: pointer; text-decoration: underline; }
</style>
