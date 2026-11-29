import SceneKit
import UIKit

/// Soft HT SoftTestIndicatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTestIndicatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFQBlooms(on: root)
        addEFQStems(on: root)
        addEFQLeaves(on: root)
        addEFQBees(on: root)
        addEFQDew(on: root)
        addEFQGrass(on: root)
        addEFQButterfly(on: root)
        addEFQStone(on: root)
        addEFQSoil(on: root)
        addEFQCloth(on: root)
        addEFQBase(on: root)
        addEFQShadow(on: root)
        polishSoftTestIndicatorMossCrestMaterials(on: root)
    }

    private static func addEFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTestIndicatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFQStems(on root: SCNNode) {
        if root.childNode(withName: "htEFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTestIndicatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTestIndicatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFQBees(on root: SCNNode) {
        if root.childNode(withName: "htEFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTestIndicatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFQDew(on root: SCNNode) {
        if root.childNode(withName: "htEFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTestIndicatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTestIndicatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTestIndicatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFQStone(on root: SCNNode) {
        if root.childNode(withName: "htEFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTestIndicatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTestIndicatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTestIndicatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFQBase(on root: SCNNode) {
        if root.childNode(withName: "htEFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTestIndicatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTestIndicatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTestIndicatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
