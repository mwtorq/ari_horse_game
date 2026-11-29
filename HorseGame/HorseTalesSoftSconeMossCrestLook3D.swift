import SceneKit
import UIKit

/// Soft HT SoftSconeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSconeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNnaBlooms(on: root)
        addNnaStems(on: root)
        addNnaLeaves(on: root)
        addNnaBees(on: root)
        addNnaDew(on: root)
        addNnaGrass(on: root)
        addNnaButterfly(on: root)
        addNnaStone(on: root)
        addNnaSoil(on: root)
        addNnaCloth(on: root)
        addNnaBase(on: root)
        addNnaShadow(on: root)
        polishSoftSconeMossCrestMaterials(on: root)
    }

    private static func addNnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSconeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNnaStems(on root: SCNNode) {
        if root.childNode(withName: "htNnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSconeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSconeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNnaBees(on root: SCNNode) {
        if root.childNode(withName: "htNnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSconeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNnaDew(on root: SCNNode) {
        if root.childNode(withName: "htNnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSconeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htNnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSconeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSconeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNnaStone(on root: SCNNode) {
        if root.childNode(withName: "htNnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSconeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htNnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSconeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htNnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSconeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNnaBase(on root: SCNNode) {
        if root.childNode(withName: "htNnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSconeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htNnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnaShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSconeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSconeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
