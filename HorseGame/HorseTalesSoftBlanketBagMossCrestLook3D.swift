import SceneKit
import UIKit

/// Soft HT SoftBlanketBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQZBlooms(on: root)
        addHQZStems(on: root)
        addHQZLeaves(on: root)
        addHQZBees(on: root)
        addHQZDew(on: root)
        addHQZGrass(on: root)
        addHQZButterfly(on: root)
        addHQZStone(on: root)
        addHQZSoil(on: root)
        addHQZCloth(on: root)
        addHQZBase(on: root)
        addHQZShadow(on: root)
        polishSoftBlanketBagMossCrestMaterials(on: root)
    }

    private static func addHQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQZStems(on root: SCNNode) {
        if root.childNode(withName: "htHQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQZBees(on root: SCNNode) {
        if root.childNode(withName: "htHQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQZDew(on root: SCNNode) {
        if root.childNode(withName: "htHQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQZStone(on root: SCNNode) {
        if root.childNode(withName: "htHQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQZBase(on root: SCNNode) {
        if root.childNode(withName: "htHQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
