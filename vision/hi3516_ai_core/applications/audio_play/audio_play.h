

#ifndef AUDIO_PLAY_H
#define AUDIO_PLAY_H

#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include "sample_comm.h"

#if __cplusplus
extern "C"
{
#endif
    HI_VOID AudioAddLibPath(HI_VOID);
    HI_S32 SAMPLE_AUDIO_AdecAo(char *filename);
    HI_S32 AudioPlay(char *AudioFileName);

    HI_S32 SAMPLE_AUDIO_AiAenc(int num);

#ifdef __cplusplus
}
#endif

#endif