import SceneKit
import UIKit

/// Soft HT SoftDiplomaLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNVBlooms(on: root)
        addJNVStems(on: root)
        addJNVLeaves(on: root)
        addJNVBees(on: root)
        addJNVDew(on: root)
        addJNVGrass(on: root)
        addJNVButterfly(on: root)
        addJNVStone(on: root)
        addJNVSoil(on: root)
        addJNVCloth(on: root)
        addJNVBase(on: root)
        addJNVShadow(on: root)
        polishSoftDiplomaLabelMossCrestMaterials(on: root)
    }

    private static func addJNVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNVStems(on root: SCNNode) {
        if root.childNode(withName: "htJNVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNVBees(on root: SCNNode) {
        if root.childNode(withName: "htJNVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNVDew(on root: SCNNode) {
        if root.childNode(withName: "htJNVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNVStone(on root: SCNNode) {
        if root.childNode(withName: "htJNVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNVBase(on root: SCNNode) {
        if root.childNode(withName: "htJNVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
