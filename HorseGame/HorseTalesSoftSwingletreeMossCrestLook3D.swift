import SceneKit
import UIKit

/// Soft HT SoftSwingletreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwingletreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXMBlooms(on: root)
        addBXMStems(on: root)
        addBXMLeaves(on: root)
        addBXMBees(on: root)
        addBXMDew(on: root)
        addBXMGrass(on: root)
        addBXMButterfly(on: root)
        addBXMStone(on: root)
        addBXMSoil(on: root)
        addBXMCloth(on: root)
        addBXMBase(on: root)
        addBXMShadow(on: root)
        polishSoftSwingletreeMossCrestMaterials(on: root)
    }

    private static func addBXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwingletreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXMStems(on root: SCNNode) {
        if root.childNode(withName: "htBXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwingletreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwingletreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXMBees(on root: SCNNode) {
        if root.childNode(withName: "htBXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwingletreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXMDew(on root: SCNNode) {
        if root.childNode(withName: "htBXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwingletreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwingletreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwingletreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXMStone(on root: SCNNode) {
        if root.childNode(withName: "htBXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwingletreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwingletreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwingletreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXMBase(on root: SCNNode) {
        if root.childNode(withName: "htBXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwingletreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwingletreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwingletreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
