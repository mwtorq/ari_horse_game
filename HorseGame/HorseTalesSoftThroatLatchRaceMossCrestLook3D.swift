import SceneKit
import UIKit

/// Soft HT SoftThroatLatchRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThroatLatchRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLZBlooms(on: root)
        addGLZStems(on: root)
        addGLZLeaves(on: root)
        addGLZBees(on: root)
        addGLZDew(on: root)
        addGLZGrass(on: root)
        addGLZButterfly(on: root)
        addGLZStone(on: root)
        addGLZSoil(on: root)
        addGLZCloth(on: root)
        addGLZBase(on: root)
        addGLZShadow(on: root)
        polishSoftThroatLatchRaceMossCrestMaterials(on: root)
    }

    private static func addGLZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThroatLatchRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLZStems(on root: SCNNode) {
        if root.childNode(withName: "htGLZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThroatLatchRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThroatLatchRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLZBees(on root: SCNNode) {
        if root.childNode(withName: "htGLZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThroatLatchRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLZDew(on root: SCNNode) {
        if root.childNode(withName: "htGLZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThroatLatchRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThroatLatchRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThroatLatchRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLZStone(on root: SCNNode) {
        if root.childNode(withName: "htGLZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThroatLatchRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThroatLatchRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThroatLatchRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLZBase(on root: SCNNode) {
        if root.childNode(withName: "htGLZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThroatLatchRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThroatLatchRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThroatLatchRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
