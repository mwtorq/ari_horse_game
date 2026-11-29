import SceneKit
import UIKit

/// Soft HT SoftRibbonDanceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonDanceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEneBlooms(on: root)
        addEneStems(on: root)
        addEneLeaves(on: root)
        addEneBees(on: root)
        addEneDew(on: root)
        addEneGrass(on: root)
        addEneButterfly(on: root)
        addEneStone(on: root)
        addEneSoil(on: root)
        addEneCloth(on: root)
        addEneBase(on: root)
        addEneShadow(on: root)
        polishSoftRibbonDanceMossCrestMaterials(on: root)
    }

    private static func addEneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonDanceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEneStems(on root: SCNNode) {
        if root.childNode(withName: "htEneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonDanceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonDanceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEneBees(on root: SCNNode) {
        if root.childNode(withName: "htEneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonDanceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEneDew(on root: SCNNode) {
        if root.childNode(withName: "htEneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonDanceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEneGrass(on root: SCNNode) {
        if root.childNode(withName: "htEneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonDanceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonDanceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEneStone(on root: SCNNode) {
        if root.childNode(withName: "htEneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonDanceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEneSoil(on root: SCNNode) {
        if root.childNode(withName: "htEneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonDanceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEneCloth(on root: SCNNode) {
        if root.childNode(withName: "htEneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonDanceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEneBase(on root: SCNNode) {
        if root.childNode(withName: "htEneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonDanceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEneShadow(on root: SCNNode) {
        if root.childNode(withName: "htEneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEneShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonDanceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonDanceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
