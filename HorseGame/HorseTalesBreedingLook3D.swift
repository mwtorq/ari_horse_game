import SceneKit
import UIKit

/// Soft HT Juan breeding-barn accents — stall plaques, pedigree board, breeding paddock.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBreedingLook3D {

    static func applyAll(on root: SCNNode) {
        addBreedingStallPlaques(on: root)
        addPedigreeBoard(on: root)
        addBreedingPaddock(on: root)
        addFoalingStraw(on: root)
        addExamTable(on: root)
        addRecordShelf(on: root)
        addBreedingGate(on: root)
        addWaterBucketCorner(on: root)
        polishBreedingMaterials(on: root)
    }

    /// Soft water bucket in breeding paddock corner.
    private static func addWaterBucketCorner(on root: SCNNode) {
        if root.childNode(withName: "htBreedingBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBreedingBucket"
        let p = WorldCoords3D.place(.juanBreeding)
        let bucket = GeometryKit3D.ranchBucket()
        bucket.position = SCNVector3(p.x + 8.0, 0, p.z + 3.0)
        group.addChildNode(bucket)
        root.addChildNode(group)
    }

    // MARK: - Stall plaques

    /// Soft stall name plaques at Juan’s breeding barn.
    private static func addBreedingStallPlaques(on root: SCNNode) {
        if root.childNode(withName: "htBreedingPlaques", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBreedingPlaques"
        let p = WorldCoords3D.place(.juanBreeding)
        for i in 0..<5 {
            let plate = GeometryKit3D.stallNamePlate(index: i)
            plate.position = SCNVector3(p.x - 3.0 + Float(i) * 1.5, 1.4, p.z + 2.0)
            group.addChildNode(plate)
            let bay = GeometryKit3D.splitRailBay(width: 1.4)
            bay.position = SCNVector3(p.x - 3.0 + Float(i) * 1.5, 0, p.z + 1.2)
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }

    // MARK: - Pedigree board

    /// Soft pedigree / bloodline display board.
    private static func addPedigreeBoard(on root: SCNNode) {
        if root.childNode(withName: "htPedigreeBoard", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPedigreeBoard"
        let p = WorldCoords3D.place(.juanBreeding)
        let board = GeometryKit3D.pedigreeBoard()
        board.position = SCNVector3(p.x + 2.5, 1.6, p.z + 2.2)
        group.addChildNode(board)
        root.addChildNode(group)
    }

    // MARK: - Breeding paddock

    /// Soft small breeding paddock ring beside Juan’s barn.
    private static func addBreedingPaddock(on root: SCNNode) {
        if root.childNode(withName: "htBreedingPaddock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBreedingPaddock"
        let p = WorldCoords3D.place(.juanBreeding)
        let radius: Float = 5.5
        for i in 0..<8 {
            let a0 = Float(i) / 8 * .pi * 2
            let a1 = Float(i + 1) / 8 * .pi * 2
            let x0 = p.x + 6.0 + cos(a0) * radius
            let z0 = p.z + sin(a0) * radius
            let x1 = p.x + 6.0 + cos(a1) * radius
            let z1 = p.z + sin(a1) * radius
            let midX = (x0 + x1) * 0.5
            let midZ = (z0 + z1) * 0.5
            let len = hypot(x1 - x0, z1 - z0)
            let bay = GeometryKit3D.splitRailBay(width: CGFloat(len))
            bay.position = SCNVector3(midX, 0, midZ)
            bay.eulerAngles.y = atan2(x1 - x0, z1 - z0)
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }

    // MARK: - Foaling straw

    /// Soft straw bedding patches for foaling stall cue.
    private static func addFoalingStraw(on root: SCNNode) {
        if root.childNode(withName: "htFoalingStraw", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFoalingStraw"
        let p = WorldCoords3D.place(.juanBreeding)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.strawBedding
        mat.roughness.contents = NSNumber(value: 0.97)
        for i in 0..<4 {
            let patch = SCNNode(geometry: SCNPlane(width: 1.8, height: 1.5))
            patch.geometry?.firstMaterial = mat
            patch.eulerAngles.x = -.pi / 2
            patch.position = SCNVector3(p.x - 2.5 + Float(i) * 1.6, 0.03, p.z)
            patch.castsShadow = false
            group.addChildNode(patch)
        }
        root.addChildNode(group)
    }

    // MARK: - Exam table

    /// Soft exam / vet table accent.
    private static func addExamTable(on root: SCNNode) {
        if root.childNode(withName: "htExamTable", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htExamTable"
        let p = WorldCoords3D.place(.juanBreeding)
        let table = GeometryKit3D.examTable()
        table.position = SCNVector3(p.x - 4.0, 0, p.z - 1.5)
        group.addChildNode(table)
        root.addChildNode(group)
    }

    // MARK: - Record shelf

    /// Soft breeding-record shelf with binders.
    private static func addRecordShelf(on root: SCNNode) {
        if root.childNode(withName: "htRecordShelf", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRecordShelf"
        let p = WorldCoords3D.place(.juanBreeding)
        let shelf = GeometryKit3D.recordShelf()
        shelf.position = SCNVector3(p.x + 3.5, 1.2, p.z - 0.5)
        group.addChildNode(shelf)
        root.addChildNode(group)
    }

    // MARK: - Gate

    /// Soft breeding paddock gate.
    private static func addBreedingGate(on root: SCNNode) {
        if root.childNode(withName: "htBreedingGate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBreedingGate"
        let p = WorldCoords3D.place(.juanBreeding)
        let gate = GeometryKit3D.ranchGate(width: 2.6)
        gate.position = SCNVector3(p.x + 6.0, 0, p.z + 5.5)
        group.addChildNode(gate)
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishBreedingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("breeding") || name.contains("pedigree") || name.contains("foaling")
                || name.contains("exam") || name.contains("record") || name.contains("plaque") else { return }
            for mat in geo.materials {
                if name.contains("straw") || name.contains("foaling") {
                    mat.lightingModel = .lambert
                    mat.roughness.contents = NSNumber(value: 0.97)
                } else {
                    mat.roughness.contents = NSNumber(value: 0.8)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
            }
        }
    }
}
