
package com.electionhub.service;

import java.io.IOException;

public interface VotingService {

    void castVote(
        String voterId,
        String electionId,
        String candidateId
    ) throws IOException;
}
