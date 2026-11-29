import SceneKit
import UIKit

/// Soft HT SoftBootSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFJBlooms(on: root)
        addIFJStems(on: root)
        addIFJLeaves(on: root)
        addIFJBees(on: root)
        addIFJDew(on: root)
        addIFJGrass(on: root)
        addIFJButterfly(on: root)
        addIFJStone(on: root)
        addIFJSoil(on: root)
        addIFJCloth(on: root)
        addIFJBase(on: root)
        addIFJShadow(on: root)
        polishSoftBootSpongeMossCrestMaterials(on: root)
    }

    private static func addIFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFJStems(on root: SCNNode) {
        if root.childNode(withName: "htIFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFJBees(on root: SCNNode) {
        if root.childNode(withName: "htIFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFJDew(on root: SCNNode) {
        if root.childNode(withName: "htIFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFJStone(on root: SCNNode) {
        if root.childNode(withName: "htIFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFJBase(on root: SCNNode) {
        if root.childNode(withName: "htIFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
