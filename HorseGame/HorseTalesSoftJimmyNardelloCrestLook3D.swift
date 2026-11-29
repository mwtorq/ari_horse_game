import SceneKit
import UIKit

/// Soft HT SoftJimmyNardelloCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJimmyNardelloCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJnrBlooms(on: root)
        addJnrStems(on: root)
        addJnrLeaves(on: root)
        addJnrBees(on: root)
        addJnrDew(on: root)
        addJnrGrass(on: root)
        addJnrButterfly(on: root)
        addJnrStone(on: root)
        addJnrSoil(on: root)
        addJnrCloth(on: root)
        addJnrBase(on: root)
        addJnrShadow(on: root)
        polishSoftJimmyNardelloCrestMaterials(on: root)
    }

    private static func addJnrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJnrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJimmyNardelloCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJnrStems(on root: SCNNode) {
        if root.childNode(withName: "htJnrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJimmyNardelloCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJnrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJnrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJimmyNardelloCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJnrBees(on root: SCNNode) {
        if root.childNode(withName: "htJnrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJimmyNardelloCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJnrDew(on root: SCNNode) {
        if root.childNode(withName: "htJnrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJimmyNardelloCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJnrGrass(on root: SCNNode) {
        if root.childNode(withName: "htJnrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJimmyNardelloCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJnrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJnrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJimmyNardelloCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJnrStone(on root: SCNNode) {
        if root.childNode(withName: "htJnrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJimmyNardelloCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJnrSoil(on root: SCNNode) {
        if root.childNode(withName: "htJnrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJimmyNardelloCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJnrCloth(on root: SCNNode) {
        if root.childNode(withName: "htJnrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJimmyNardelloCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJnrBase(on root: SCNNode) {
        if root.childNode(withName: "htJnrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJimmyNardelloCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJnrShadow(on root: SCNNode) {
        if root.childNode(withName: "htJnrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJnrShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJimmyNardelloCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJimmyNardelloCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
