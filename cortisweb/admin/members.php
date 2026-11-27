<?php
$pageTitle = "Band Members";
require_once __DIR__ . '/../db_connect.php';

$alertMsg = "";
$alertType = "";

// Handle Add/Edit Member
if (isset($_POST['action']) && $_POST['action'] === 'save_member') {
    $stageName = trim($_POST['stage_name'] ?? '');
    $role      = trim($_POST['role'] ?? '');
    $bio       = trim($_POST['bio'] ?? '');
    $photoPath = trim($_POST['photo_path'] ?? 'images/profile/JAMES.jpeg');

    if (!empty($stageName) && !empty($role) && !empty($bio)) {
        $stmt = $conn->prepare("INSERT INTO `members` (`stage_name`, `role`, `bio`, `photo_path`) VALUES (?, ?, ?, ?)");
        $stmt->bind_param("ssss", $stageName, $role, $bio, $photoPath);
        if ($stmt->execute()) {
            $alertMsg = "Member <strong>{$stageName}</strong> added successfully!";
            $alertType = "success";
        } else {
            $alertMsg = "Failed to add member: " . $conn->error;
            $alertType = "danger";
        }
        $stmt->close();
    }
}

// Fetch members
$members = [];
$res = $conn->query("SELECT * FROM `members` ORDER BY `id` ASC");
if ($res) {
    while ($r = $res->fetch_assoc()) {
        $members[] = $r;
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
                    <h1 class="m-0 font-weight-bold">CORTIS Band Members</h1>
                </div>
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <li class="breadcrumb-item"><a href="index.php">Dashboard</a></li>
                        <li class="breadcrumb-item active">Members</li>
                    </ol>
                </div>
            </div>
        </div>
    </div>

    <!-- Main content -->
    <section class="content">
        <div class="container-fluid">

            <?php if (!empty($alertMsg)): ?>
                <div class="alert alert-<?php echo $alertType; ?> alert-dismissible fade show" role="alert">
                    <i class="fas fa-info-circle mr-1"></i> <?php echo $alertMsg; ?>
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
            <?php endif; ?>

            <div class="row">
                <?php foreach ($members as $m): ?>
                    <div class="col-md-4 col-sm-6">
                        <div class="card card-widget widget-user elevation-2">
                            <div class="widget-user-header bg-dark" style="background: linear-gradient(135deg, #1f2937, #111827);">
                                <h3 class="widget-user-username font-weight-bold"><?php echo htmlspecialchars($m['stage_name']); ?></h3>
                                <h5 class="widget-user-desc text-danger font-weight-bold"><?php echo htmlspecialchars($m['role']); ?></h5>
                            </div>
                            <div class="widget-user-image">
                                <img class="img-circle elevation-2" src="../<?php echo htmlspecialchars($m['photo_path']); ?>" alt="<?php echo htmlspecialchars($m['stage_name']); ?>" style="width: 90px; height: 90px; object-fit: cover;">
                            </div>
                            <div class="card-body pt-5">
                                <p class="text-muted text-sm text-center mt-2 mb-0" style="min-height: 70px;">
                                    "<?php echo htmlspecialchars($m['bio']); ?>"
                                </p>
                            </div>
                            <div class="card-footer bg-light p-2 text-center text-xs text-muted">
                                Path: <code><?php echo htmlspecialchars($m['photo_path']); ?></code>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>

        </div>
    </section>
</div>

<?php include __DIR__ . '/includes/footer.php'; ?>
