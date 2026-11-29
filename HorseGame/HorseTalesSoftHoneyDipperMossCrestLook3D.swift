import SceneKit
import UIKit

/// Soft HT SoftHoneyDipperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoneyDipperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLnaBlooms(on: root)
        addLnaStems(on: root)
        addLnaLeaves(on: root)
        addLnaBees(on: root)
        addLnaDew(on: root)
        addLnaGrass(on: root)
        addLnaButterfly(on: root)
        addLnaStone(on: root)
        addLnaSoil(on: root)
        addLnaCloth(on: root)
        addLnaBase(on: root)
        addLnaShadow(on: root)
        polishSoftHoneyDipperMossCrestMaterials(on: root)
    }

    private static func addLnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoneyDipperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnaStems(on root: SCNNode) {
        if root.childNode(withName: "htLnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoneyDipperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoneyDipperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLnaBees(on root: SCNNode) {
        if root.childNode(withName: "htLnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoneyDipperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnaDew(on root: SCNNode) {
        if root.childNode(withName: "htLnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoneyDipperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htLnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoneyDipperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoneyDipperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnaStone(on root: SCNNode) {
        if root.childNode(withName: "htLnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoneyDipperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htLnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoneyDipperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htLnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoneyDipperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnaBase(on root: SCNNode) {
        if root.childNode(withName: "htLnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoneyDipperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htLnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoneyDipperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoneyDipperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
