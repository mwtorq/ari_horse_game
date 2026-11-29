import SceneKit
import UIKit

/// Soft HT SoftBeanTunnelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeanTunnelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPGBlooms(on: root)
        addAPGStems(on: root)
        addAPGLeaves(on: root)
        addAPGBees(on: root)
        addAPGDew(on: root)
        addAPGGrass(on: root)
        addAPGButterfly(on: root)
        addAPGStone(on: root)
        addAPGSoil(on: root)
        addAPGCloth(on: root)
        addAPGBase(on: root)
        addAPGShadow(on: root)
        polishSoftBeanTunnelMossCrestMaterials(on: root)
    }

    private static func addAPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeanTunnelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPGStems(on root: SCNNode) {
        if root.childNode(withName: "htAPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeanTunnelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeanTunnelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPGBees(on root: SCNNode) {
        if root.childNode(withName: "htAPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeanTunnelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPGDew(on root: SCNNode) {
        if root.childNode(withName: "htAPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeanTunnelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeanTunnelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeanTunnelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPGStone(on root: SCNNode) {
        if root.childNode(withName: "htAPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeanTunnelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeanTunnelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeanTunnelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPGBase(on root: SCNNode) {
        if root.childNode(withName: "htAPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeanTunnelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeanTunnelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeanTunnelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
