import SceneKit
import UIKit

/// Soft HT SoftTongsRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongsRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCGBlooms(on: root)
        addCCGStems(on: root)
        addCCGLeaves(on: root)
        addCCGBees(on: root)
        addCCGDew(on: root)
        addCCGGrass(on: root)
        addCCGButterfly(on: root)
        addCCGStone(on: root)
        addCCGSoil(on: root)
        addCCGCloth(on: root)
        addCCGBase(on: root)
        addCCGShadow(on: root)
        polishSoftTongsRackMossCrestMaterials(on: root)
    }

    private static func addCCGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongsRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCGStems(on root: SCNNode) {
        if root.childNode(withName: "htCCGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongsRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongsRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCGBees(on root: SCNNode) {
        if root.childNode(withName: "htCCGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongsRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCGDew(on root: SCNNode) {
        if root.childNode(withName: "htCCGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongsRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongsRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongsRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCGStone(on root: SCNNode) {
        if root.childNode(withName: "htCCGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongsRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTongsRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTongsRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCGBase(on root: SCNNode) {
        if root.childNode(withName: "htCCGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTongsRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTongsRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongsRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
