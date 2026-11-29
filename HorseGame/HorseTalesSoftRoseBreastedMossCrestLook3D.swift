import SceneKit
import UIKit

/// Soft HT SoftRoseBreastedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoseBreastedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJMBlooms(on: root)
        addBJMStems(on: root)
        addBJMLeaves(on: root)
        addBJMBees(on: root)
        addBJMDew(on: root)
        addBJMGrass(on: root)
        addBJMButterfly(on: root)
        addBJMStone(on: root)
        addBJMSoil(on: root)
        addBJMCloth(on: root)
        addBJMBase(on: root)
        addBJMShadow(on: root)
        polishSoftRoseBreastedMossCrestMaterials(on: root)
    }

    private static func addBJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoseBreastedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJMStems(on root: SCNNode) {
        if root.childNode(withName: "htBJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoseBreastedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoseBreastedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJMBees(on root: SCNNode) {
        if root.childNode(withName: "htBJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoseBreastedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJMDew(on root: SCNNode) {
        if root.childNode(withName: "htBJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoseBreastedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoseBreastedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoseBreastedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJMStone(on root: SCNNode) {
        if root.childNode(withName: "htBJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoseBreastedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoseBreastedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoseBreastedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJMBase(on root: SCNNode) {
        if root.childNode(withName: "htBJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoseBreastedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoseBreastedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoseBreastedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
