import SceneKit
import UIKit

/// Soft HT SoftSeededWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeededWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSdvBlooms(on: root)
        addSdvStems(on: root)
        addSdvLeaves(on: root)
        addSdvBees(on: root)
        addSdvDew(on: root)
        addSdvGrass(on: root)
        addSdvButterfly(on: root)
        addSdvStone(on: root)
        addSdvSoil(on: root)
        addSdvCloth(on: root)
        addSdvBase(on: root)
        addSdvShadow(on: root)
        polishSoftSeededWheatCrestMaterials(on: root)
    }

    private static func addSdvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeededWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdvStems(on root: SCNNode) {
        if root.childNode(withName: "htSdvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeededWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeededWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdvBees(on root: SCNNode) {
        if root.childNode(withName: "htSdvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeededWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdvDew(on root: SCNNode) {
        if root.childNode(withName: "htSdvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeededWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdvGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeededWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeededWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdvStone(on root: SCNNode) {
        if root.childNode(withName: "htSdvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeededWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdvSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeededWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdvCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeededWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdvBase(on root: SCNNode) {
        if root.childNode(withName: "htSdvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeededWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdvShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdvShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeededWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeededWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
