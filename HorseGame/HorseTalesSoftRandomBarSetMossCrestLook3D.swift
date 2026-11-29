import SceneKit
import UIKit

/// Soft HT SoftRandomBarSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRandomBarSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXJBlooms(on: root)
        addBXJStems(on: root)
        addBXJLeaves(on: root)
        addBXJBees(on: root)
        addBXJDew(on: root)
        addBXJGrass(on: root)
        addBXJButterfly(on: root)
        addBXJStone(on: root)
        addBXJSoil(on: root)
        addBXJCloth(on: root)
        addBXJBase(on: root)
        addBXJShadow(on: root)
        polishSoftRandomBarSetMossCrestMaterials(on: root)
    }

    private static func addBXJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRandomBarSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXJStems(on root: SCNNode) {
        if root.childNode(withName: "htBXJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRandomBarSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRandomBarSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXJBees(on root: SCNNode) {
        if root.childNode(withName: "htBXJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRandomBarSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXJDew(on root: SCNNode) {
        if root.childNode(withName: "htBXJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRandomBarSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRandomBarSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRandomBarSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXJStone(on root: SCNNode) {
        if root.childNode(withName: "htBXJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRandomBarSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRandomBarSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRandomBarSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXJBase(on root: SCNNode) {
        if root.childNode(withName: "htBXJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRandomBarSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRandomBarSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRandomBarSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
