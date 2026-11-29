import SceneKit
import UIKit

/// Soft HT SoftChanaDalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChanaDalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACZBlooms(on: root)
        addACZStems(on: root)
        addACZLeaves(on: root)
        addACZBees(on: root)
        addACZDew(on: root)
        addACZGrass(on: root)
        addACZButterfly(on: root)
        addACZStone(on: root)
        addACZSoil(on: root)
        addACZCloth(on: root)
        addACZBase(on: root)
        addACZShadow(on: root)
        polishSoftChanaDalMossCrestMaterials(on: root)
    }

    private static func addACZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChanaDalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACZStems(on root: SCNNode) {
        if root.childNode(withName: "htACZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChanaDalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChanaDalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACZBees(on root: SCNNode) {
        if root.childNode(withName: "htACZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChanaDalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACZDew(on root: SCNNode) {
        if root.childNode(withName: "htACZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChanaDalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACZGrass(on root: SCNNode) {
        if root.childNode(withName: "htACZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChanaDalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChanaDalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACZStone(on root: SCNNode) {
        if root.childNode(withName: "htACZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChanaDalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACZSoil(on root: SCNNode) {
        if root.childNode(withName: "htACZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChanaDalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACZCloth(on root: SCNNode) {
        if root.childNode(withName: "htACZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChanaDalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACZBase(on root: SCNNode) {
        if root.childNode(withName: "htACZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChanaDalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACZShadow(on root: SCNNode) {
        if root.childNode(withName: "htACZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChanaDalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChanaDalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
