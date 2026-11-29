import SceneKit
import UIKit

/// Soft HT SoftPomegranateRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPomegranateRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKGBlooms(on: root)
        addAKGStems(on: root)
        addAKGLeaves(on: root)
        addAKGBees(on: root)
        addAKGDew(on: root)
        addAKGGrass(on: root)
        addAKGButterfly(on: root)
        addAKGStone(on: root)
        addAKGSoil(on: root)
        addAKGCloth(on: root)
        addAKGBase(on: root)
        addAKGShadow(on: root)
        polishSoftPomegranateRowMossCrestMaterials(on: root)
    }

    private static func addAKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPomegranateRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKGStems(on root: SCNNode) {
        if root.childNode(withName: "htAKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPomegranateRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPomegranateRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKGBees(on root: SCNNode) {
        if root.childNode(withName: "htAKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPomegranateRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKGDew(on root: SCNNode) {
        if root.childNode(withName: "htAKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPomegranateRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPomegranateRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPomegranateRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKGStone(on root: SCNNode) {
        if root.childNode(withName: "htAKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPomegranateRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPomegranateRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPomegranateRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKGBase(on root: SCNNode) {
        if root.childNode(withName: "htAKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPomegranateRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPomegranateRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPomegranateRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
