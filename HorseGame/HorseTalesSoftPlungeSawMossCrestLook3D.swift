import SceneKit
import UIKit

/// Soft HT SoftPlungeSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlungeSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDMBlooms(on: root)
        addDDMStems(on: root)
        addDDMLeaves(on: root)
        addDDMBees(on: root)
        addDDMDew(on: root)
        addDDMGrass(on: root)
        addDDMButterfly(on: root)
        addDDMStone(on: root)
        addDDMSoil(on: root)
        addDDMCloth(on: root)
        addDDMBase(on: root)
        addDDMShadow(on: root)
        polishSoftPlungeSawMossCrestMaterials(on: root)
    }

    private static func addDDMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlungeSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDMStems(on root: SCNNode) {
        if root.childNode(withName: "htDDMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlungeSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlungeSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDMBees(on root: SCNNode) {
        if root.childNode(withName: "htDDMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlungeSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDMDew(on root: SCNNode) {
        if root.childNode(withName: "htDDMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlungeSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlungeSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlungeSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDMStone(on root: SCNNode) {
        if root.childNode(withName: "htDDMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlungeSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlungeSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlungeSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDMBase(on root: SCNNode) {
        if root.childNode(withName: "htDDMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlungeSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlungeSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlungeSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
