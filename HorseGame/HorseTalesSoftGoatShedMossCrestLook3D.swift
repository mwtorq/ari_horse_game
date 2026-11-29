import SceneKit
import UIKit

/// Soft HT SoftGoatShedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoatShedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASGBlooms(on: root)
        addASGStems(on: root)
        addASGLeaves(on: root)
        addASGBees(on: root)
        addASGDew(on: root)
        addASGGrass(on: root)
        addASGButterfly(on: root)
        addASGStone(on: root)
        addASGSoil(on: root)
        addASGCloth(on: root)
        addASGBase(on: root)
        addASGShadow(on: root)
        polishSoftGoatShedMossCrestMaterials(on: root)
    }

    private static func addASGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoatShedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASGStems(on root: SCNNode) {
        if root.childNode(withName: "htASGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoatShedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoatShedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASGBees(on root: SCNNode) {
        if root.childNode(withName: "htASGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoatShedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASGDew(on root: SCNNode) {
        if root.childNode(withName: "htASGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoatShedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASGGrass(on root: SCNNode) {
        if root.childNode(withName: "htASGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoatShedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoatShedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASGStone(on root: SCNNode) {
        if root.childNode(withName: "htASGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoatShedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASGSoil(on root: SCNNode) {
        if root.childNode(withName: "htASGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoatShedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASGCloth(on root: SCNNode) {
        if root.childNode(withName: "htASGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoatShedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASGBase(on root: SCNNode) {
        if root.childNode(withName: "htASGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoatShedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASGShadow(on root: SCNNode) {
        if root.childNode(withName: "htASGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoatShedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoatShedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
