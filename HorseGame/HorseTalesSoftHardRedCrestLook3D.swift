import SceneKit
import UIKit

/// Soft HT SoftHardRedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardRedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHreBlooms(on: root)
        addHreStems(on: root)
        addHreLeaves(on: root)
        addHreBees(on: root)
        addHreDew(on: root)
        addHreGrass(on: root)
        addHreButterfly(on: root)
        addHreStone(on: root)
        addHreSoil(on: root)
        addHreCloth(on: root)
        addHreBase(on: root)
        addHreShadow(on: root)
        polishSoftHardRedCrestMaterials(on: root)
    }

    private static func addHreBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHreBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardRedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHreStems(on root: SCNNode) {
        if root.childNode(withName: "htHreStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardRedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHreLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHreLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardRedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHreBees(on root: SCNNode) {
        if root.childNode(withName: "htHreBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardRedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHreDew(on root: SCNNode) {
        if root.childNode(withName: "htHreDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardRedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHreGrass(on root: SCNNode) {
        if root.childNode(withName: "htHreGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardRedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHreButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHreButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardRedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHreStone(on root: SCNNode) {
        if root.childNode(withName: "htHreStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardRedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHreSoil(on root: SCNNode) {
        if root.childNode(withName: "htHreSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHardRedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHreCloth(on root: SCNNode) {
        if root.childNode(withName: "htHreCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHardRedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHreBase(on root: SCNNode) {
        if root.childNode(withName: "htHreBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHardRedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHreShadow(on root: SCNNode) {
        if root.childNode(withName: "htHreShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHreShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHardRedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardRedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
