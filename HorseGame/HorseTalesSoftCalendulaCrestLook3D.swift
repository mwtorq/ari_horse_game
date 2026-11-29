import SceneKit
import UIKit

/// Soft HT SoftCalendulaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalendulaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCaoBlooms(on: root)
        addCaoStems(on: root)
        addCaoLeaves(on: root)
        addCaoBees(on: root)
        addCaoDew(on: root)
        addCaoGrass(on: root)
        addCaoButterfly(on: root)
        addCaoStone(on: root)
        addCaoSoil(on: root)
        addCaoCloth(on: root)
        addCaoBase(on: root)
        addCaoShadow(on: root)
        polishSoftCalendulaCrestMaterials(on: root)
    }

    private static func addCaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalendulaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaoStems(on root: SCNNode) {
        if root.childNode(withName: "htCaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalendulaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalendulaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCaoBees(on root: SCNNode) {
        if root.childNode(withName: "htCaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalendulaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaoDew(on root: SCNNode) {
        if root.childNode(withName: "htCaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalendulaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htCaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalendulaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalendulaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCaoStone(on root: SCNNode) {
        if root.childNode(withName: "htCaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalendulaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htCaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalendulaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htCaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalendulaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaoBase(on root: SCNNode) {
        if root.childNode(withName: "htCaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalendulaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htCaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaoShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCalendulaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalendulaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
