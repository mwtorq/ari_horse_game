import SceneKit
import UIKit

/// Soft HT SoftTopChestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTopChestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYIBlooms(on: root)
        addCYIStems(on: root)
        addCYILeaves(on: root)
        addCYIBees(on: root)
        addCYIDew(on: root)
        addCYIGrass(on: root)
        addCYIButterfly(on: root)
        addCYIStone(on: root)
        addCYISoil(on: root)
        addCYICloth(on: root)
        addCYIBase(on: root)
        addCYIShadow(on: root)
        polishSoftTopChestMossCrestMaterials(on: root)
    }

    private static func addCYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTopChestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYIStems(on root: SCNNode) {
        if root.childNode(withName: "htCYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTopChestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTopChestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYIBees(on root: SCNNode) {
        if root.childNode(withName: "htCYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTopChestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYIDew(on root: SCNNode) {
        if root.childNode(withName: "htCYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTopChestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTopChestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTopChestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYIStone(on root: SCNNode) {
        if root.childNode(withName: "htCYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTopChestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYISoil(on root: SCNNode) {
        if root.childNode(withName: "htCYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTopChestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYICloth(on root: SCNNode) {
        if root.childNode(withName: "htCYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTopChestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYIBase(on root: SCNNode) {
        if root.childNode(withName: "htCYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTopChestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTopChestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTopChestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
