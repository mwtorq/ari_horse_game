import SceneKit
import UIKit

/// Soft HT SoftFlagYellowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagYellowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWGBlooms(on: root)
        addIWGStems(on: root)
        addIWGLeaves(on: root)
        addIWGBees(on: root)
        addIWGDew(on: root)
        addIWGGrass(on: root)
        addIWGButterfly(on: root)
        addIWGStone(on: root)
        addIWGSoil(on: root)
        addIWGCloth(on: root)
        addIWGBase(on: root)
        addIWGShadow(on: root)
        polishSoftFlagYellowMossCrestMaterials(on: root)
    }

    private static func addIWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagYellowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWGStems(on root: SCNNode) {
        if root.childNode(withName: "htIWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagYellowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagYellowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWGBees(on root: SCNNode) {
        if root.childNode(withName: "htIWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagYellowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWGDew(on root: SCNNode) {
        if root.childNode(withName: "htIWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagYellowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagYellowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagYellowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWGStone(on root: SCNNode) {
        if root.childNode(withName: "htIWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagYellowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagYellowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagYellowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWGBase(on root: SCNNode) {
        if root.childNode(withName: "htIWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagYellowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagYellowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagYellowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
