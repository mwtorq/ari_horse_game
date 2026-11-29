import SceneKit
import UIKit

/// Soft HT SoftFetlockRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFetlockRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTMBlooms(on: root)
        addBTMStems(on: root)
        addBTMLeaves(on: root)
        addBTMBees(on: root)
        addBTMDew(on: root)
        addBTMGrass(on: root)
        addBTMButterfly(on: root)
        addBTMStone(on: root)
        addBTMSoil(on: root)
        addBTMCloth(on: root)
        addBTMBase(on: root)
        addBTMShadow(on: root)
        polishSoftFetlockRingMossCrestMaterials(on: root)
    }

    private static func addBTMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFetlockRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTMStems(on root: SCNNode) {
        if root.childNode(withName: "htBTMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFetlockRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFetlockRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTMBees(on root: SCNNode) {
        if root.childNode(withName: "htBTMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFetlockRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTMDew(on root: SCNNode) {
        if root.childNode(withName: "htBTMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFetlockRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFetlockRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFetlockRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTMStone(on root: SCNNode) {
        if root.childNode(withName: "htBTMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFetlockRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFetlockRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFetlockRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTMBase(on root: SCNNode) {
        if root.childNode(withName: "htBTMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFetlockRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFetlockRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFetlockRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
