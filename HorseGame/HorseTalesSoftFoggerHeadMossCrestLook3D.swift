import SceneKit
import UIKit

/// Soft HT SoftFoggerHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoggerHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNNBlooms(on: root)
        addDNNStems(on: root)
        addDNNLeaves(on: root)
        addDNNBees(on: root)
        addDNNDew(on: root)
        addDNNGrass(on: root)
        addDNNButterfly(on: root)
        addDNNStone(on: root)
        addDNNSoil(on: root)
        addDNNCloth(on: root)
        addDNNBase(on: root)
        addDNNShadow(on: root)
        polishSoftFoggerHeadMossCrestMaterials(on: root)
    }

    private static func addDNNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoggerHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNNStems(on root: SCNNode) {
        if root.childNode(withName: "htDNNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoggerHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoggerHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNNBees(on root: SCNNode) {
        if root.childNode(withName: "htDNNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoggerHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNNDew(on root: SCNNode) {
        if root.childNode(withName: "htDNNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoggerHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoggerHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoggerHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNNStone(on root: SCNNode) {
        if root.childNode(withName: "htDNNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoggerHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoggerHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoggerHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNNBase(on root: SCNNode) {
        if root.childNode(withName: "htDNNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoggerHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoggerHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoggerHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
