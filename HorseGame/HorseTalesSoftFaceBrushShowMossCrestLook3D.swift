import SceneKit
import UIKit

/// Soft HT SoftFaceBrushShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaceBrushShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAKBlooms(on: root)
        addGAKStems(on: root)
        addGAKLeaves(on: root)
        addGAKBees(on: root)
        addGAKDew(on: root)
        addGAKGrass(on: root)
        addGAKButterfly(on: root)
        addGAKStone(on: root)
        addGAKSoil(on: root)
        addGAKCloth(on: root)
        addGAKBase(on: root)
        addGAKShadow(on: root)
        polishSoftFaceBrushShowMossCrestMaterials(on: root)
    }

    private static func addGAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaceBrushShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAKStems(on root: SCNNode) {
        if root.childNode(withName: "htGAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaceBrushShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaceBrushShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAKBees(on root: SCNNode) {
        if root.childNode(withName: "htGAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaceBrushShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAKDew(on root: SCNNode) {
        if root.childNode(withName: "htGAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaceBrushShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaceBrushShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaceBrushShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAKStone(on root: SCNNode) {
        if root.childNode(withName: "htGAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaceBrushShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceBrushShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceBrushShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAKBase(on root: SCNNode) {
        if root.childNode(withName: "htGAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceBrushShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceBrushShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaceBrushShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
