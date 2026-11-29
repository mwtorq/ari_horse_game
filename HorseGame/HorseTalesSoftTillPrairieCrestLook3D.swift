import SceneKit
import UIKit

/// Soft HT SoftTillPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTillPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTilBlooms(on: root)
        addTilStems(on: root)
        addTilLeaves(on: root)
        addTilBees(on: root)
        addTilDew(on: root)
        addTilGrass(on: root)
        addTilButterfly(on: root)
        addTilStone(on: root)
        addTilSoil(on: root)
        addTilCloth(on: root)
        addTilBase(on: root)
        addTilShadow(on: root)
        polishSoftTillPrairieCrestMaterials(on: root)
    }

    private static func addTilBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTilBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTillPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTilStems(on root: SCNNode) {
        if root.childNode(withName: "htTilStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTillPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTilLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTilLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTillPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTilBees(on root: SCNNode) {
        if root.childNode(withName: "htTilBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTillPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTilDew(on root: SCNNode) {
        if root.childNode(withName: "htTilDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTillPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTilGrass(on root: SCNNode) {
        if root.childNode(withName: "htTilGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTillPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTilButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTilButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTillPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTilStone(on root: SCNNode) {
        if root.childNode(withName: "htTilStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTillPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTilSoil(on root: SCNNode) {
        if root.childNode(withName: "htTilSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTillPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTilCloth(on root: SCNNode) {
        if root.childNode(withName: "htTilCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTillPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTilBase(on root: SCNNode) {
        if root.childNode(withName: "htTilBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTillPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTilShadow(on root: SCNNode) {
        if root.childNode(withName: "htTilShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTilShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTillPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTillPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
