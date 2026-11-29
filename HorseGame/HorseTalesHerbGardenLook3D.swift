import SceneKit
import UIKit

/// Soft HT herbgarden accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHerbGardenLook3D {

    static func applyAll(on root: SCNNode) {
        addBeds(on: root)
        addLabels(on: root)
        addThyme(on: root)
        addBasil(on: root)
        addRosemary(on: root)
        addLavender(on: root)
        addDryingRack(on: root)
        addMortar(on: root)
        addWaterCan(on: root)
        addCutBoard(on: root)
        addJars(on: root)
        addPath(on: root)
        polishHerbGardenMaterials(on: root)
    }

    private static func addBeds(on root: SCNNode) {
        if root.childNode(withName: "htHerbBeds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHerbBeds"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let bed = GeometryKit3D.herbGardenBed(index: i)
            bed.position = SCNVector3(p.x + 2.0 + Float(i % 2) * 1.5, 0, p.z + 1.5 + Float(i / 2) * 1.2)
            group.addChildNode(bed)
        }
        root.addChildNode(group)
    }

    private static func addLabels(on root: SCNNode) {
        if root.childNode(withName: "htHerbLabels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHerbLabels"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let lab = GeometryKit3D.herbLabelStake(index: i)
            lab.position = SCNVector3(p.x + 2.2 + Float(i % 2) * 1.5, 0, p.z + 1.3 + Float(i / 2) * 1.2)
            group.addChildNode(lab)
        }
        root.addChildNode(group)
    }

    private static func addThyme(on root: SCNNode) {
        if root.childNode(withName: "htThymeClump", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htThymeClump"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.herbThymeClump()
        t.position = SCNVector3(p.x + 2.3, 0, p.z + 1.7)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addBasil(on root: SCNNode) {
        if root.childNode(withName: "htBasilClump", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBasilClump"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.herbBasilClump()
        b.position = SCNVector3(p.x + 3.7, 0, p.z + 1.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addRosemary(on root: SCNNode) {
        if root.childNode(withName: "htRosemary", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRosemary"
        let p = WorldCoords3D.place(.frankGarden)
        let r = GeometryKit3D.herbRosemaryBush()
        r.position = SCNVector3(p.x + 2.3, 0, p.z + 2.8)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addLavender(on root: SCNNode) {
        if root.childNode(withName: "htLavender", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLavender"
        let p = WorldCoords3D.place(.frankGarden)
        let l = GeometryKit3D.herbLavenderRow()
        l.position = SCNVector3(p.x + 3.7, 0, p.z + 2.8)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addDryingRack(on root: SCNNode) {
        if root.childNode(withName: "htHerbDry", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHerbDry"
        let p = WorldCoords3D.place(.frankGarden)
        let rack = GeometryKit3D.herbDryingRack()
        rack.position = SCNVector3(p.x + 4.5, 0, p.z + 2.0)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    private static func addMortar(on root: SCNNode) {
        if root.childNode(withName: "htHerbMortar", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHerbMortar"
        let p = WorldCoords3D.place(.frankGarden)
        let m = GeometryKit3D.herbMortarPestle()
        m.position = SCNVector3(p.x + 1.5, 0, p.z + 2.2)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addWaterCan(on root: SCNNode) {
        if root.childNode(withName: "htHerbCan", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHerbCan"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.flowerWateringCan(index: 0)
        c.position = SCNVector3(p.x + 1.8, 0, p.z + 3.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCutBoard(on root: SCNNode) {
        if root.childNode(withName: "htHerbBoard", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHerbBoard"
        let p = WorldCoords3D.place(.frankGarden)
        let board = GeometryKit3D.herbCuttingBoard()
        board.position = SCNVector3(p.x + 1.5, 0.05, p.z + 1.8)
        group.addChildNode(board)
        root.addChildNode(group)
    }

    private static func addJars(on root: SCNNode) {
        if root.childNode(withName: "htHerbJars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHerbJars"
        let p = WorldCoords3D.place(.frankGarden)
        let jars = GeometryKit3D.herbJarShelf()
        jars.position = SCNVector3(p.x + 4.5, 1.0, p.z + 2.5)
        group.addChildNode(jars)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htHerbPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHerbPath"
        let p = WorldCoords3D.place(.frankGarden)
        let path = GeometryKit3D.herbGardenPath()
        path.position = SCNVector3(p.x + 2.9, 0.02, p.z + 2.2)
        group.addChildNode(path)
        root.addChildNode(group)
    }

    private static func polishHerbGardenMaterials(on root: SCNNode) {
        let names = [
            "htHerbBeds", "htHerbLabels", "htThymeClump", "htBasilClump",
            "htRosemary", "htLavender", "htHerbDry", "htHerbMortar",
            "htHerbCan", "htHerbBoard", "htHerbJars", "htHerbPath",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.88)
                    mat.metalness.contents = NSNumber(value: 0.05)
                }
            }
        }
    }
}
