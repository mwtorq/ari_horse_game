import SceneKit
import UIKit

/// Soft HT SoftPineBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPineBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPioBlooms(on: root)
        addPioStems(on: root)
        addPioLeaves(on: root)
        addPioBees(on: root)
        addPioDew(on: root)
        addPioGrass(on: root)
        addPioButterfly(on: root)
        addPioStone(on: root)
        addPioSoil(on: root)
        addPioCloth(on: root)
        addPioBase(on: root)
        addPioShadow(on: root)
        polishSoftPineBoleteCrestMaterials(on: root)
    }

    private static func addPioBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPioBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPineBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPioStems(on root: SCNNode) {
        if root.childNode(withName: "htPioStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPineBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPioLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPioLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPineBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPioBees(on root: SCNNode) {
        if root.childNode(withName: "htPioBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPineBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPioDew(on root: SCNNode) {
        if root.childNode(withName: "htPioDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPineBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPioGrass(on root: SCNNode) {
        if root.childNode(withName: "htPioGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPineBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPioButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPioButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPineBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPioStone(on root: SCNNode) {
        if root.childNode(withName: "htPioStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPineBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPioSoil(on root: SCNNode) {
        if root.childNode(withName: "htPioSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPineBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPioCloth(on root: SCNNode) {
        if root.childNode(withName: "htPioCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPineBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPioBase(on root: SCNNode) {
        if root.childNode(withName: "htPioBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPineBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPioShadow(on root: SCNNode) {
        if root.childNode(withName: "htPioShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPioShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPineBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPineBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
