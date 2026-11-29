import SceneKit
import UIKit

/// Soft HT SoftBitlessRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitlessRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLTBlooms(on: root)
        addGLTStems(on: root)
        addGLTLeaves(on: root)
        addGLTBees(on: root)
        addGLTDew(on: root)
        addGLTGrass(on: root)
        addGLTButterfly(on: root)
        addGLTStone(on: root)
        addGLTSoil(on: root)
        addGLTCloth(on: root)
        addGLTBase(on: root)
        addGLTShadow(on: root)
        polishSoftBitlessRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGLTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitlessRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLTStems(on root: SCNNode) {
        if root.childNode(withName: "htGLTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitlessRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitlessRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLTBees(on root: SCNNode) {
        if root.childNode(withName: "htGLTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitlessRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLTDew(on root: SCNNode) {
        if root.childNode(withName: "htGLTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitlessRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitlessRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitlessRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLTStone(on root: SCNNode) {
        if root.childNode(withName: "htGLTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitlessRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitlessRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitlessRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLTBase(on root: SCNNode) {
        if root.childNode(withName: "htGLTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitlessRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitlessRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitlessRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
