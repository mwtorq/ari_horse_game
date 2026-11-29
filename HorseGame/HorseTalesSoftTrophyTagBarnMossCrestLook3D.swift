import SceneKit
import UIKit

/// Soft HT SoftTrophyTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPGBlooms(on: root)
        addIPGStems(on: root)
        addIPGLeaves(on: root)
        addIPGBees(on: root)
        addIPGDew(on: root)
        addIPGGrass(on: root)
        addIPGButterfly(on: root)
        addIPGStone(on: root)
        addIPGSoil(on: root)
        addIPGCloth(on: root)
        addIPGBase(on: root)
        addIPGShadow(on: root)
        polishSoftTrophyTagBarnMossCrestMaterials(on: root)
    }

    private static func addIPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPGStems(on root: SCNNode) {
        if root.childNode(withName: "htIPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPGBees(on root: SCNNode) {
        if root.childNode(withName: "htIPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPGDew(on root: SCNNode) {
        if root.childNode(withName: "htIPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPGStone(on root: SCNNode) {
        if root.childNode(withName: "htIPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPGBase(on root: SCNNode) {
        if root.childNode(withName: "htIPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrophyTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
