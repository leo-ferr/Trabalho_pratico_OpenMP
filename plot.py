import pandas as pd
import matplotlib.pyplot as plt
import os

def gera_grafico(caminho):

    df = pd.read_csv(caminho)
    df.columns = df.columns.str.strip()

    df["total_us"] = df["total_us"].apply(
        lambda x: x / 1_000_000 if x > 1000 else x
    )
    df["kernel_us"] = df["kernel_us"].apply(
        lambda x: x / 1_000_000 if x > 1000 else x
    )

    agg = (
        df.groupby(["task", "n", "threads"])
        .agg(
            total_mean=("total_us", "mean"),
            total_var=("total_us", "var"),
            kernel_mean=("kernel_us", "mean"),
            kernel_var=("kernel_us", "var"),
        )
        .reset_index()
    )

    for task in agg["task"].unique():
        sub = agg[agg["task"] == task]

        fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(10, 8), sharex=True)

        for th in sorted(sub["threads"].unique()):
            s = sub[sub["threads"] == th]
            ax1.plot(s["n"], s["total_mean"], marker="o",
                    label=f"Média - threads={th}")
            ax1.plot(s["n"], s["total_var"], marker="x", linestyle="--",
                    label=f"Variância - threads={th}")

        ax1.set_title("tempo total")
        ax1.set_xlabel("n")
        ax1.set_ylabel("tempo " + ("(s)" if task == "tarefa_c" else "(us)"))
        ax1.grid(True)
        ax1.legend(loc='upper right')

        for th in sorted(sub["threads"].unique()):
            s = sub[sub["threads"] == th]
            ax2.plot(s["n"], s["kernel_mean"], marker="o",
                    label=f"Média - threads={th}")
            ax2.plot(s["n"], s["kernel_var"], marker="x", linestyle="--",
                    label=f"Variância - threads={th}")

        ax2.set_title("tempo kernel")
        ax2.set_xlabel("n")
        ax2.set_ylabel("tempo " + ("(s)" if task == "tarefa_c" else "(us)"))
        ax2.grid(True)
        ax2.legend(loc='upper right')
        plt.xticks([0, 1.7e6])

        fig.suptitle(f"{task} – Média e Variância", fontsize=14)

        fig.tight_layout(rect=[0, 0.03, 1, 0.95])

        os.makedirs("./resultados", exist_ok=True)
        filename = f"./resultados/{task}_total_vs_kernel.png"
        plt.savefig(filename, dpi=300)

        plt.close(fig)


if __name__ == "__main__":
    gera_grafico("results_C.csv")
    gera_grafico("results_D.csv")