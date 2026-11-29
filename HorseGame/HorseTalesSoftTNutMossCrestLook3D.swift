import SceneKit
import UIKit

/// Soft HT SoftTNutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTNutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPNBlooms(on: root)
        addCPNStems(on: root)
        addCPNLeaves(on: root)
        addCPNBees(on: root)
        addCPNDew(on: root)
        addCPNGrass(on: root)
        addCPNButterfly(on: root)
        addCPNStone(on: root)
        addCPNSoil(on: root)
        addCPNCloth(on: root)
        addCPNBase(on: root)
        addCPNShadow(on: root)
        polishSoftTNutMossCrestMaterials(on: root)
    }

    private static func addCPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTNutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPNStems(on root: SCNNode) {
        if root.childNode(withName: "htCPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTNutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTNutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPNBees(on root: SCNNode) {
        if root.childNode(withName: "htCPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTNutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPNDew(on root: SCNNode) {
        if root.childNode(withName: "htCPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTNutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTNutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTNutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPNStone(on root: SCNNode) {
        if root.childNode(withName: "htCPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTNutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTNutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTNutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPNBase(on root: SCNNode) {
        if root.childNode(withName: "htCPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTNutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTNutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTNutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
