import SceneKit
import UIKit

/// Soft HT SoftSweatWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweatWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTJBlooms(on: root)
        addBTJStems(on: root)
        addBTJLeaves(on: root)
        addBTJBees(on: root)
        addBTJDew(on: root)
        addBTJGrass(on: root)
        addBTJButterfly(on: root)
        addBTJStone(on: root)
        addBTJSoil(on: root)
        addBTJCloth(on: root)
        addBTJBase(on: root)
        addBTJShadow(on: root)
        polishSoftSweatWrapMossCrestMaterials(on: root)
    }

    private static func addBTJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweatWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTJStems(on root: SCNNode) {
        if root.childNode(withName: "htBTJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweatWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweatWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTJBees(on root: SCNNode) {
        if root.childNode(withName: "htBTJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweatWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTJDew(on root: SCNNode) {
        if root.childNode(withName: "htBTJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweatWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweatWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweatWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTJStone(on root: SCNNode) {
        if root.childNode(withName: "htBTJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweatWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSweatWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSweatWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTJBase(on root: SCNNode) {
        if root.childNode(withName: "htBTJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSweatWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSweatWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweatWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
