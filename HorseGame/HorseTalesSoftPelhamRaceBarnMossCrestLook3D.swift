import SceneKit
import UIKit

/// Soft HT SoftPelhamRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPelhamRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLPBlooms(on: root)
        addGLPStems(on: root)
        addGLPLeaves(on: root)
        addGLPBees(on: root)
        addGLPDew(on: root)
        addGLPGrass(on: root)
        addGLPButterfly(on: root)
        addGLPStone(on: root)
        addGLPSoil(on: root)
        addGLPCloth(on: root)
        addGLPBase(on: root)
        addGLPShadow(on: root)
        polishSoftPelhamRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGLPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPelhamRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLPStems(on root: SCNNode) {
        if root.childNode(withName: "htGLPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPelhamRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPelhamRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLPBees(on root: SCNNode) {
        if root.childNode(withName: "htGLPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPelhamRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLPDew(on root: SCNNode) {
        if root.childNode(withName: "htGLPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPelhamRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPelhamRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPelhamRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLPStone(on root: SCNNode) {
        if root.childNode(withName: "htGLPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPelhamRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPelhamRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPelhamRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLPBase(on root: SCNNode) {
        if root.childNode(withName: "htGLPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPelhamRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPelhamRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPelhamRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
