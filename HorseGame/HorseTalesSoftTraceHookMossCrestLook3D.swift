import SceneKit
import UIKit

/// Soft HT SoftTraceHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTraceHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYCBlooms(on: root)
        addBYCStems(on: root)
        addBYCLeaves(on: root)
        addBYCBees(on: root)
        addBYCDew(on: root)
        addBYCGrass(on: root)
        addBYCButterfly(on: root)
        addBYCStone(on: root)
        addBYCSoil(on: root)
        addBYCCloth(on: root)
        addBYCBase(on: root)
        addBYCShadow(on: root)
        polishSoftTraceHookMossCrestMaterials(on: root)
    }

    private static func addBYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTraceHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYCStems(on root: SCNNode) {
        if root.childNode(withName: "htBYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTraceHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTraceHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYCBees(on root: SCNNode) {
        if root.childNode(withName: "htBYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTraceHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYCDew(on root: SCNNode) {
        if root.childNode(withName: "htBYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTraceHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTraceHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTraceHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYCStone(on root: SCNNode) {
        if root.childNode(withName: "htBYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTraceHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTraceHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTraceHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYCBase(on root: SCNNode) {
        if root.childNode(withName: "htBYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTraceHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTraceHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTraceHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
