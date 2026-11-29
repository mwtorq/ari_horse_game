import SceneKit
import UIKit

/// Soft HT SoftHuntCoatBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHuntCoatBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKYBlooms(on: root)
        addFKYStems(on: root)
        addFKYLeaves(on: root)
        addFKYBees(on: root)
        addFKYDew(on: root)
        addFKYGrass(on: root)
        addFKYButterfly(on: root)
        addFKYStone(on: root)
        addFKYSoil(on: root)
        addFKYCloth(on: root)
        addFKYBase(on: root)
        addFKYShadow(on: root)
        polishSoftHuntCoatBarnMossCrestMaterials(on: root)
    }

    private static func addFKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHuntCoatBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKYStems(on root: SCNNode) {
        if root.childNode(withName: "htFKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHuntCoatBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHuntCoatBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKYBees(on root: SCNNode) {
        if root.childNode(withName: "htFKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHuntCoatBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKYDew(on root: SCNNode) {
        if root.childNode(withName: "htFKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHuntCoatBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHuntCoatBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHuntCoatBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKYStone(on root: SCNNode) {
        if root.childNode(withName: "htFKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHuntCoatBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHuntCoatBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHuntCoatBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKYBase(on root: SCNNode) {
        if root.childNode(withName: "htFKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHuntCoatBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHuntCoatBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHuntCoatBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
