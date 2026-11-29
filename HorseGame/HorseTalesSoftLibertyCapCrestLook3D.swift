import SceneKit
import UIKit

/// Soft HT SoftLibertyCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLibertyCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUooBlooms(on: root)
        addUooStems(on: root)
        addUooLeaves(on: root)
        addUooBees(on: root)
        addUooDew(on: root)
        addUooGrass(on: root)
        addUooButterfly(on: root)
        addUooStone(on: root)
        addUooSoil(on: root)
        addUooCloth(on: root)
        addUooBase(on: root)
        addUooShadow(on: root)
        polishSoftLibertyCapCrestMaterials(on: root)
    }

    private static func addUooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLibertyCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUooStems(on root: SCNNode) {
        if root.childNode(withName: "htUooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLibertyCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLibertyCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUooBees(on root: SCNNode) {
        if root.childNode(withName: "htUooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLibertyCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUooDew(on root: SCNNode) {
        if root.childNode(withName: "htUooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLibertyCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUooGrass(on root: SCNNode) {
        if root.childNode(withName: "htUooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLibertyCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLibertyCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUooStone(on root: SCNNode) {
        if root.childNode(withName: "htUooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLibertyCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUooSoil(on root: SCNNode) {
        if root.childNode(withName: "htUooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLibertyCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUooCloth(on root: SCNNode) {
        if root.childNode(withName: "htUooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLibertyCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUooBase(on root: SCNNode) {
        if root.childNode(withName: "htUooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLibertyCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUooShadow(on root: SCNNode) {
        if root.childNode(withName: "htUooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUooShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLibertyCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLibertyCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
