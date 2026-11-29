import SceneKit
import UIKit

/// Soft HT SoftAlsikeCloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlsikeCloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAJBlooms(on: root)
        addAAJStems(on: root)
        addAAJLeaves(on: root)
        addAAJBees(on: root)
        addAAJDew(on: root)
        addAAJGrass(on: root)
        addAAJButterfly(on: root)
        addAAJStone(on: root)
        addAAJSoil(on: root)
        addAAJCloth(on: root)
        addAAJBase(on: root)
        addAAJShadow(on: root)
        polishSoftAlsikeCloverMossCrestMaterials(on: root)
    }

    private static func addAAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlsikeCloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAJStems(on root: SCNNode) {
        if root.childNode(withName: "htAAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlsikeCloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlsikeCloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAJBees(on root: SCNNode) {
        if root.childNode(withName: "htAAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlsikeCloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAJDew(on root: SCNNode) {
        if root.childNode(withName: "htAAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlsikeCloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlsikeCloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlsikeCloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAJStone(on root: SCNNode) {
        if root.childNode(withName: "htAAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlsikeCloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAlsikeCloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAlsikeCloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAJBase(on root: SCNNode) {
        if root.childNode(withName: "htAAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAlsikeCloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAlsikeCloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlsikeCloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
