import SceneKit
import UIKit

/// Soft HT GardenPlanter accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGardenPlanterLook3D {

    static func applyAll(on root: SCNNode) {
        addPlanterBox(on: root)
        addPlanterSoil(on: root)
        addPlanterFlowers(on: root)
        addPlanterStems(on: root)
        addPlanterLeaves(on: root)
        addPlanterLabel(on: root)
        addPlanterCan(on: root)
        addPlanterTrowel(on: root)
        addPlanterMulch(on: root)
        addPlanterBee(on: root)
        addPlanterBase(on: root)
        addPlanterShadow(on: root)
        polishGardenPlanterMaterials(on: root)
    }

    private static func addPlanterBox(on root: SCNNode) {
        if root.childNode(withName: "htPlanterBox", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterBox"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.gardenPlanterBox()
        b.position = SCNVector3(p.x - 1.2, 0.22, p.z - 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPlanterSoil(on root: SCNNode) {
        if root.childNode(withName: "htPlanterSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.gardenPlanterSoil()
        s.position = SCNVector3(p.x - 1.2, 0.42, p.z - 1.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPlanterFlowers(on root: SCNNode) {
        if root.childNode(withName: "htPlanterFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterFlowers"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<6 {
            let f = GeometryKit3D.gardenPlanterFlower(index: i)
            f.position = SCNVector3(p.x - 1.55 + Float(i) * 0.14, 0.6, p.z - 1.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPlanterStems(on root: SCNNode) {
        if root.childNode(withName: "htPlanterStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<6 {
            let s = GeometryKit3D.gardenPlanterStem(index: i)
            s.position = SCNVector3(p.x - 1.55 + Float(i) * 0.14, 0.5, p.z - 1.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPlanterLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPlanterLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let l = GeometryKit3D.gardenPlanterLeaf(index: i)
            l.position = SCNVector3(p.x - 1.5 + Float(i) * 0.2, 0.48, p.z - 0.95)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addPlanterLabel(on root: SCNNode) {
        if root.childNode(withName: "htPlanterLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterLabel"
        let p = WorldCoords3D.place(.frankGarden)
        let lab = GeometryKit3D.gardenPlanterLabel()
        lab.position = SCNVector3(p.x - 0.7, 0.35, p.z - 1.0)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addPlanterCan(on root: SCNNode) {
        if root.childNode(withName: "htPlanterCan", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterCan"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.gardenPlanterWaterCan()
        c.position = SCNVector3(p.x - 0.5, 0.12, p.z - 0.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPlanterTrowel(on root: SCNNode) {
        if root.childNode(withName: "htPlanterTrowel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterTrowel"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.gardenPlanterTrowel()
        t.position = SCNVector3(p.x - 1.7, 0.15, p.z - 0.85)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addPlanterMulch(on root: SCNNode) {
        if root.childNode(withName: "htPlanterMulch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterMulch"
        let p = WorldCoords3D.place(.frankGarden)
        let m = GeometryKit3D.gardenPlanterMulch()
        m.position = SCNVector3(p.x - 1.7, 0.05, p.z - 1.15)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addPlanterBee(on root: SCNNode) {
        if root.childNode(withName: "htPlanterBee", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterBee"
        let p = WorldCoords3D.place(.frankGarden)
        let bee = GeometryKit3D.gardenPlanterBee()
        bee.position = SCNVector3(p.x - 1.2, 0.75, p.z - 0.9)
        group.addChildNode(bee)
        root.addChildNode(group)
    }

    private static func addPlanterBase(on root: SCNNode) {
        if root.childNode(withName: "htPlanterBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.gardenPlanterBase()
        b.position = SCNVector3(p.x - 1.2, 0.01, p.z - 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPlanterShadow(on root: SCNNode) {
        if root.childNode(withName: "htPlanterShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlanterShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.gardenPlanterShadow()
        sh.position = SCNVector3(p.x - 1.2, 0.005, p.z - 1.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishGardenPlanterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
