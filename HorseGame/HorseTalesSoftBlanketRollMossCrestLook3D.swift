import SceneKit
import UIKit

/// Soft HT SoftBlanketRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRIBlooms(on: root)
        addHRIStems(on: root)
        addHRILeaves(on: root)
        addHRIBees(on: root)
        addHRIDew(on: root)
        addHRIGrass(on: root)
        addHRIButterfly(on: root)
        addHRIStone(on: root)
        addHRISoil(on: root)
        addHRICloth(on: root)
        addHRIBase(on: root)
        addHRIShadow(on: root)
        polishSoftBlanketRollMossCrestMaterials(on: root)
    }

    private static func addHRIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRIStems(on root: SCNNode) {
        if root.childNode(withName: "htHRIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRIBees(on root: SCNNode) {
        if root.childNode(withName: "htHRIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRIDew(on root: SCNNode) {
        if root.childNode(withName: "htHRIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRIStone(on root: SCNNode) {
        if root.childNode(withName: "htHRIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRISoil(on root: SCNNode) {
        if root.childNode(withName: "htHRISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRICloth(on root: SCNNode) {
        if root.childNode(withName: "htHRICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRIBase(on root: SCNNode) {
        if root.childNode(withName: "htHRIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
