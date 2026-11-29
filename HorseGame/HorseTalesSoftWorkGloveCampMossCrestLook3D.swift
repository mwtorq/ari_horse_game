import SceneKit
import UIKit

/// Soft HT SoftWorkGloveCampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWorkGloveCampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWGBlooms(on: root)
        addFWGStems(on: root)
        addFWGLeaves(on: root)
        addFWGBees(on: root)
        addFWGDew(on: root)
        addFWGGrass(on: root)
        addFWGButterfly(on: root)
        addFWGStone(on: root)
        addFWGSoil(on: root)
        addFWGCloth(on: root)
        addFWGBase(on: root)
        addFWGShadow(on: root)
        polishSoftWorkGloveCampMossCrestMaterials(on: root)
    }

    private static func addFWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWorkGloveCampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWGStems(on root: SCNNode) {
        if root.childNode(withName: "htFWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWorkGloveCampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWorkGloveCampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWGBees(on root: SCNNode) {
        if root.childNode(withName: "htFWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWorkGloveCampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWGDew(on root: SCNNode) {
        if root.childNode(withName: "htFWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWorkGloveCampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWorkGloveCampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWorkGloveCampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWGStone(on root: SCNNode) {
        if root.childNode(withName: "htFWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWorkGloveCampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWorkGloveCampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWorkGloveCampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWGBase(on root: SCNNode) {
        if root.childNode(withName: "htFWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWorkGloveCampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWorkGloveCampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWorkGloveCampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
