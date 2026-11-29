import SceneKit
import UIKit

/// Soft HT SoftWreathTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFGBlooms(on: root)
        addJFGStems(on: root)
        addJFGLeaves(on: root)
        addJFGBees(on: root)
        addJFGDew(on: root)
        addJFGGrass(on: root)
        addJFGButterfly(on: root)
        addJFGStone(on: root)
        addJFGSoil(on: root)
        addJFGCloth(on: root)
        addJFGBase(on: root)
        addJFGShadow(on: root)
        polishSoftWreathTagBarnMossCrestMaterials(on: root)
    }

    private static func addJFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFGStems(on root: SCNNode) {
        if root.childNode(withName: "htJFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFGBees(on root: SCNNode) {
        if root.childNode(withName: "htJFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFGDew(on root: SCNNode) {
        if root.childNode(withName: "htJFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFGStone(on root: SCNNode) {
        if root.childNode(withName: "htJFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFGBase(on root: SCNNode) {
        if root.childNode(withName: "htJFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
