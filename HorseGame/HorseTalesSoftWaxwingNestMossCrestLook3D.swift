import SceneKit
import UIKit

/// Soft HT SoftWaxwingNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaxwingNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIZBlooms(on: root)
        addBIZStems(on: root)
        addBIZLeaves(on: root)
        addBIZBees(on: root)
        addBIZDew(on: root)
        addBIZGrass(on: root)
        addBIZButterfly(on: root)
        addBIZStone(on: root)
        addBIZSoil(on: root)
        addBIZCloth(on: root)
        addBIZBase(on: root)
        addBIZShadow(on: root)
        polishSoftWaxwingNestMossCrestMaterials(on: root)
    }

    private static func addBIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaxwingNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIZStems(on root: SCNNode) {
        if root.childNode(withName: "htBIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaxwingNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaxwingNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIZBees(on root: SCNNode) {
        if root.childNode(withName: "htBIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaxwingNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIZDew(on root: SCNNode) {
        if root.childNode(withName: "htBIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaxwingNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaxwingNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaxwingNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIZStone(on root: SCNNode) {
        if root.childNode(withName: "htBIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaxwingNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaxwingNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaxwingNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIZBase(on root: SCNNode) {
        if root.childNode(withName: "htBIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaxwingNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaxwingNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaxwingNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
