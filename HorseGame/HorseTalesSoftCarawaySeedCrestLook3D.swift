import SceneKit
import UIKit

/// Soft HT SoftCarawaySeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarawaySeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCwtBlooms(on: root)
        addCwtStems(on: root)
        addCwtLeaves(on: root)
        addCwtBees(on: root)
        addCwtDew(on: root)
        addCwtGrass(on: root)
        addCwtButterfly(on: root)
        addCwtStone(on: root)
        addCwtSoil(on: root)
        addCwtCloth(on: root)
        addCwtBase(on: root)
        addCwtShadow(on: root)
        polishSoftCarawaySeedCrestMaterials(on: root)
    }

    private static func addCwtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCwtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarawaySeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwtStems(on root: SCNNode) {
        if root.childNode(withName: "htCwtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarawaySeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCwtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarawaySeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCwtBees(on root: SCNNode) {
        if root.childNode(withName: "htCwtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarawaySeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwtDew(on root: SCNNode) {
        if root.childNode(withName: "htCwtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarawaySeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCwtGrass(on root: SCNNode) {
        if root.childNode(withName: "htCwtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarawaySeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCwtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCwtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarawaySeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwtStone(on root: SCNNode) {
        if root.childNode(withName: "htCwtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarawaySeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwtSoil(on root: SCNNode) {
        if root.childNode(withName: "htCwtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarawaySeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwtCloth(on root: SCNNode) {
        if root.childNode(withName: "htCwtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarawaySeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwtBase(on root: SCNNode) {
        if root.childNode(withName: "htCwtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarawaySeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwtShadow(on root: SCNNode) {
        if root.childNode(withName: "htCwtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwtShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarawaySeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarawaySeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
