import SceneKit
import UIKit

/// Soft HT SoftSkilletRestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkilletRestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXJBlooms(on: root)
        addDXJStems(on: root)
        addDXJLeaves(on: root)
        addDXJBees(on: root)
        addDXJDew(on: root)
        addDXJGrass(on: root)
        addDXJButterfly(on: root)
        addDXJStone(on: root)
        addDXJSoil(on: root)
        addDXJCloth(on: root)
        addDXJBase(on: root)
        addDXJShadow(on: root)
        polishSoftSkilletRestMossCrestMaterials(on: root)
    }

    private static func addDXJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkilletRestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXJStems(on root: SCNNode) {
        if root.childNode(withName: "htDXJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkilletRestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkilletRestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXJBees(on root: SCNNode) {
        if root.childNode(withName: "htDXJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkilletRestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXJDew(on root: SCNNode) {
        if root.childNode(withName: "htDXJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkilletRestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkilletRestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkilletRestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXJStone(on root: SCNNode) {
        if root.childNode(withName: "htDXJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkilletRestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkilletRestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkilletRestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXJBase(on root: SCNNode) {
        if root.childNode(withName: "htDXJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkilletRestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkilletRestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkilletRestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
