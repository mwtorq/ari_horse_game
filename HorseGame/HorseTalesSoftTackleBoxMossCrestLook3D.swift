import SceneKit
import UIKit

/// Soft HT SoftTackleBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackleBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCmyBlooms(on: root)
        addCmyStems(on: root)
        addCmyLeaves(on: root)
        addCmyBees(on: root)
        addCmyDew(on: root)
        addCmyGrass(on: root)
        addCmyButterfly(on: root)
        addCmyStone(on: root)
        addCmySoil(on: root)
        addCmyCloth(on: root)
        addCmyBase(on: root)
        addCmyShadow(on: root)
        polishSoftTackleBoxMossCrestMaterials(on: root)
    }

    private static func addCmyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackleBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmyStems(on root: SCNNode) {
        if root.childNode(withName: "htCmyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackleBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackleBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmyBees(on root: SCNNode) {
        if root.childNode(withName: "htCmyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackleBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmyDew(on root: SCNNode) {
        if root.childNode(withName: "htCmyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackleBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmyGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackleBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackleBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmyStone(on root: SCNNode) {
        if root.childNode(withName: "htCmyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackleBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmySoil(on root: SCNNode) {
        if root.childNode(withName: "htCmySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmySoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackleBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmyCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackleBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmyBase(on root: SCNNode) {
        if root.childNode(withName: "htCmyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackleBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmyShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmyShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTackleBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackleBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
