# KAALIX Jupyter Terminal

Docker-based JupyterLab with browser terminal, Python notebooks, file browser and common Linux tools.

## Deploy on Render

1. Create a Render Blueprint from this GitHub repository, or create a Docker Web Service.
2. The included render.yaml selects Singapore and the free plan.
3. Render generates JUPYTER_TOKEN automatically. Keep it secret.
4. Deploy and open the generated onrender.com URL. Enter the token when prompted.

## Local Docker

```bash
docker build -t kaalix-jupyter .
docker run --rm -p 7860:7860 -e JUPYTER_TOKEN='use-a-long-random-secret' -v jupyter-work:/home/jovyan/work kaalix-jupyter
```

Open http://localhost:7860.

## Notes

- Free Render services may sleep and their filesystem is ephemeral. Files may be lost on restart/redeploy.
- For persistent work, attach a persistent disk and mount it at /home/jovyan/work on a supported paid plan.
- This is an unprivileged container terminal, not host root access.
- Anyone who has the Jupyter token can execute code in this container. Do not share it.
