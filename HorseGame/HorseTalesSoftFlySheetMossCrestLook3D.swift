import SceneKit
import UIKit

/// Soft HT SoftFlySheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlySheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQycBlooms(on: root)
        addQycStems(on: root)
        addQycLeaves(on: root)
        addQycBees(on: root)
        addQycDew(on: root)
        addQycGrass(on: root)
        addQycButterfly(on: root)
        addQycStone(on: root)
        addQycSoil(on: root)
        addQycCloth(on: root)
        addQycBase(on: root)
        addQycShadow(on: root)
        polishSoftFlySheetMossCrestMaterials(on: root)
    }

    private static func addQycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlySheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQycStems(on root: SCNNode) {
        if root.childNode(withName: "htQycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlySheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlySheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQycBees(on root: SCNNode) {
        if root.childNode(withName: "htQycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlySheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQycDew(on root: SCNNode) {
        if root.childNode(withName: "htQycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlySheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQycGrass(on root: SCNNode) {
        if root.childNode(withName: "htQycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlySheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlySheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQycStone(on root: SCNNode) {
        if root.childNode(withName: "htQycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlySheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQycSoil(on root: SCNNode) {
        if root.childNode(withName: "htQycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlySheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQycCloth(on root: SCNNode) {
        if root.childNode(withName: "htQycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlySheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQycBase(on root: SCNNode) {
        if root.childNode(withName: "htQycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlySheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQycShadow(on root: SCNNode) {
        if root.childNode(withName: "htQycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQycShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlySheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlySheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
