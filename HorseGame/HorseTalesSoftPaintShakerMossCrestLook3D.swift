import SceneKit
import UIKit

/// Soft HT SoftPaintShakerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintShakerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIGBlooms(on: root)
        addDIGStems(on: root)
        addDIGLeaves(on: root)
        addDIGBees(on: root)
        addDIGDew(on: root)
        addDIGGrass(on: root)
        addDIGButterfly(on: root)
        addDIGStone(on: root)
        addDIGSoil(on: root)
        addDIGCloth(on: root)
        addDIGBase(on: root)
        addDIGShadow(on: root)
        polishSoftPaintShakerMossCrestMaterials(on: root)
    }

    private static func addDIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintShakerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIGStems(on root: SCNNode) {
        if root.childNode(withName: "htDIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintShakerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintShakerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIGBees(on root: SCNNode) {
        if root.childNode(withName: "htDIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintShakerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIGDew(on root: SCNNode) {
        if root.childNode(withName: "htDIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintShakerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintShakerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintShakerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIGStone(on root: SCNNode) {
        if root.childNode(withName: "htDIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintShakerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaintShakerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaintShakerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIGBase(on root: SCNNode) {
        if root.childNode(withName: "htDIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaintShakerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaintShakerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintShakerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
