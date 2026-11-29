import SceneKit
import UIKit

/// Soft HT SoftAfricanOwlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAfricanOwlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPZBlooms(on: root)
        addBPZStems(on: root)
        addBPZLeaves(on: root)
        addBPZBees(on: root)
        addBPZDew(on: root)
        addBPZGrass(on: root)
        addBPZButterfly(on: root)
        addBPZStone(on: root)
        addBPZSoil(on: root)
        addBPZCloth(on: root)
        addBPZBase(on: root)
        addBPZShadow(on: root)
        polishSoftAfricanOwlMossCrestMaterials(on: root)
    }

    private static func addBPZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAfricanOwlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPZStems(on root: SCNNode) {
        if root.childNode(withName: "htBPZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAfricanOwlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAfricanOwlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPZBees(on root: SCNNode) {
        if root.childNode(withName: "htBPZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAfricanOwlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPZDew(on root: SCNNode) {
        if root.childNode(withName: "htBPZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAfricanOwlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAfricanOwlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAfricanOwlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPZStone(on root: SCNNode) {
        if root.childNode(withName: "htBPZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAfricanOwlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAfricanOwlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAfricanOwlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPZBase(on root: SCNNode) {
        if root.childNode(withName: "htBPZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAfricanOwlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAfricanOwlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAfricanOwlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
