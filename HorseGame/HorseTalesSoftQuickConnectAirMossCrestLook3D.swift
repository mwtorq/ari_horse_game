import SceneKit
import UIKit

/// Soft HT SoftQuickConnectAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuickConnectAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELLBlooms(on: root)
        addELLStems(on: root)
        addELLLeaves(on: root)
        addELLBees(on: root)
        addELLDew(on: root)
        addELLGrass(on: root)
        addELLButterfly(on: root)
        addELLStone(on: root)
        addELLSoil(on: root)
        addELLCloth(on: root)
        addELLBase(on: root)
        addELLShadow(on: root)
        polishSoftQuickConnectAirMossCrestMaterials(on: root)
    }

    private static func addELLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuickConnectAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELLStems(on root: SCNNode) {
        if root.childNode(withName: "htELLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuickConnectAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuickConnectAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELLBees(on root: SCNNode) {
        if root.childNode(withName: "htELLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuickConnectAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELLDew(on root: SCNNode) {
        if root.childNode(withName: "htELLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuickConnectAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELLGrass(on root: SCNNode) {
        if root.childNode(withName: "htELLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuickConnectAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuickConnectAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELLStone(on root: SCNNode) {
        if root.childNode(withName: "htELLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuickConnectAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELLSoil(on root: SCNNode) {
        if root.childNode(withName: "htELLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuickConnectAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELLCloth(on root: SCNNode) {
        if root.childNode(withName: "htELLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuickConnectAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELLBase(on root: SCNNode) {
        if root.childNode(withName: "htELLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuickConnectAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELLShadow(on root: SCNNode) {
        if root.childNode(withName: "htELLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuickConnectAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuickConnectAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
