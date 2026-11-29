import SceneKit
import UIKit

/// Soft HT SoftFoalBlanketBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalBlanketBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZOBlooms(on: root)
        addFZOStems(on: root)
        addFZOLeaves(on: root)
        addFZOBees(on: root)
        addFZODew(on: root)
        addFZOGrass(on: root)
        addFZOButterfly(on: root)
        addFZOStone(on: root)
        addFZOSoil(on: root)
        addFZOCloth(on: root)
        addFZOBase(on: root)
        addFZOShadow(on: root)
        polishSoftFoalBlanketBarnMossCrestMaterials(on: root)
    }

    private static func addFZOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalBlanketBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZOStems(on root: SCNNode) {
        if root.childNode(withName: "htFZOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalBlanketBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalBlanketBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZOBees(on root: SCNNode) {
        if root.childNode(withName: "htFZOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalBlanketBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZODew(on root: SCNNode) {
        if root.childNode(withName: "htFZODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalBlanketBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalBlanketBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalBlanketBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZOStone(on root: SCNNode) {
        if root.childNode(withName: "htFZOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalBlanketBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoalBlanketBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoalBlanketBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZOBase(on root: SCNNode) {
        if root.childNode(withName: "htFZOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoalBlanketBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoalBlanketBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalBlanketBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
