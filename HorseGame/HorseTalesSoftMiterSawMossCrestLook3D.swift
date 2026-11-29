import SceneKit
import UIKit

/// Soft HT SoftMiterSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMiterSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDJBlooms(on: root)
        addDDJStems(on: root)
        addDDJLeaves(on: root)
        addDDJBees(on: root)
        addDDJDew(on: root)
        addDDJGrass(on: root)
        addDDJButterfly(on: root)
        addDDJStone(on: root)
        addDDJSoil(on: root)
        addDDJCloth(on: root)
        addDDJBase(on: root)
        addDDJShadow(on: root)
        polishSoftMiterSawMossCrestMaterials(on: root)
    }

    private static func addDDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMiterSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDJStems(on root: SCNNode) {
        if root.childNode(withName: "htDDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMiterSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMiterSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDJBees(on root: SCNNode) {
        if root.childNode(withName: "htDDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMiterSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDJDew(on root: SCNNode) {
        if root.childNode(withName: "htDDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMiterSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMiterSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMiterSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDJStone(on root: SCNNode) {
        if root.childNode(withName: "htDDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMiterSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMiterSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMiterSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDJBase(on root: SCNNode) {
        if root.childNode(withName: "htDDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMiterSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMiterSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMiterSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
