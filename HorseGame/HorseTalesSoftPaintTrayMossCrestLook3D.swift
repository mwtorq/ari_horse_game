import SceneKit
import UIKit

/// Soft HT SoftPaintTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHJBlooms(on: root)
        addDHJStems(on: root)
        addDHJLeaves(on: root)
        addDHJBees(on: root)
        addDHJDew(on: root)
        addDHJGrass(on: root)
        addDHJButterfly(on: root)
        addDHJStone(on: root)
        addDHJSoil(on: root)
        addDHJCloth(on: root)
        addDHJBase(on: root)
        addDHJShadow(on: root)
        polishSoftPaintTrayMossCrestMaterials(on: root)
    }

    private static func addDHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHJStems(on root: SCNNode) {
        if root.childNode(withName: "htDHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHJBees(on root: SCNNode) {
        if root.childNode(withName: "htDHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHJDew(on root: SCNNode) {
        if root.childNode(withName: "htDHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHJStone(on root: SCNNode) {
        if root.childNode(withName: "htDHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHJBase(on root: SCNNode) {
        if root.childNode(withName: "htDHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
