import SceneKit
import UIKit

/// Soft HT SoftNarrowleaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNarrowleafLook3D {

    static func applyAll(on root: SCNNode) {
        addNrlBlooms(on: root)
        addNrlStems(on: root)
        addNrlLeaves(on: root)
        addNrlBees(on: root)
        addNrlDew(on: root)
        addNrlGrass(on: root)
        addNrlButterfly(on: root)
        addNrlStone(on: root)
        addNrlSoil(on: root)
        addNrlCloth(on: root)
        addNrlBase(on: root)
        addNrlShadow(on: root)
        polishSoftNarrowleafMaterials(on: root)
    }

    private static func addNrlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNrlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNarrowleafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrlStems(on root: SCNNode) {
        if root.childNode(withName: "htNrlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNarrowleafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNrlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNrlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNarrowleafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNrlBees(on root: SCNNode) {
        if root.childNode(withName: "htNrlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNarrowleafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrlDew(on root: SCNNode) {
        if root.childNode(withName: "htNrlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNarrowleafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNrlGrass(on root: SCNNode) {
        if root.childNode(withName: "htNrlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNarrowleafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNrlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNrlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNarrowleafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrlStone(on root: SCNNode) {
        if root.childNode(withName: "htNrlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNarrowleafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNrlSoil(on root: SCNNode) {
        if root.childNode(withName: "htNrlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNarrowleafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrlCloth(on root: SCNNode) {
        if root.childNode(withName: "htNrlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNarrowleafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrlBase(on root: SCNNode) {
        if root.childNode(withName: "htNrlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNarrowleafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrlShadow(on root: SCNNode) {
        if root.childNode(withName: "htNrlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNarrowleafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNarrowleafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
