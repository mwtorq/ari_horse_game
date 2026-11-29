import SceneKit
import UIKit

/// Soft HT SoftDashBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDashBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRdwBlooms(on: root)
        addRdwStems(on: root)
        addRdwLeaves(on: root)
        addRdwBees(on: root)
        addRdwDew(on: root)
        addRdwGrass(on: root)
        addRdwButterfly(on: root)
        addRdwStone(on: root)
        addRdwSoil(on: root)
        addRdwCloth(on: root)
        addRdwBase(on: root)
        addRdwShadow(on: root)
        polishSoftDashBoardMossCrestMaterials(on: root)
    }

    private static func addRdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDashBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRdwStems(on root: SCNNode) {
        if root.childNode(withName: "htRdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDashBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDashBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRdwBees(on root: SCNNode) {
        if root.childNode(withName: "htRdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDashBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRdwDew(on root: SCNNode) {
        if root.childNode(withName: "htRdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDashBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDashBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDashBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRdwStone(on root: SCNNode) {
        if root.childNode(withName: "htRdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDashBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDashBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDashBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRdwBase(on root: SCNNode) {
        if root.childNode(withName: "htRdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDashBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDashBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDashBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
