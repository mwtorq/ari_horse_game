import SceneKit
import UIKit

/// Soft HT SoftDrainageSpadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrainageSpadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLLBlooms(on: root)
        addDLLStems(on: root)
        addDLLLeaves(on: root)
        addDLLBees(on: root)
        addDLLDew(on: root)
        addDLLGrass(on: root)
        addDLLButterfly(on: root)
        addDLLStone(on: root)
        addDLLSoil(on: root)
        addDLLCloth(on: root)
        addDLLBase(on: root)
        addDLLShadow(on: root)
        polishSoftDrainageSpadeMossCrestMaterials(on: root)
    }

    private static func addDLLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrainageSpadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLLStems(on root: SCNNode) {
        if root.childNode(withName: "htDLLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrainageSpadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrainageSpadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLLBees(on root: SCNNode) {
        if root.childNode(withName: "htDLLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrainageSpadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLLDew(on root: SCNNode) {
        if root.childNode(withName: "htDLLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrainageSpadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrainageSpadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrainageSpadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLLStone(on root: SCNNode) {
        if root.childNode(withName: "htDLLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrainageSpadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrainageSpadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrainageSpadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLLBase(on root: SCNNode) {
        if root.childNode(withName: "htDLLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrainageSpadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrainageSpadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrainageSpadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
