import SceneKit
import UIKit

/// Soft HT SoftChefHatHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChefHatHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYIBlooms(on: root)
        addDYIStems(on: root)
        addDYILeaves(on: root)
        addDYIBees(on: root)
        addDYIDew(on: root)
        addDYIGrass(on: root)
        addDYIButterfly(on: root)
        addDYIStone(on: root)
        addDYISoil(on: root)
        addDYICloth(on: root)
        addDYIBase(on: root)
        addDYIShadow(on: root)
        polishSoftChefHatHookMossCrestMaterials(on: root)
    }

    private static func addDYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChefHatHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYIStems(on root: SCNNode) {
        if root.childNode(withName: "htDYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChefHatHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChefHatHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYIBees(on root: SCNNode) {
        if root.childNode(withName: "htDYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChefHatHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYIDew(on root: SCNNode) {
        if root.childNode(withName: "htDYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChefHatHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChefHatHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChefHatHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYIStone(on root: SCNNode) {
        if root.childNode(withName: "htDYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChefHatHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYISoil(on root: SCNNode) {
        if root.childNode(withName: "htDYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChefHatHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYICloth(on root: SCNNode) {
        if root.childNode(withName: "htDYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChefHatHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYIBase(on root: SCNNode) {
        if root.childNode(withName: "htDYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChefHatHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChefHatHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChefHatHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
