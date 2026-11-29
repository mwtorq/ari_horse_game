import SceneKit
import UIKit

/// Soft HT SoftFireflyJarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFireflyJarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZhuBlooms(on: root)
        addZhuStems(on: root)
        addZhuLeaves(on: root)
        addZhuBees(on: root)
        addZhuDew(on: root)
        addZhuGrass(on: root)
        addZhuButterfly(on: root)
        addZhuStone(on: root)
        addZhuSoil(on: root)
        addZhuCloth(on: root)
        addZhuBase(on: root)
        addZhuShadow(on: root)
        polishSoftFireflyJarMossCrestMaterials(on: root)
    }

    private static func addZhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFireflyJarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZhuStems(on root: SCNNode) {
        if root.childNode(withName: "htZhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFireflyJarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFireflyJarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZhuBees(on root: SCNNode) {
        if root.childNode(withName: "htZhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFireflyJarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZhuDew(on root: SCNNode) {
        if root.childNode(withName: "htZhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFireflyJarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htZhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFireflyJarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFireflyJarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZhuStone(on root: SCNNode) {
        if root.childNode(withName: "htZhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFireflyJarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htZhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFireflyJarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htZhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFireflyJarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZhuBase(on root: SCNNode) {
        if root.childNode(withName: "htZhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFireflyJarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htZhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZhuShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFireflyJarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFireflyJarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
