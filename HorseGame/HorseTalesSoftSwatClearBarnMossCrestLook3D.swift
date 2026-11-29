import SceneKit
import UIKit

/// Soft HT SoftSwatClearBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwatClearBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGGBlooms(on: root)
        addFGGStems(on: root)
        addFGGLeaves(on: root)
        addFGGBees(on: root)
        addFGGDew(on: root)
        addFGGGrass(on: root)
        addFGGButterfly(on: root)
        addFGGStone(on: root)
        addFGGSoil(on: root)
        addFGGCloth(on: root)
        addFGGBase(on: root)
        addFGGShadow(on: root)
        polishSoftSwatClearBarnMossCrestMaterials(on: root)
    }

    private static func addFGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwatClearBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGGStems(on root: SCNNode) {
        if root.childNode(withName: "htFGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwatClearBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwatClearBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGGBees(on root: SCNNode) {
        if root.childNode(withName: "htFGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwatClearBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGGDew(on root: SCNNode) {
        if root.childNode(withName: "htFGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwatClearBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwatClearBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwatClearBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGGStone(on root: SCNNode) {
        if root.childNode(withName: "htFGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwatClearBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwatClearBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwatClearBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGGBase(on root: SCNNode) {
        if root.childNode(withName: "htFGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwatClearBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwatClearBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwatClearBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
