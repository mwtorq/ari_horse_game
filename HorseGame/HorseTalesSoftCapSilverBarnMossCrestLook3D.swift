import SceneKit
import UIKit

/// Soft HT SoftCapSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWBBlooms(on: root)
        addJWBStems(on: root)
        addJWBLeaves(on: root)
        addJWBBees(on: root)
        addJWBDew(on: root)
        addJWBGrass(on: root)
        addJWBButterfly(on: root)
        addJWBStone(on: root)
        addJWBSoil(on: root)
        addJWBCloth(on: root)
        addJWBBase(on: root)
        addJWBShadow(on: root)
        polishSoftCapSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJWBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWBStems(on root: SCNNode) {
        if root.childNode(withName: "htJWBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWBBees(on root: SCNNode) {
        if root.childNode(withName: "htJWBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWBDew(on root: SCNNode) {
        if root.childNode(withName: "htJWBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWBStone(on root: SCNNode) {
        if root.childNode(withName: "htJWBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWBBase(on root: SCNNode) {
        if root.childNode(withName: "htJWBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
