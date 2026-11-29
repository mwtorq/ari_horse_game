import SceneKit
import UIKit

/// Soft HT SoftWingedBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWingedBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACMBlooms(on: root)
        addACMStems(on: root)
        addACMLeaves(on: root)
        addACMBees(on: root)
        addACMDew(on: root)
        addACMGrass(on: root)
        addACMButterfly(on: root)
        addACMStone(on: root)
        addACMSoil(on: root)
        addACMCloth(on: root)
        addACMBase(on: root)
        addACMShadow(on: root)
        polishSoftWingedBeanMossCrestMaterials(on: root)
    }

    private static func addACMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWingedBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACMStems(on root: SCNNode) {
        if root.childNode(withName: "htACMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWingedBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWingedBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACMBees(on root: SCNNode) {
        if root.childNode(withName: "htACMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWingedBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACMDew(on root: SCNNode) {
        if root.childNode(withName: "htACMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWingedBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACMGrass(on root: SCNNode) {
        if root.childNode(withName: "htACMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWingedBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWingedBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACMStone(on root: SCNNode) {
        if root.childNode(withName: "htACMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWingedBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACMSoil(on root: SCNNode) {
        if root.childNode(withName: "htACMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWingedBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACMCloth(on root: SCNNode) {
        if root.childNode(withName: "htACMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWingedBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACMBase(on root: SCNNode) {
        if root.childNode(withName: "htACMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWingedBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACMShadow(on root: SCNNode) {
        if root.childNode(withName: "htACMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWingedBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWingedBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
