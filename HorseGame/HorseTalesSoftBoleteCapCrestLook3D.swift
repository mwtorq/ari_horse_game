import SceneKit
import UIKit

/// Soft HT SoftBoleteCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoleteCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLccBlooms(on: root)
        addLccStems(on: root)
        addLccLeaves(on: root)
        addLccBees(on: root)
        addLccDew(on: root)
        addLccGrass(on: root)
        addLccButterfly(on: root)
        addLccStone(on: root)
        addLccSoil(on: root)
        addLccCloth(on: root)
        addLccBase(on: root)
        addLccShadow(on: root)
        polishSoftBoleteCapCrestMaterials(on: root)
    }

    private static func addLccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoleteCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLccStems(on root: SCNNode) {
        if root.childNode(withName: "htLccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoleteCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoleteCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLccBees(on root: SCNNode) {
        if root.childNode(withName: "htLccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoleteCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLccDew(on root: SCNNode) {
        if root.childNode(withName: "htLccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoleteCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLccGrass(on root: SCNNode) {
        if root.childNode(withName: "htLccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoleteCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoleteCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLccStone(on root: SCNNode) {
        if root.childNode(withName: "htLccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoleteCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLccSoil(on root: SCNNode) {
        if root.childNode(withName: "htLccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoleteCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLccCloth(on root: SCNNode) {
        if root.childNode(withName: "htLccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoleteCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLccBase(on root: SCNNode) {
        if root.childNode(withName: "htLccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoleteCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLccShadow(on root: SCNNode) {
        if root.childNode(withName: "htLccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLccShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoleteCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoleteCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
