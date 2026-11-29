import SceneKit
import UIKit

/// Soft HT SoftWorkClampLeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWorkClampLeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIJBlooms(on: root)
        addEIJStems(on: root)
        addEIJLeaves(on: root)
        addEIJBees(on: root)
        addEIJDew(on: root)
        addEIJGrass(on: root)
        addEIJButterfly(on: root)
        addEIJStone(on: root)
        addEIJSoil(on: root)
        addEIJCloth(on: root)
        addEIJBase(on: root)
        addEIJShadow(on: root)
        polishSoftWorkClampLeadMossCrestMaterials(on: root)
    }

    private static func addEIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWorkClampLeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIJStems(on root: SCNNode) {
        if root.childNode(withName: "htEIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWorkClampLeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWorkClampLeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIJBees(on root: SCNNode) {
        if root.childNode(withName: "htEIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWorkClampLeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIJDew(on root: SCNNode) {
        if root.childNode(withName: "htEIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWorkClampLeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWorkClampLeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWorkClampLeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIJStone(on root: SCNNode) {
        if root.childNode(withName: "htEIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWorkClampLeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWorkClampLeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWorkClampLeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIJBase(on root: SCNNode) {
        if root.childNode(withName: "htEIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWorkClampLeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWorkClampLeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWorkClampLeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
