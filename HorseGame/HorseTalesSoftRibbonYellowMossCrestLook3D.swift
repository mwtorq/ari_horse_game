import SceneKit
import UIKit

/// Soft HT SoftRibbonYellowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonYellowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINQBlooms(on: root)
        addINQStems(on: root)
        addINQLeaves(on: root)
        addINQBees(on: root)
        addINQDew(on: root)
        addINQGrass(on: root)
        addINQButterfly(on: root)
        addINQStone(on: root)
        addINQSoil(on: root)
        addINQCloth(on: root)
        addINQBase(on: root)
        addINQShadow(on: root)
        polishSoftRibbonYellowMossCrestMaterials(on: root)
    }

    private static func addINQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonYellowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINQStems(on root: SCNNode) {
        if root.childNode(withName: "htINQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonYellowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonYellowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINQBees(on root: SCNNode) {
        if root.childNode(withName: "htINQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonYellowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINQDew(on root: SCNNode) {
        if root.childNode(withName: "htINQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonYellowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINQGrass(on root: SCNNode) {
        if root.childNode(withName: "htINQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonYellowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonYellowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINQStone(on root: SCNNode) {
        if root.childNode(withName: "htINQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonYellowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINQSoil(on root: SCNNode) {
        if root.childNode(withName: "htINQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonYellowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINQCloth(on root: SCNNode) {
        if root.childNode(withName: "htINQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonYellowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINQBase(on root: SCNNode) {
        if root.childNode(withName: "htINQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonYellowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINQShadow(on root: SCNNode) {
        if root.childNode(withName: "htINQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRibbonYellowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonYellowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
