import SceneKit
import UIKit

/// Soft HT SoftFlowerPotJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlowerPotJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNOBlooms(on: root)
        addFNOStems(on: root)
        addFNOLeaves(on: root)
        addFNOBees(on: root)
        addFNODew(on: root)
        addFNOGrass(on: root)
        addFNOButterfly(on: root)
        addFNOStone(on: root)
        addFNOSoil(on: root)
        addFNOCloth(on: root)
        addFNOBase(on: root)
        addFNOShadow(on: root)
        polishSoftFlowerPotJumpMossCrestMaterials(on: root)
    }

    private static func addFNOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlowerPotJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNOStems(on root: SCNNode) {
        if root.childNode(withName: "htFNOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlowerPotJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlowerPotJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNOBees(on root: SCNNode) {
        if root.childNode(withName: "htFNOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlowerPotJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNODew(on root: SCNNode) {
        if root.childNode(withName: "htFNODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlowerPotJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlowerPotJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlowerPotJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNOStone(on root: SCNNode) {
        if root.childNode(withName: "htFNOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlowerPotJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlowerPotJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlowerPotJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNOBase(on root: SCNNode) {
        if root.childNode(withName: "htFNOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlowerPotJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlowerPotJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlowerPotJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
