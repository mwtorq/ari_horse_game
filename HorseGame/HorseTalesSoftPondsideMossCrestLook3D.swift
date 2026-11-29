import SceneKit
import UIKit

/// Soft HT SoftPondsideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPondsideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNpiBlooms(on: root)
        addNpiStems(on: root)
        addNpiLeaves(on: root)
        addNpiBees(on: root)
        addNpiDew(on: root)
        addNpiGrass(on: root)
        addNpiButterfly(on: root)
        addNpiStone(on: root)
        addNpiSoil(on: root)
        addNpiCloth(on: root)
        addNpiBase(on: root)
        addNpiShadow(on: root)
        polishSoftPondsideMossCrestMaterials(on: root)
    }

    private static func addNpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPondsideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNpiStems(on root: SCNNode) {
        if root.childNode(withName: "htNpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPondsideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPondsideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNpiBees(on root: SCNNode) {
        if root.childNode(withName: "htNpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPondsideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNpiDew(on root: SCNNode) {
        if root.childNode(withName: "htNpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPondsideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htNpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPondsideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPondsideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNpiStone(on root: SCNNode) {
        if root.childNode(withName: "htNpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPondsideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htNpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPondsideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htNpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPondsideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNpiBase(on root: SCNNode) {
        if root.childNode(withName: "htNpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPondsideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htNpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPondsideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPondsideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
