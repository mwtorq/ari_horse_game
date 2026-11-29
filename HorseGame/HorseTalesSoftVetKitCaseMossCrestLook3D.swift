import SceneKit
import UIKit

/// Soft HT SoftVetKitCaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitCaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLGBlooms(on: root)
        addHLGStems(on: root)
        addHLGLeaves(on: root)
        addHLGBees(on: root)
        addHLGDew(on: root)
        addHLGGrass(on: root)
        addHLGButterfly(on: root)
        addHLGStone(on: root)
        addHLGSoil(on: root)
        addHLGCloth(on: root)
        addHLGBase(on: root)
        addHLGShadow(on: root)
        polishSoftVetKitCaseMossCrestMaterials(on: root)
    }

    private static func addHLGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitCaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLGStems(on root: SCNNode) {
        if root.childNode(withName: "htHLGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitCaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitCaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLGBees(on root: SCNNode) {
        if root.childNode(withName: "htHLGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitCaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLGDew(on root: SCNNode) {
        if root.childNode(withName: "htHLGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitCaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitCaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitCaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLGStone(on root: SCNNode) {
        if root.childNode(withName: "htHLGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitCaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitCaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitCaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLGBase(on root: SCNNode) {
        if root.childNode(withName: "htHLGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitCaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitCaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitCaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
