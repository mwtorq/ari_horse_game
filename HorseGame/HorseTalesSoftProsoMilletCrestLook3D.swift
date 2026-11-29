import SceneKit
import UIKit

/// Soft HT SoftProsoMilletCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftProsoMilletCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJhhBlooms(on: root)
        addJhhStems(on: root)
        addJhhLeaves(on: root)
        addJhhBees(on: root)
        addJhhDew(on: root)
        addJhhGrass(on: root)
        addJhhButterfly(on: root)
        addJhhStone(on: root)
        addJhhSoil(on: root)
        addJhhCloth(on: root)
        addJhhBase(on: root)
        addJhhShadow(on: root)
        polishSoftProsoMilletCrestMaterials(on: root)
    }

    private static func addJhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softProsoMilletCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJhhStems(on root: SCNNode) {
        if root.childNode(withName: "htJhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softProsoMilletCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softProsoMilletCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJhhBees(on root: SCNNode) {
        if root.childNode(withName: "htJhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softProsoMilletCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJhhDew(on root: SCNNode) {
        if root.childNode(withName: "htJhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softProsoMilletCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htJhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softProsoMilletCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softProsoMilletCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJhhStone(on root: SCNNode) {
        if root.childNode(withName: "htJhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softProsoMilletCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htJhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softProsoMilletCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htJhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softProsoMilletCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJhhBase(on root: SCNNode) {
        if root.childNode(withName: "htJhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softProsoMilletCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htJhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJhhShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softProsoMilletCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftProsoMilletCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
