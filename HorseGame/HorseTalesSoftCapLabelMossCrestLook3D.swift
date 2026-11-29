import SceneKit
import UIKit

/// Soft HT SoftCapLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWLBlooms(on: root)
        addJWLStems(on: root)
        addJWLLeaves(on: root)
        addJWLBees(on: root)
        addJWLDew(on: root)
        addJWLGrass(on: root)
        addJWLButterfly(on: root)
        addJWLStone(on: root)
        addJWLSoil(on: root)
        addJWLCloth(on: root)
        addJWLBase(on: root)
        addJWLShadow(on: root)
        polishSoftCapLabelMossCrestMaterials(on: root)
    }

    private static func addJWLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWLStems(on root: SCNNode) {
        if root.childNode(withName: "htJWLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWLBees(on root: SCNNode) {
        if root.childNode(withName: "htJWLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWLDew(on root: SCNNode) {
        if root.childNode(withName: "htJWLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWLStone(on root: SCNNode) {
        if root.childNode(withName: "htJWLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWLBase(on root: SCNNode) {
        if root.childNode(withName: "htJWLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
