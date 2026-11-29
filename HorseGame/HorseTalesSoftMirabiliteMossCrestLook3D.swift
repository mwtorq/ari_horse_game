import SceneKit
import UIKit

/// Soft HT SoftMirabiliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMirabiliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRgyBlooms(on: root)
        addRgyStems(on: root)
        addRgyLeaves(on: root)
        addRgyBees(on: root)
        addRgyDew(on: root)
        addRgyGrass(on: root)
        addRgyButterfly(on: root)
        addRgyStone(on: root)
        addRgySoil(on: root)
        addRgyCloth(on: root)
        addRgyBase(on: root)
        addRgyShadow(on: root)
        polishSoftMirabiliteMossCrestMaterials(on: root)
    }

    private static func addRgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMirabiliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRgyStems(on root: SCNNode) {
        if root.childNode(withName: "htRgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMirabiliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMirabiliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRgyBees(on root: SCNNode) {
        if root.childNode(withName: "htRgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMirabiliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRgyDew(on root: SCNNode) {
        if root.childNode(withName: "htRgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMirabiliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htRgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMirabiliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMirabiliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRgyStone(on root: SCNNode) {
        if root.childNode(withName: "htRgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMirabiliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRgySoil(on root: SCNNode) {
        if root.childNode(withName: "htRgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgySoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMirabiliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htRgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMirabiliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRgyBase(on root: SCNNode) {
        if root.childNode(withName: "htRgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMirabiliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htRgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRgyShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMirabiliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMirabiliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
