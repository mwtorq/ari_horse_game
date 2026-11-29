import SceneKit
import UIKit

/// Soft HT SoftWoundSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoundSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBRBlooms(on: root)
        addBBRStems(on: root)
        addBBRLeaves(on: root)
        addBBRBees(on: root)
        addBBRDew(on: root)
        addBBRGrass(on: root)
        addBBRButterfly(on: root)
        addBBRStone(on: root)
        addBBRSoil(on: root)
        addBBRCloth(on: root)
        addBBRBase(on: root)
        addBBRShadow(on: root)
        polishSoftWoundSprayMossCrestMaterials(on: root)
    }

    private static func addBBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoundSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBRStems(on root: SCNNode) {
        if root.childNode(withName: "htBBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoundSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoundSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBRBees(on root: SCNNode) {
        if root.childNode(withName: "htBBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoundSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBRDew(on root: SCNNode) {
        if root.childNode(withName: "htBBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoundSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoundSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoundSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBRStone(on root: SCNNode) {
        if root.childNode(withName: "htBBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoundSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoundSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoundSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBRBase(on root: SCNNode) {
        if root.childNode(withName: "htBBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoundSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoundSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoundSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
