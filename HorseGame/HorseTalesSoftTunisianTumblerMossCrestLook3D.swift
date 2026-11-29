import SceneKit
import UIKit

/// Soft HT SoftTunisianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTunisianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRMBlooms(on: root)
        addBRMStems(on: root)
        addBRMLeaves(on: root)
        addBRMBees(on: root)
        addBRMDew(on: root)
        addBRMGrass(on: root)
        addBRMButterfly(on: root)
        addBRMStone(on: root)
        addBRMSoil(on: root)
        addBRMCloth(on: root)
        addBRMBase(on: root)
        addBRMShadow(on: root)
        polishSoftTunisianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTunisianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRMStems(on root: SCNNode) {
        if root.childNode(withName: "htBRMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTunisianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTunisianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRMBees(on root: SCNNode) {
        if root.childNode(withName: "htBRMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTunisianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRMDew(on root: SCNNode) {
        if root.childNode(withName: "htBRMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTunisianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTunisianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTunisianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRMStone(on root: SCNNode) {
        if root.childNode(withName: "htBRMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTunisianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTunisianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTunisianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRMBase(on root: SCNNode) {
        if root.childNode(withName: "htBRMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTunisianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTunisianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTunisianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
