import SceneKit
import UIKit

/// Soft HT SoftStackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOciBlooms(on: root)
        addOciStems(on: root)
        addOciLeaves(on: root)
        addOciBees(on: root)
        addOciDew(on: root)
        addOciGrass(on: root)
        addOciButterfly(on: root)
        addOciStone(on: root)
        addOciSoil(on: root)
        addOciCloth(on: root)
        addOciBase(on: root)
        addOciShadow(on: root)
        polishSoftStackMossCrestMaterials(on: root)
    }

    private static func addOciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOciStems(on root: SCNNode) {
        if root.childNode(withName: "htOciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOciBees(on root: SCNNode) {
        if root.childNode(withName: "htOciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOciDew(on root: SCNNode) {
        if root.childNode(withName: "htOciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOciGrass(on root: SCNNode) {
        if root.childNode(withName: "htOciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOciStone(on root: SCNNode) {
        if root.childNode(withName: "htOciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOciSoil(on root: SCNNode) {
        if root.childNode(withName: "htOciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOciCloth(on root: SCNNode) {
        if root.childNode(withName: "htOciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOciBase(on root: SCNNode) {
        if root.childNode(withName: "htOciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOciShadow(on root: SCNNode) {
        if root.childNode(withName: "htOciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
