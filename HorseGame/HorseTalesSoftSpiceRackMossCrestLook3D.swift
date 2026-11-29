import SceneKit
import UIKit

/// Soft HT SoftSpiceRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpiceRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUJBlooms(on: root)
        addDUJStems(on: root)
        addDUJLeaves(on: root)
        addDUJBees(on: root)
        addDUJDew(on: root)
        addDUJGrass(on: root)
        addDUJButterfly(on: root)
        addDUJStone(on: root)
        addDUJSoil(on: root)
        addDUJCloth(on: root)
        addDUJBase(on: root)
        addDUJShadow(on: root)
        polishSoftSpiceRackMossCrestMaterials(on: root)
    }

    private static func addDUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpiceRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUJStems(on root: SCNNode) {
        if root.childNode(withName: "htDUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpiceRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpiceRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUJBees(on root: SCNNode) {
        if root.childNode(withName: "htDUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpiceRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUJDew(on root: SCNNode) {
        if root.childNode(withName: "htDUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpiceRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpiceRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpiceRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUJStone(on root: SCNNode) {
        if root.childNode(withName: "htDUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpiceRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpiceRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpiceRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUJBase(on root: SCNNode) {
        if root.childNode(withName: "htDUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpiceRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpiceRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpiceRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
