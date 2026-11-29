import SceneKit
import UIKit

/// Soft HT SoftBitPortBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitPortBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZIBlooms(on: root)
        addHZIStems(on: root)
        addHZILeaves(on: root)
        addHZIBees(on: root)
        addHZIDew(on: root)
        addHZIGrass(on: root)
        addHZIButterfly(on: root)
        addHZIStone(on: root)
        addHZISoil(on: root)
        addHZICloth(on: root)
        addHZIBase(on: root)
        addHZIShadow(on: root)
        polishSoftBitPortBarnMossCrestMaterials(on: root)
    }

    private static func addHZIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitPortBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZIStems(on root: SCNNode) {
        if root.childNode(withName: "htHZIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitPortBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitPortBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZIBees(on root: SCNNode) {
        if root.childNode(withName: "htHZIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitPortBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZIDew(on root: SCNNode) {
        if root.childNode(withName: "htHZIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitPortBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitPortBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitPortBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZIStone(on root: SCNNode) {
        if root.childNode(withName: "htHZIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitPortBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZISoil(on root: SCNNode) {
        if root.childNode(withName: "htHZISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitPortBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZICloth(on root: SCNNode) {
        if root.childNode(withName: "htHZICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitPortBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZIBase(on root: SCNNode) {
        if root.childNode(withName: "htHZIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitPortBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBitPortBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitPortBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
