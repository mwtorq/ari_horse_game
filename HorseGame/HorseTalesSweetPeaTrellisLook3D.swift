import SceneKit
import UIKit

/// Soft HT SweetPeaTrellis accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSweetPeaTrellisLook3D {

    static func applyAll(on root: SCNNode) {
        addPeaBlooms(on: root)
        addPeaStems(on: root)
        addPeaLeaves(on: root)
        addPeaBees(on: root)
        addPeaDew(on: root)
        addPeaGrass(on: root)
        addPeaButterfly(on: root)
        addPeaStone(on: root)
        addPeaSoil(on: root)
        addPeaCloth(on: root)
        addPeaBase(on: root)
        addPeaShadow(on: root)
        polishSweetPeaTrellisMaterials(on: root)
    }

    private static func addPeaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPeaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.sweetPeaTrellisBloom(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.2, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeaStems(on root: SCNNode) {
        if root.childNode(withName: "htPeaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let s = GeometryKit3D.sweetPeaTrellisStem(index: i)
            s.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.1, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPeaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPeaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.sweetPeaTrellisLeaf(index: i)
            l.position = SCNVector3(p.x + 0.85 + Float(i) * 0.12, 0.08, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPeaBees(on root: SCNNode) {
        if root.childNode(withName: "htPeaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.sweetPeaTrellisBee(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i) * 0.12, 0.35, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeaDew(on root: SCNNode) {
        if root.childNode(withName: "htPeaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.sweetPeaTrellisDew(index: i)
            d.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.08, 0.18, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPeaGrass(on root: SCNNode) {
        if root.childNode(withName: "htPeaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.sweetPeaTrellisGrass(index: i)
            g.position = SCNVector3(p.x + 0.8 + Float(i) * 0.1, 0.1, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPeaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPeaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.sweetPeaTrellisButterfly(index: i)
            b.position = SCNVector3(p.x + 1.05 + Float(i) * 0.2, 0.4, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeaStone(on root: SCNNode) {
        if root.childNode(withName: "htPeaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.sweetPeaTrellisStone(index: i)
            s.position = SCNVector3(p.x + 0.75 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPeaSoil(on root: SCNNode) {
        if root.childNode(withName: "htPeaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaSoil"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.sweetPeaTrellisSoil()
        s.position = SCNVector3(p.x + 1.05, 0.03, p.z + 0.55)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addPeaCloth(on root: SCNNode) {
        if root.childNode(withName: "htPeaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.sweetPeaTrellisCloth()
        c.position = SCNVector3(p.x + 1.05, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPeaBase(on root: SCNNode) {
        if root.childNode(withName: "htPeaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.sweetPeaTrellisBase()
        b.position = SCNVector3(p.x + 1.05, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPeaShadow(on root: SCNNode) {
        if root.childNode(withName: "htPeaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeaShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.sweetPeaTrellisShadow()
        sh.position = SCNVector3(p.x + 1.05, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSweetPeaTrellisMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
