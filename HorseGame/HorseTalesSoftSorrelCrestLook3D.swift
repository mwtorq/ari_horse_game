import SceneKit
import UIKit

/// Soft HT SoftSorrelCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSorrelCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSosBlooms(on: root)
        addSosStems(on: root)
        addSosLeaves(on: root)
        addSosBees(on: root)
        addSosDew(on: root)
        addSosGrass(on: root)
        addSosButterfly(on: root)
        addSosStone(on: root)
        addSosSoil(on: root)
        addSosCloth(on: root)
        addSosBase(on: root)
        addSosShadow(on: root)
        polishSoftSorrelCrestMaterials(on: root)
    }

    private static func addSosBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSosBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSorrelCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSosStems(on root: SCNNode) {
        if root.childNode(withName: "htSosStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSorrelCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSosLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSosLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSorrelCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSosBees(on root: SCNNode) {
        if root.childNode(withName: "htSosBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSorrelCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSosDew(on root: SCNNode) {
        if root.childNode(withName: "htSosDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSorrelCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSosGrass(on root: SCNNode) {
        if root.childNode(withName: "htSosGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSorrelCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSosButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSosButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSorrelCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSosStone(on root: SCNNode) {
        if root.childNode(withName: "htSosStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSorrelCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSosSoil(on root: SCNNode) {
        if root.childNode(withName: "htSosSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSorrelCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSosCloth(on root: SCNNode) {
        if root.childNode(withName: "htSosCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSorrelCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSosBase(on root: SCNNode) {
        if root.childNode(withName: "htSosBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSorrelCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSosShadow(on root: SCNNode) {
        if root.childNode(withName: "htSosShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSosShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSorrelCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSorrelCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
