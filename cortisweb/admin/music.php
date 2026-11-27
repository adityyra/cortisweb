<?php
$pageTitle = "Albums & Tracks";
require_once __DIR__ . '/../db_connect.php';

// Fetch albums with tracks
$albums = [];
$resAlb = $conn->query("SELECT * FROM `albums` ORDER BY `release_date` DESC");
if ($resAlb) {
    while ($a = $resAlb->fetch_assoc()) {
        $albId = $a['id'];
        $tracks = [];
        $resTrk = $conn->query("SELECT * FROM `tracks` WHERE `album_id` = '{$albId}' ORDER BY `track_number` ASC");
        if ($resTrk) {
            while ($t = $resTrk->fetch_assoc()) {
                $tracks[] = $t;
            }
        }
        $a['tracks'] = $tracks;
        $albums[] = $a;
    }
}

include __DIR__ . '/includes/header.php';
?>

<!-- Content Wrapper -->
<div class="content-wrapper">
    <div class="content-header">
        <div class="container-fluid">
            <div class="row mb-2">
                <div class="col-sm-6">
                    <h1 class="m-0 font-weight-bold">Music Discography</h1>
                </div>
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <li class="breadcrumb-item"><a href="index.php">Dashboard</a></li>
                        <li class="breadcrumb-item active">Albums & Tracks</li>
                    </ol>
                </div>
            </div>
        </div>
    </div>

    <!-- Main content -->
    <section class="content">
        <div class="container-fluid">

            <div class="row">
                <?php foreach ($albums as $alb): ?>
                    <div class="col-lg-6">
                        <div class="card card-outline card-danger elevation-2">
                            <div class="card-header">
                                <h3 class="card-title font-weight-bold">
                                    <i class="fas fa-compact-disc mr-1 text-danger"></i> <?php echo htmlspecialchars($alb['title']); ?>
                                </h3>
                                <div class="card-tools">
                                    <span class="badge badge-light border">Released: <?php echo date("M d, Y", strtotime($alb['release_date'])); ?></span>
                                </div>
                            </div>
                            <div class="card-body">
                                <div class="row mb-3">
                                    <div class="col-4">
                                        <img src="../<?php echo htmlspecialchars($alb['cover_path']); ?>" alt="Cover" class="img-fluid rounded elevation-1">
                                    </div>
                                    <div class="col-8">
                                        <h5 class="font-weight-bold mb-1"><?php echo htmlspecialchars($alb['title']); ?></h5>
                                        <p class="text-muted text-sm mb-2">Album Code: <code><?php echo htmlspecialchars($alb['id']); ?></code></p>
                                        <p class="text-muted text-sm mb-0">Total Tracks: <strong><?php echo count($alb['tracks']); ?> Songs</strong></p>
                                    </div>
                                </div>

                                <table class="table table-sm table-striped">
                                    <thead>
                                        <tr>
                                            <th style="width: 40px;">#</th>
                                            <th>Song Title</th>
                                            <th style="width: 70px;">Duration</th>
                                            <th style="width: 80px;">Type</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach ($alb['tracks'] as $t): ?>
                                            <tr>
                                                <td class="font-weight-bold text-muted"><?php echo (int)$t['track_number']; ?></td>
                                                <td><strong><?php echo htmlspecialchars($t['title']); ?></strong></td>
                                                <td><small class="badge badge-light"><?php echo htmlspecialchars($t['duration']); ?></small></td>
                                                <td>
                                                    <?php if ($t['badge'] === 'Full'): ?>
                                                        <span class="badge badge-danger">Full</span>
                                                    <?php else: ?>
                                                        <span class="badge badge-success">Preview</span>
                                                    <?php endif; ?>
                                                </td>
                                            </tr>
                                        <?php endforeach; ?>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>

        </div>
    </section>
</div>

<?php include __DIR__ . '/includes/footer.php'; ?>
