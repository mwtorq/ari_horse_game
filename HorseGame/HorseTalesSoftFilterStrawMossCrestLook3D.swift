import SceneKit
import UIKit

/// Soft HT SoftFilterStrawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFilterStrawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXqiBlooms(on: root)
        addXqiStems(on: root)
        addXqiLeaves(on: root)
        addXqiBees(on: root)
        addXqiDew(on: root)
        addXqiGrass(on: root)
        addXqiButterfly(on: root)
        addXqiStone(on: root)
        addXqiSoil(on: root)
        addXqiCloth(on: root)
        addXqiBase(on: root)
        addXqiShadow(on: root)
        polishSoftFilterStrawMossCrestMaterials(on: root)
    }

    private static func addXqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFilterStrawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXqiStems(on root: SCNNode) {
        if root.childNode(withName: "htXqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFilterStrawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFilterStrawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXqiBees(on root: SCNNode) {
        if root.childNode(withName: "htXqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFilterStrawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXqiDew(on root: SCNNode) {
        if root.childNode(withName: "htXqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFilterStrawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFilterStrawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFilterStrawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXqiStone(on root: SCNNode) {
        if root.childNode(withName: "htXqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFilterStrawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFilterStrawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFilterStrawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXqiBase(on root: SCNNode) {
        if root.childNode(withName: "htXqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFilterStrawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFilterStrawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFilterStrawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
