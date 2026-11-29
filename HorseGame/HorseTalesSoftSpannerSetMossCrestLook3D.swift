import SceneKit
import UIKit

/// Soft HT SoftSpannerSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpannerSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWGBlooms(on: root)
        addCWGStems(on: root)
        addCWGLeaves(on: root)
        addCWGBees(on: root)
        addCWGDew(on: root)
        addCWGGrass(on: root)
        addCWGButterfly(on: root)
        addCWGStone(on: root)
        addCWGSoil(on: root)
        addCWGCloth(on: root)
        addCWGBase(on: root)
        addCWGShadow(on: root)
        polishSoftSpannerSetMossCrestMaterials(on: root)
    }

    private static func addCWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpannerSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWGStems(on root: SCNNode) {
        if root.childNode(withName: "htCWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpannerSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpannerSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWGBees(on root: SCNNode) {
        if root.childNode(withName: "htCWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpannerSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWGDew(on root: SCNNode) {
        if root.childNode(withName: "htCWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpannerSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpannerSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpannerSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWGStone(on root: SCNNode) {
        if root.childNode(withName: "htCWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpannerSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpannerSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpannerSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWGBase(on root: SCNNode) {
        if root.childNode(withName: "htCWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpannerSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpannerSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpannerSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
