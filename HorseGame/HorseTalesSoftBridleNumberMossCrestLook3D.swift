import SceneKit
import UIKit

/// Soft HT SoftBridleNumberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleNumberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDNBlooms(on: root)
        addBDNStems(on: root)
        addBDNLeaves(on: root)
        addBDNBees(on: root)
        addBDNDew(on: root)
        addBDNGrass(on: root)
        addBDNButterfly(on: root)
        addBDNStone(on: root)
        addBDNSoil(on: root)
        addBDNCloth(on: root)
        addBDNBase(on: root)
        addBDNShadow(on: root)
        polishSoftBridleNumberMossCrestMaterials(on: root)
    }

    private static func addBDNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleNumberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDNStems(on root: SCNNode) {
        if root.childNode(withName: "htBDNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleNumberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleNumberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDNBees(on root: SCNNode) {
        if root.childNode(withName: "htBDNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleNumberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDNDew(on root: SCNNode) {
        if root.childNode(withName: "htBDNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleNumberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleNumberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleNumberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDNStone(on root: SCNNode) {
        if root.childNode(withName: "htBDNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleNumberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleNumberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleNumberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDNBase(on root: SCNNode) {
        if root.childNode(withName: "htBDNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleNumberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleNumberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleNumberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
