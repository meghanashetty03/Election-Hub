
package com.electionhub.storage;

import com.electionhub.model.Models.State;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;

import java.io.IOException;
import java.nio.file.*;
import java.util.function.Function;

public class JsonStore {

    private final Gson gson =
        new GsonBuilder().setPrettyPrinting().create();

    private final Path file;

    private State state;

    public JsonStore(Path file) throws IOException {

        this.file = file.toAbsolutePath();

        Files.createDirectories(this.file.getParent());

        if (Files.exists(this.file)) {

            state = gson.fromJson(
                Files.readString(this.file),
                State.class
            );

            if (state == null) {
                throw new IOException("Invalid storage file");
            }

        } else {

            state = new State();

            save(state);
        }
    }

    private State copy(State source) {

        return gson.fromJson(
            gson.toJson(source),
            State.class
        );
    }

    public synchronized State snapshot() {

        return copy(state);
    }

    public synchronized <T> T update(
            Function<State, T> operation)
            throws IOException {

        State working = copy(state);

        T result = operation.apply(working);

        save(working);

        state = copy(working);

        return result;
    }

    private void save(State value) throws IOException {

        Path temp = Files.createTempFile(
            file.getParent(),
            "election-",
            ".tmp"
        );

        try {

            Files.writeString(
                temp,
                gson.toJson(value)
            );

            Files.move(
                temp,
                file,
                StandardCopyOption.REPLACE_EXISTING,
                StandardCopyOption.ATOMIC_MOVE
            );

        } finally {

            Files.deleteIfExists(temp);
        }
    }
}
