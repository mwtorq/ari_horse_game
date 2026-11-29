import SceneKit
import UIKit

/// Soft HT SoftScotchHobbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScotchHobbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNLBlooms(on: root)
        addCNLStems(on: root)
        addCNLLeaves(on: root)
        addCNLBees(on: root)
        addCNLDew(on: root)
        addCNLGrass(on: root)
        addCNLButterfly(on: root)
        addCNLStone(on: root)
        addCNLSoil(on: root)
        addCNLCloth(on: root)
        addCNLBase(on: root)
        addCNLShadow(on: root)
        polishSoftScotchHobbleMossCrestMaterials(on: root)
    }

    private static func addCNLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScotchHobbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNLStems(on root: SCNNode) {
        if root.childNode(withName: "htCNLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScotchHobbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScotchHobbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNLBees(on root: SCNNode) {
        if root.childNode(withName: "htCNLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScotchHobbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNLDew(on root: SCNNode) {
        if root.childNode(withName: "htCNLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScotchHobbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScotchHobbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScotchHobbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNLStone(on root: SCNNode) {
        if root.childNode(withName: "htCNLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScotchHobbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScotchHobbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScotchHobbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNLBase(on root: SCNNode) {
        if root.childNode(withName: "htCNLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScotchHobbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScotchHobbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScotchHobbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
