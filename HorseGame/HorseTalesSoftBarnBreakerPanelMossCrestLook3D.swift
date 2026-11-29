import SceneKit
import UIKit

/// Soft HT SoftBarnBreakerPanelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnBreakerPanelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPXBlooms(on: root)
        addGPXStems(on: root)
        addGPXLeaves(on: root)
        addGPXBees(on: root)
        addGPXDew(on: root)
        addGPXGrass(on: root)
        addGPXButterfly(on: root)
        addGPXStone(on: root)
        addGPXSoil(on: root)
        addGPXCloth(on: root)
        addGPXBase(on: root)
        addGPXShadow(on: root)
        polishSoftBarnBreakerPanelMossCrestMaterials(on: root)
    }

    private static func addGPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnBreakerPanelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPXStems(on root: SCNNode) {
        if root.childNode(withName: "htGPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnBreakerPanelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnBreakerPanelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPXBees(on root: SCNNode) {
        if root.childNode(withName: "htGPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnBreakerPanelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPXDew(on root: SCNNode) {
        if root.childNode(withName: "htGPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnBreakerPanelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnBreakerPanelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnBreakerPanelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPXStone(on root: SCNNode) {
        if root.childNode(withName: "htGPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnBreakerPanelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnBreakerPanelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnBreakerPanelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPXBase(on root: SCNNode) {
        if root.childNode(withName: "htGPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnBreakerPanelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnBreakerPanelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnBreakerPanelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
