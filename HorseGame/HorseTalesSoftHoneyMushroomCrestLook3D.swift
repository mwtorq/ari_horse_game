import SceneKit
import UIKit

/// Soft HT SoftHoneyMushroomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoneyMushroomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHoqBlooms(on: root)
        addHoqStems(on: root)
        addHoqLeaves(on: root)
        addHoqBees(on: root)
        addHoqDew(on: root)
        addHoqGrass(on: root)
        addHoqButterfly(on: root)
        addHoqStone(on: root)
        addHoqSoil(on: root)
        addHoqCloth(on: root)
        addHoqBase(on: root)
        addHoqShadow(on: root)
        polishSoftHoneyMushroomCrestMaterials(on: root)
    }

    private static func addHoqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHoqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoneyMushroomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHoqStems(on root: SCNNode) {
        if root.childNode(withName: "htHoqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoneyMushroomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHoqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHoqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoneyMushroomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHoqBees(on root: SCNNode) {
        if root.childNode(withName: "htHoqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoneyMushroomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHoqDew(on root: SCNNode) {
        if root.childNode(withName: "htHoqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoneyMushroomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHoqGrass(on root: SCNNode) {
        if root.childNode(withName: "htHoqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoneyMushroomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHoqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHoqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoneyMushroomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHoqStone(on root: SCNNode) {
        if root.childNode(withName: "htHoqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoneyMushroomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHoqSoil(on root: SCNNode) {
        if root.childNode(withName: "htHoqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneyMushroomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHoqCloth(on root: SCNNode) {
        if root.childNode(withName: "htHoqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneyMushroomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHoqBase(on root: SCNNode) {
        if root.childNode(withName: "htHoqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneyMushroomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHoqShadow(on root: SCNNode) {
        if root.childNode(withName: "htHoqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoneyMushroomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoneyMushroomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
