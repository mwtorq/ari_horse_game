import SceneKit
import UIKit

/// Soft HT SoftCornerFeederBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornerFeederBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYKBlooms(on: root)
        addFYKStems(on: root)
        addFYKLeaves(on: root)
        addFYKBees(on: root)
        addFYKDew(on: root)
        addFYKGrass(on: root)
        addFYKButterfly(on: root)
        addFYKStone(on: root)
        addFYKSoil(on: root)
        addFYKCloth(on: root)
        addFYKBase(on: root)
        addFYKShadow(on: root)
        polishSoftCornerFeederBarnMossCrestMaterials(on: root)
    }

    private static func addFYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornerFeederBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYKStems(on root: SCNNode) {
        if root.childNode(withName: "htFYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornerFeederBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornerFeederBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYKBees(on root: SCNNode) {
        if root.childNode(withName: "htFYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornerFeederBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYKDew(on root: SCNNode) {
        if root.childNode(withName: "htFYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornerFeederBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornerFeederBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornerFeederBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYKStone(on root: SCNNode) {
        if root.childNode(withName: "htFYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornerFeederBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCornerFeederBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCornerFeederBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYKBase(on root: SCNNode) {
        if root.childNode(withName: "htFYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCornerFeederBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCornerFeederBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornerFeederBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
