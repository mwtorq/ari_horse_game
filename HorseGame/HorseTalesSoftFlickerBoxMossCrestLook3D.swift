import SceneKit
import UIKit

/// Soft HT SoftFlickerBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlickerBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHJBlooms(on: root)
        addBHJStems(on: root)
        addBHJLeaves(on: root)
        addBHJBees(on: root)
        addBHJDew(on: root)
        addBHJGrass(on: root)
        addBHJButterfly(on: root)
        addBHJStone(on: root)
        addBHJSoil(on: root)
        addBHJCloth(on: root)
        addBHJBase(on: root)
        addBHJShadow(on: root)
        polishSoftFlickerBoxMossCrestMaterials(on: root)
    }

    private static func addBHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlickerBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHJStems(on root: SCNNode) {
        if root.childNode(withName: "htBHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlickerBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlickerBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHJBees(on root: SCNNode) {
        if root.childNode(withName: "htBHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlickerBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHJDew(on root: SCNNode) {
        if root.childNode(withName: "htBHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlickerBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlickerBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlickerBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHJStone(on root: SCNNode) {
        if root.childNode(withName: "htBHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlickerBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlickerBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlickerBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHJBase(on root: SCNNode) {
        if root.childNode(withName: "htBHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlickerBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlickerBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlickerBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
