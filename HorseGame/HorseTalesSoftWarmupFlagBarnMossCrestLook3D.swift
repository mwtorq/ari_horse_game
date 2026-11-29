import SceneKit
import UIKit

/// Soft HT SoftWarmupFlagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWarmupFlagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOIBlooms(on: root)
        addFOIStems(on: root)
        addFOILeaves(on: root)
        addFOIBees(on: root)
        addFOIDew(on: root)
        addFOIGrass(on: root)
        addFOIButterfly(on: root)
        addFOIStone(on: root)
        addFOISoil(on: root)
        addFOICloth(on: root)
        addFOIBase(on: root)
        addFOIShadow(on: root)
        polishSoftWarmupFlagBarnMossCrestMaterials(on: root)
    }

    private static func addFOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWarmupFlagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOIStems(on root: SCNNode) {
        if root.childNode(withName: "htFOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWarmupFlagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWarmupFlagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOIBees(on root: SCNNode) {
        if root.childNode(withName: "htFOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWarmupFlagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOIDew(on root: SCNNode) {
        if root.childNode(withName: "htFOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWarmupFlagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWarmupFlagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWarmupFlagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOIStone(on root: SCNNode) {
        if root.childNode(withName: "htFOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWarmupFlagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOISoil(on root: SCNNode) {
        if root.childNode(withName: "htFOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmupFlagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOICloth(on root: SCNNode) {
        if root.childNode(withName: "htFOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmupFlagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOIBase(on root: SCNNode) {
        if root.childNode(withName: "htFOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmupFlagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmupFlagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWarmupFlagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
