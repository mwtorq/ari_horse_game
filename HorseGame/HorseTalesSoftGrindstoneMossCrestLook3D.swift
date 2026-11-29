import SceneKit
import UIKit

/// Soft HT SoftGrindstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrindstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCELBlooms(on: root)
        addCELStems(on: root)
        addCELLeaves(on: root)
        addCELBees(on: root)
        addCELDew(on: root)
        addCELGrass(on: root)
        addCELButterfly(on: root)
        addCELStone(on: root)
        addCELSoil(on: root)
        addCELCloth(on: root)
        addCELBase(on: root)
        addCELShadow(on: root)
        polishSoftGrindstoneMossCrestMaterials(on: root)
    }

    private static func addCELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrindstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCELStems(on root: SCNNode) {
        if root.childNode(withName: "htCELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrindstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrindstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCELBees(on root: SCNNode) {
        if root.childNode(withName: "htCELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrindstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCELDew(on root: SCNNode) {
        if root.childNode(withName: "htCELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrindstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCELGrass(on root: SCNNode) {
        if root.childNode(withName: "htCELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrindstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrindstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCELStone(on root: SCNNode) {
        if root.childNode(withName: "htCELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrindstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCELSoil(on root: SCNNode) {
        if root.childNode(withName: "htCELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrindstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCELCloth(on root: SCNNode) {
        if root.childNode(withName: "htCELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrindstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCELBase(on root: SCNNode) {
        if root.childNode(withName: "htCELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrindstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCELShadow(on root: SCNNode) {
        if root.childNode(withName: "htCELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCELShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrindstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrindstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
