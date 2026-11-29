import SceneKit
import UIKit

/// Soft HT SoftSyringeBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSyringeBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKGBlooms(on: root)
        addCKGStems(on: root)
        addCKGLeaves(on: root)
        addCKGBees(on: root)
        addCKGDew(on: root)
        addCKGGrass(on: root)
        addCKGButterfly(on: root)
        addCKGStone(on: root)
        addCKGSoil(on: root)
        addCKGCloth(on: root)
        addCKGBase(on: root)
        addCKGShadow(on: root)
        polishSoftSyringeBoxMossCrestMaterials(on: root)
    }

    private static func addCKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSyringeBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKGStems(on root: SCNNode) {
        if root.childNode(withName: "htCKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSyringeBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSyringeBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKGBees(on root: SCNNode) {
        if root.childNode(withName: "htCKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSyringeBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKGDew(on root: SCNNode) {
        if root.childNode(withName: "htCKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSyringeBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSyringeBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSyringeBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKGStone(on root: SCNNode) {
        if root.childNode(withName: "htCKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSyringeBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSyringeBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSyringeBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKGBase(on root: SCNNode) {
        if root.childNode(withName: "htCKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSyringeBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSyringeBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSyringeBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
