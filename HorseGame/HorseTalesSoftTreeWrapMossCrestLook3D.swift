import SceneKit
import UIKit

/// Soft HT SoftTreeWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPNBlooms(on: root)
        addDPNStems(on: root)
        addDPNLeaves(on: root)
        addDPNBees(on: root)
        addDPNDew(on: root)
        addDPNGrass(on: root)
        addDPNButterfly(on: root)
        addDPNStone(on: root)
        addDPNSoil(on: root)
        addDPNCloth(on: root)
        addDPNBase(on: root)
        addDPNShadow(on: root)
        polishSoftTreeWrapMossCrestMaterials(on: root)
    }

    private static func addDPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPNStems(on root: SCNNode) {
        if root.childNode(withName: "htDPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPNBees(on root: SCNNode) {
        if root.childNode(withName: "htDPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPNDew(on root: SCNNode) {
        if root.childNode(withName: "htDPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPNStone(on root: SCNNode) {
        if root.childNode(withName: "htDPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTreeWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTreeWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPNBase(on root: SCNNode) {
        if root.childNode(withName: "htDPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTreeWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTreeWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
