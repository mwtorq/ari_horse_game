import SceneKit
import UIKit

/// Soft HT SoftOrchardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrchardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHbjBlooms(on: root)
        addHbjStems(on: root)
        addHbjLeaves(on: root)
        addHbjBees(on: root)
        addHbjDew(on: root)
        addHbjGrass(on: root)
        addHbjButterfly(on: root)
        addHbjStone(on: root)
        addHbjSoil(on: root)
        addHbjCloth(on: root)
        addHbjBase(on: root)
        addHbjShadow(on: root)
        polishSoftOrchardMossCrestMaterials(on: root)
    }

    private static func addHbjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHbjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrchardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbjStems(on root: SCNNode) {
        if root.childNode(withName: "htHbjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrchardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHbjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrchardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHbjBees(on root: SCNNode) {
        if root.childNode(withName: "htHbjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrchardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbjDew(on root: SCNNode) {
        if root.childNode(withName: "htHbjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrchardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHbjGrass(on root: SCNNode) {
        if root.childNode(withName: "htHbjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrchardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHbjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHbjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrchardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbjStone(on root: SCNNode) {
        if root.childNode(withName: "htHbjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrchardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbjSoil(on root: SCNNode) {
        if root.childNode(withName: "htHbjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOrchardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbjCloth(on root: SCNNode) {
        if root.childNode(withName: "htHbjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOrchardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbjBase(on root: SCNNode) {
        if root.childNode(withName: "htHbjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOrchardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbjShadow(on root: SCNNode) {
        if root.childNode(withName: "htHbjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOrchardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrchardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
