import SceneKit
import UIKit

/// Soft HT SoftAphidHerdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAphidHerdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLhwBlooms(on: root)
        addLhwStems(on: root)
        addLhwLeaves(on: root)
        addLhwBees(on: root)
        addLhwDew(on: root)
        addLhwGrass(on: root)
        addLhwButterfly(on: root)
        addLhwStone(on: root)
        addLhwSoil(on: root)
        addLhwCloth(on: root)
        addLhwBase(on: root)
        addLhwShadow(on: root)
        polishSoftAphidHerdMossCrestMaterials(on: root)
    }

    private static func addLhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAphidHerdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhwStems(on root: SCNNode) {
        if root.childNode(withName: "htLhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAphidHerdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAphidHerdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLhwBees(on root: SCNNode) {
        if root.childNode(withName: "htLhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAphidHerdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhwDew(on root: SCNNode) {
        if root.childNode(withName: "htLhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAphidHerdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htLhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAphidHerdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAphidHerdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhwStone(on root: SCNNode) {
        if root.childNode(withName: "htLhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAphidHerdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htLhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAphidHerdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htLhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAphidHerdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhwBase(on root: SCNNode) {
        if root.childNode(withName: "htLhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAphidHerdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htLhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAphidHerdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAphidHerdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
