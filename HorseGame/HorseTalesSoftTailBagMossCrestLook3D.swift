import SceneKit
import UIKit

/// Soft HT SoftTailBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTWBlooms(on: root)
        addBTWStems(on: root)
        addBTWLeaves(on: root)
        addBTWBees(on: root)
        addBTWDew(on: root)
        addBTWGrass(on: root)
        addBTWButterfly(on: root)
        addBTWStone(on: root)
        addBTWSoil(on: root)
        addBTWCloth(on: root)
        addBTWBase(on: root)
        addBTWShadow(on: root)
        polishSoftTailBagMossCrestMaterials(on: root)
    }

    private static func addBTWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTWStems(on root: SCNNode) {
        if root.childNode(withName: "htBTWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTWBees(on root: SCNNode) {
        if root.childNode(withName: "htBTWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTWDew(on root: SCNNode) {
        if root.childNode(withName: "htBTWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTWStone(on root: SCNNode) {
        if root.childNode(withName: "htBTWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTailBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTailBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTWBase(on root: SCNNode) {
        if root.childNode(withName: "htBTWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTailBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTailBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
