import SceneKit
import UIKit

/// Soft HT SoftScarletTanagerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScarletTanagerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJJBlooms(on: root)
        addBJJStems(on: root)
        addBJJLeaves(on: root)
        addBJJBees(on: root)
        addBJJDew(on: root)
        addBJJGrass(on: root)
        addBJJButterfly(on: root)
        addBJJStone(on: root)
        addBJJSoil(on: root)
        addBJJCloth(on: root)
        addBJJBase(on: root)
        addBJJShadow(on: root)
        polishSoftScarletTanagerMossCrestMaterials(on: root)
    }

    private static func addBJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScarletTanagerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJJStems(on root: SCNNode) {
        if root.childNode(withName: "htBJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScarletTanagerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScarletTanagerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJJBees(on root: SCNNode) {
        if root.childNode(withName: "htBJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScarletTanagerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJJDew(on root: SCNNode) {
        if root.childNode(withName: "htBJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScarletTanagerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScarletTanagerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScarletTanagerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJJStone(on root: SCNNode) {
        if root.childNode(withName: "htBJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScarletTanagerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarletTanagerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarletTanagerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJJBase(on root: SCNNode) {
        if root.childNode(withName: "htBJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarletTanagerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarletTanagerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScarletTanagerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
