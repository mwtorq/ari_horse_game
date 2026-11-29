import SceneKit
import UIKit

/// Soft HT SoftHatStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHatStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAGBlooms(on: root)
        addEAGStems(on: root)
        addEAGLeaves(on: root)
        addEAGBees(on: root)
        addEAGDew(on: root)
        addEAGGrass(on: root)
        addEAGButterfly(on: root)
        addEAGStone(on: root)
        addEAGSoil(on: root)
        addEAGCloth(on: root)
        addEAGBase(on: root)
        addEAGShadow(on: root)
        polishSoftHatStandMossCrestMaterials(on: root)
    }

    private static func addEAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHatStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAGStems(on root: SCNNode) {
        if root.childNode(withName: "htEAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHatStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHatStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAGBees(on root: SCNNode) {
        if root.childNode(withName: "htEAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHatStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAGDew(on root: SCNNode) {
        if root.childNode(withName: "htEAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHatStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHatStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHatStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAGStone(on root: SCNNode) {
        if root.childNode(withName: "htEAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHatStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAGBase(on root: SCNNode) {
        if root.childNode(withName: "htEAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHatStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHatStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
