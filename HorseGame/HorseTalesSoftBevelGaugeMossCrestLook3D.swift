import SceneKit
import UIKit

/// Soft HT SoftBevelGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBevelGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYZBlooms(on: root)
        addCYZStems(on: root)
        addCYZLeaves(on: root)
        addCYZBees(on: root)
        addCYZDew(on: root)
        addCYZGrass(on: root)
        addCYZButterfly(on: root)
        addCYZStone(on: root)
        addCYZSoil(on: root)
        addCYZCloth(on: root)
        addCYZBase(on: root)
        addCYZShadow(on: root)
        polishSoftBevelGaugeMossCrestMaterials(on: root)
    }

    private static func addCYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBevelGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYZStems(on root: SCNNode) {
        if root.childNode(withName: "htCYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBevelGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBevelGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYZBees(on root: SCNNode) {
        if root.childNode(withName: "htCYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBevelGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYZDew(on root: SCNNode) {
        if root.childNode(withName: "htCYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBevelGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBevelGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBevelGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYZStone(on root: SCNNode) {
        if root.childNode(withName: "htCYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBevelGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBevelGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBevelGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYZBase(on root: SCNNode) {
        if root.childNode(withName: "htCYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBevelGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBevelGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBevelGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
