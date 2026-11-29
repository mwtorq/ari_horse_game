import SceneKit
import UIKit

/// Soft HT SoftSpringLambMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringLambMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGbjBlooms(on: root)
        addGbjStems(on: root)
        addGbjLeaves(on: root)
        addGbjBees(on: root)
        addGbjDew(on: root)
        addGbjGrass(on: root)
        addGbjButterfly(on: root)
        addGbjStone(on: root)
        addGbjSoil(on: root)
        addGbjCloth(on: root)
        addGbjBase(on: root)
        addGbjShadow(on: root)
        polishSoftSpringLambMossCrestMaterials(on: root)
    }

    private static func addGbjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGbjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringLambMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbjStems(on root: SCNNode) {
        if root.childNode(withName: "htGbjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringLambMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGbjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringLambMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGbjBees(on root: SCNNode) {
        if root.childNode(withName: "htGbjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringLambMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbjDew(on root: SCNNode) {
        if root.childNode(withName: "htGbjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringLambMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGbjGrass(on root: SCNNode) {
        if root.childNode(withName: "htGbjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringLambMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGbjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGbjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringLambMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbjStone(on root: SCNNode) {
        if root.childNode(withName: "htGbjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringLambMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbjSoil(on root: SCNNode) {
        if root.childNode(withName: "htGbjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpringLambMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbjCloth(on root: SCNNode) {
        if root.childNode(withName: "htGbjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpringLambMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbjBase(on root: SCNNode) {
        if root.childNode(withName: "htGbjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpringLambMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbjShadow(on root: SCNNode) {
        if root.childNode(withName: "htGbjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpringLambMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringLambMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
