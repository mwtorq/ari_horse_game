import SceneKit
import UIKit

/// Soft HT SoftRhodiolaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRhodiolaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRhpBlooms(on: root)
        addRhpStems(on: root)
        addRhpLeaves(on: root)
        addRhpBees(on: root)
        addRhpDew(on: root)
        addRhpGrass(on: root)
        addRhpButterfly(on: root)
        addRhpStone(on: root)
        addRhpSoil(on: root)
        addRhpCloth(on: root)
        addRhpBase(on: root)
        addRhpShadow(on: root)
        polishSoftRhodiolaCrestMaterials(on: root)
    }

    private static func addRhpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRhpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRhodiolaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhpStems(on root: SCNNode) {
        if root.childNode(withName: "htRhpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRhodiolaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRhpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRhpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRhodiolaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRhpBees(on root: SCNNode) {
        if root.childNode(withName: "htRhpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRhodiolaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhpDew(on root: SCNNode) {
        if root.childNode(withName: "htRhpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRhodiolaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRhpGrass(on root: SCNNode) {
        if root.childNode(withName: "htRhpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRhodiolaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRhpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRhpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRhodiolaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhpStone(on root: SCNNode) {
        if root.childNode(withName: "htRhpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRhodiolaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRhpSoil(on root: SCNNode) {
        if root.childNode(withName: "htRhpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRhodiolaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRhpCloth(on root: SCNNode) {
        if root.childNode(withName: "htRhpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRhodiolaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRhpBase(on root: SCNNode) {
        if root.childNode(withName: "htRhpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRhodiolaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRhpShadow(on root: SCNNode) {
        if root.childNode(withName: "htRhpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhpShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRhodiolaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRhodiolaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
