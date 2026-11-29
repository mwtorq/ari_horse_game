import SceneKit
import UIKit

/// Soft HT SoftCoreLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXRBlooms(on: root)
        addJXRStems(on: root)
        addJXRLeaves(on: root)
        addJXRBees(on: root)
        addJXRDew(on: root)
        addJXRGrass(on: root)
        addJXRButterfly(on: root)
        addJXRStone(on: root)
        addJXRSoil(on: root)
        addJXRCloth(on: root)
        addJXRBase(on: root)
        addJXRShadow(on: root)
        polishSoftCoreLabelMossCrestMaterials(on: root)
    }

    private static func addJXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXRStems(on root: SCNNode) {
        if root.childNode(withName: "htJXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXRBees(on root: SCNNode) {
        if root.childNode(withName: "htJXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXRDew(on root: SCNNode) {
        if root.childNode(withName: "htJXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXRStone(on root: SCNNode) {
        if root.childNode(withName: "htJXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXRBase(on root: SCNNode) {
        if root.childNode(withName: "htJXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
