import SceneKit
import UIKit

/// Soft HT SoftCompostThermMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompostThermMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQJBlooms(on: root)
        addDQJStems(on: root)
        addDQJLeaves(on: root)
        addDQJBees(on: root)
        addDQJDew(on: root)
        addDQJGrass(on: root)
        addDQJButterfly(on: root)
        addDQJStone(on: root)
        addDQJSoil(on: root)
        addDQJCloth(on: root)
        addDQJBase(on: root)
        addDQJShadow(on: root)
        polishSoftCompostThermMossCrestMaterials(on: root)
    }

    private static func addDQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompostThermMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQJStems(on root: SCNNode) {
        if root.childNode(withName: "htDQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompostThermMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompostThermMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQJBees(on root: SCNNode) {
        if root.childNode(withName: "htDQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompostThermMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQJDew(on root: SCNNode) {
        if root.childNode(withName: "htDQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompostThermMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompostThermMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompostThermMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQJStone(on root: SCNNode) {
        if root.childNode(withName: "htDQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompostThermMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompostThermMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompostThermMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQJBase(on root: SCNNode) {
        if root.childNode(withName: "htDQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompostThermMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompostThermMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompostThermMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
