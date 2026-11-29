import SceneKit
import UIKit

/// Soft HT SoftDrumPumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrumPumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERIBlooms(on: root)
        addERIStems(on: root)
        addERILeaves(on: root)
        addERIBees(on: root)
        addERIDew(on: root)
        addERIGrass(on: root)
        addERIButterfly(on: root)
        addERIStone(on: root)
        addERISoil(on: root)
        addERICloth(on: root)
        addERIBase(on: root)
        addERIShadow(on: root)
        polishSoftDrumPumpMossCrestMaterials(on: root)
    }

    private static func addERIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrumPumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERIStems(on root: SCNNode) {
        if root.childNode(withName: "htERIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrumPumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERILeaves(on root: SCNNode) {
        if root.childNode(withName: "htERILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrumPumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERIBees(on root: SCNNode) {
        if root.childNode(withName: "htERIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrumPumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERIDew(on root: SCNNode) {
        if root.childNode(withName: "htERIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrumPumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERIGrass(on root: SCNNode) {
        if root.childNode(withName: "htERIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrumPumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrumPumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERIStone(on root: SCNNode) {
        if root.childNode(withName: "htERIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrumPumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERISoil(on root: SCNNode) {
        if root.childNode(withName: "htERISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrumPumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERICloth(on root: SCNNode) {
        if root.childNode(withName: "htERICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrumPumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERIBase(on root: SCNNode) {
        if root.childNode(withName: "htERIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrumPumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERIShadow(on root: SCNNode) {
        if root.childNode(withName: "htERIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrumPumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrumPumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
