import SceneKit
import UIKit

/// Soft HT SoftRhizocarponCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRhizocarponCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUgwBlooms(on: root)
        addUgwStems(on: root)
        addUgwLeaves(on: root)
        addUgwBees(on: root)
        addUgwDew(on: root)
        addUgwGrass(on: root)
        addUgwButterfly(on: root)
        addUgwStone(on: root)
        addUgwSoil(on: root)
        addUgwCloth(on: root)
        addUgwBase(on: root)
        addUgwShadow(on: root)
        polishSoftRhizocarponCrestMaterials(on: root)
    }

    private static func addUgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRhizocarponCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUgwStems(on root: SCNNode) {
        if root.childNode(withName: "htUgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRhizocarponCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRhizocarponCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUgwBees(on root: SCNNode) {
        if root.childNode(withName: "htUgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRhizocarponCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUgwDew(on root: SCNNode) {
        if root.childNode(withName: "htUgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRhizocarponCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htUgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRhizocarponCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRhizocarponCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUgwStone(on root: SCNNode) {
        if root.childNode(withName: "htUgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRhizocarponCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htUgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRhizocarponCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htUgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRhizocarponCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUgwBase(on root: SCNNode) {
        if root.childNode(withName: "htUgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRhizocarponCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htUgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUgwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRhizocarponCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRhizocarponCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
