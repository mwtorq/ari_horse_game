import SceneKit
import UIKit

/// Soft HT SoftSouthernWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSouthernWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSoxBlooms(on: root)
        addSoxStems(on: root)
        addSoxLeaves(on: root)
        addSoxBees(on: root)
        addSoxDew(on: root)
        addSoxGrass(on: root)
        addSoxButterfly(on: root)
        addSoxStone(on: root)
        addSoxSoil(on: root)
        addSoxCloth(on: root)
        addSoxBase(on: root)
        addSoxShadow(on: root)
        polishSoftSouthernWheatCrestMaterials(on: root)
    }

    private static func addSoxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSoxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSouthernWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSoxStems(on root: SCNNode) {
        if root.childNode(withName: "htSoxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSouthernWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSoxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSoxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSouthernWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSoxBees(on root: SCNNode) {
        if root.childNode(withName: "htSoxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSouthernWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSoxDew(on root: SCNNode) {
        if root.childNode(withName: "htSoxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSouthernWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSoxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSoxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSouthernWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSoxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSoxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSouthernWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSoxStone(on root: SCNNode) {
        if root.childNode(withName: "htSoxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSouthernWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSoxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSoxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSouthernWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSoxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSoxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSouthernWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSoxBase(on root: SCNNode) {
        if root.childNode(withName: "htSoxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSouthernWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSoxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSoxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSoxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSouthernWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSouthernWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
