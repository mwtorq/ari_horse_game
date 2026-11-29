import SceneKit
import UIKit

/// Soft HT SoftHorsemint accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorsemintLook3D {

    static func applyAll(on root: SCNNode) {
        addHmtBlooms(on: root)
        addHmtStems(on: root)
        addHmtLeaves(on: root)
        addHmtBees(on: root)
        addHmtDew(on: root)
        addHmtGrass(on: root)
        addHmtButterfly(on: root)
        addHmtStone(on: root)
        addHmtSoil(on: root)
        addHmtCloth(on: root)
        addHmtBase(on: root)
        addHmtShadow(on: root)
        polishSoftHorsemintMaterials(on: root)
    }

    private static func addHmtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorsemintBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmtStems(on root: SCNNode) {
        if root.childNode(withName: "htHmtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorsemintStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorsemintLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmtBees(on root: SCNNode) {
        if root.childNode(withName: "htHmtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorsemintBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmtDew(on root: SCNNode) {
        if root.childNode(withName: "htHmtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorsemintDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmtGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorsemintGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorsemintButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmtStone(on root: SCNNode) {
        if root.childNode(withName: "htHmtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorsemintStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmtSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmtCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmtBase(on root: SCNNode) {
        if root.childNode(withName: "htHmtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmtShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorsemintMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
