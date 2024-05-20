<template>
  <div class="card-body">
    <div id="example2_wrapper" class="dataTables_wrapper dt-bootstrap4">
      <div class="row">
        <div class="col-sm-12 col-md-6"></div>
        <div class="col-sm-12 col-md-6"></div>
      </div>
      <div class="row">
        <div class="col-sm-12">
          <table id="example2" class="table table-bordered table-hover dataTable dtr-inline"
            aria-describedby="example2_info">
            <thead>
              <tr>
                <th class="sorting" tabindex="0" aria-controls="example2" rowspan="1" colspan="1"
                  aria-label="Rendering engine: activate to sort column ascending">Name</th>
                <th class="sorting" tabindex="0" aria-controls="example2" rowspan="1" colspan="1"
                  aria-label="Browser: activate to sort column ascending">Description</th>

              </tr>
            </thead>
            <tbody>

              <tr class="odd">
                <td class="dtr-control" tabindex="0">Webkit</td>
                <td>Safari 3.0</td>

              </tr>
              <tr class="even">
                <td class="dtr-control" tabindex="0">Webkit</td>
                <td>iPod Touch / iPhone</td>

              </tr>
            </tbody>
            <tfoot>
              <tr>
                <th rowspan="1" colspan="1">Name</th>
                <th rowspan="1" colspan="1">Description</th>

              </tr>
            </tfoot>
          </table>
        </div>
      </div>

    </div>
  </div>
</template>

<script>
export default {

}
</script>

<style></style>