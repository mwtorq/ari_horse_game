import SceneKit
import UIKit

/// Soft HT SoftNewEnglandAsterCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNewEnglandAsterCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNecBlooms(on: root)
        addNecStems(on: root)
        addNecLeaves(on: root)
        addNecBees(on: root)
        addNecDew(on: root)
        addNecGrass(on: root)
        addNecButterfly(on: root)
        addNecStone(on: root)
        addNecSoil(on: root)
        addNecCloth(on: root)
        addNecBase(on: root)
        addNecShadow(on: root)
        polishSoftNewEnglandAsterCrestMaterials(on: root)
    }

    private static func addNecBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNecBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNewEnglandAsterCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNecStems(on root: SCNNode) {
        if root.childNode(withName: "htNecStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNewEnglandAsterCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNecLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNecLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNewEnglandAsterCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNecBees(on root: SCNNode) {
        if root.childNode(withName: "htNecBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNewEnglandAsterCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNecDew(on root: SCNNode) {
        if root.childNode(withName: "htNecDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNewEnglandAsterCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNecGrass(on root: SCNNode) {
        if root.childNode(withName: "htNecGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNewEnglandAsterCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNecButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNecButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNewEnglandAsterCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNecStone(on root: SCNNode) {
        if root.childNode(withName: "htNecStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNewEnglandAsterCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNecSoil(on root: SCNNode) {
        if root.childNode(withName: "htNecSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNewEnglandAsterCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNecCloth(on root: SCNNode) {
        if root.childNode(withName: "htNecCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNewEnglandAsterCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNecBase(on root: SCNNode) {
        if root.childNode(withName: "htNecBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNewEnglandAsterCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNecShadow(on root: SCNNode) {
        if root.childNode(withName: "htNecShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNecShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNewEnglandAsterCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNewEnglandAsterCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
