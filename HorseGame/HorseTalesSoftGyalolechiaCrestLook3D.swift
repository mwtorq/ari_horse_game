import SceneKit
import UIKit

/// Soft HT SoftGyalolechiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGyalolechiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBgwBlooms(on: root)
        addBgwStems(on: root)
        addBgwLeaves(on: root)
        addBgwBees(on: root)
        addBgwDew(on: root)
        addBgwGrass(on: root)
        addBgwButterfly(on: root)
        addBgwStone(on: root)
        addBgwSoil(on: root)
        addBgwCloth(on: root)
        addBgwBase(on: root)
        addBgwShadow(on: root)
        polishSoftGyalolechiaCrestMaterials(on: root)
    }

    private static func addBgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGyalolechiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBgwStems(on root: SCNNode) {
        if root.childNode(withName: "htBgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGyalolechiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGyalolechiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBgwBees(on root: SCNNode) {
        if root.childNode(withName: "htBgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGyalolechiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBgwDew(on root: SCNNode) {
        if root.childNode(withName: "htBgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGyalolechiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htBgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGyalolechiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGyalolechiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBgwStone(on root: SCNNode) {
        if root.childNode(withName: "htBgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGyalolechiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htBgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGyalolechiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htBgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGyalolechiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBgwBase(on root: SCNNode) {
        if root.childNode(withName: "htBgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGyalolechiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htBgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBgwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGyalolechiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGyalolechiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
