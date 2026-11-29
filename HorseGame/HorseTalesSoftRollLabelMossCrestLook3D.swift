import SceneKit
import UIKit

/// Soft HT SoftRollLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSTBlooms(on: root)
        addJSTStems(on: root)
        addJSTLeaves(on: root)
        addJSTBees(on: root)
        addJSTDew(on: root)
        addJSTGrass(on: root)
        addJSTButterfly(on: root)
        addJSTStone(on: root)
        addJSTSoil(on: root)
        addJSTCloth(on: root)
        addJSTBase(on: root)
        addJSTShadow(on: root)
        polishSoftRollLabelMossCrestMaterials(on: root)
    }

    private static func addJSTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSTStems(on root: SCNNode) {
        if root.childNode(withName: "htJSTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSTBees(on root: SCNNode) {
        if root.childNode(withName: "htJSTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSTDew(on root: SCNNode) {
        if root.childNode(withName: "htJSTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSTStone(on root: SCNNode) {
        if root.childNode(withName: "htJSTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSTBase(on root: SCNNode) {
        if root.childNode(withName: "htJSTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
