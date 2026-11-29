import SceneKit
import UIKit

/// Soft HT SoftSpoolLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBJBlooms(on: root)
        addKBJStems(on: root)
        addKBJLeaves(on: root)
        addKBJBees(on: root)
        addKBJDew(on: root)
        addKBJGrass(on: root)
        addKBJButterfly(on: root)
        addKBJStone(on: root)
        addKBJSoil(on: root)
        addKBJCloth(on: root)
        addKBJBase(on: root)
        addKBJShadow(on: root)
        polishSoftSpoolLabelMossCrestMaterials(on: root)
    }

    private static func addKBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBJStems(on root: SCNNode) {
        if root.childNode(withName: "htKBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBJBees(on root: SCNNode) {
        if root.childNode(withName: "htKBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBJDew(on root: SCNNode) {
        if root.childNode(withName: "htKBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBJStone(on root: SCNNode) {
        if root.childNode(withName: "htKBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBJBase(on root: SCNNode) {
        if root.childNode(withName: "htKBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
