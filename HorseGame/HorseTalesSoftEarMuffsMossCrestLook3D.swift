import SceneKit
import UIKit

/// Soft HT SoftEarMuffsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEarMuffsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXNBlooms(on: root)
        addCXNStems(on: root)
        addCXNLeaves(on: root)
        addCXNBees(on: root)
        addCXNDew(on: root)
        addCXNGrass(on: root)
        addCXNButterfly(on: root)
        addCXNStone(on: root)
        addCXNSoil(on: root)
        addCXNCloth(on: root)
        addCXNBase(on: root)
        addCXNShadow(on: root)
        polishSoftEarMuffsMossCrestMaterials(on: root)
    }

    private static func addCXNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEarMuffsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXNStems(on root: SCNNode) {
        if root.childNode(withName: "htCXNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEarMuffsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEarMuffsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXNBees(on root: SCNNode) {
        if root.childNode(withName: "htCXNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEarMuffsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXNDew(on root: SCNNode) {
        if root.childNode(withName: "htCXNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEarMuffsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEarMuffsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEarMuffsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXNStone(on root: SCNNode) {
        if root.childNode(withName: "htCXNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEarMuffsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEarMuffsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEarMuffsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXNBase(on root: SCNNode) {
        if root.childNode(withName: "htCXNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEarMuffsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEarMuffsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEarMuffsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
