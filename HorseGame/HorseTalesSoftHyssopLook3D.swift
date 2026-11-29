import SceneKit
import UIKit

/// Soft HT SoftHyssop accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHyssopLook3D {

    static func applyAll(on root: SCNNode) {
        addHspBlooms(on: root)
        addHspStems(on: root)
        addHspLeaves(on: root)
        addHspBees(on: root)
        addHspDew(on: root)
        addHspGrass(on: root)
        addHspButterfly(on: root)
        addHspStone(on: root)
        addHspSoil(on: root)
        addHspCloth(on: root)
        addHspBase(on: root)
        addHspShadow(on: root)
        polishSoftHyssopMaterials(on: root)
    }

    private static func addHspBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHspBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHyssopBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHspStems(on root: SCNNode) {
        if root.childNode(withName: "htHspStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHyssopStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHspLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHspLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHyssopLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHspBees(on root: SCNNode) {
        if root.childNode(withName: "htHspBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHyssopBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHspDew(on root: SCNNode) {
        if root.childNode(withName: "htHspDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHyssopDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHspGrass(on root: SCNNode) {
        if root.childNode(withName: "htHspGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHyssopGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHspButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHspButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHyssopButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHspStone(on root: SCNNode) {
        if root.childNode(withName: "htHspStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHyssopStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHspSoil(on root: SCNNode) {
        if root.childNode(withName: "htHspSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHspCloth(on root: SCNNode) {
        if root.childNode(withName: "htHspCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHspBase(on root: SCNNode) {
        if root.childNode(withName: "htHspBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHspShadow(on root: SCNNode) {
        if root.childNode(withName: "htHspShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHspShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHyssopMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
