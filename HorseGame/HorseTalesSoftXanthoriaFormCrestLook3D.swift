import SceneKit
import UIKit

/// Soft HT SoftXanthoriaFormCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXanthoriaFormCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDgwBlooms(on: root)
        addDgwStems(on: root)
        addDgwLeaves(on: root)
        addDgwBees(on: root)
        addDgwDew(on: root)
        addDgwGrass(on: root)
        addDgwButterfly(on: root)
        addDgwStone(on: root)
        addDgwSoil(on: root)
        addDgwCloth(on: root)
        addDgwBase(on: root)
        addDgwShadow(on: root)
        polishSoftXanthoriaFormCrestMaterials(on: root)
    }

    private static func addDgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softXanthoriaFormCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDgwStems(on root: SCNNode) {
        if root.childNode(withName: "htDgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softXanthoriaFormCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softXanthoriaFormCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDgwBees(on root: SCNNode) {
        if root.childNode(withName: "htDgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softXanthoriaFormCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDgwDew(on root: SCNNode) {
        if root.childNode(withName: "htDgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softXanthoriaFormCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softXanthoriaFormCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softXanthoriaFormCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDgwStone(on root: SCNNode) {
        if root.childNode(withName: "htDgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softXanthoriaFormCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXanthoriaFormCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXanthoriaFormCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDgwBase(on root: SCNNode) {
        if root.childNode(withName: "htDgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXanthoriaFormCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXanthoriaFormCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXanthoriaFormCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
