import SceneKit
import UIKit

/// Soft HT SoftReinRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLDBlooms(on: root)
        addGLDStems(on: root)
        addGLDLeaves(on: root)
        addGLDBees(on: root)
        addGLDDew(on: root)
        addGLDGrass(on: root)
        addGLDButterfly(on: root)
        addGLDStone(on: root)
        addGLDSoil(on: root)
        addGLDCloth(on: root)
        addGLDBase(on: root)
        addGLDShadow(on: root)
        polishSoftReinRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGLDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLDStems(on root: SCNNode) {
        if root.childNode(withName: "htGLDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLDBees(on root: SCNNode) {
        if root.childNode(withName: "htGLDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLDDew(on root: SCNNode) {
        if root.childNode(withName: "htGLDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLDStone(on root: SCNNode) {
        if root.childNode(withName: "htGLDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLDBase(on root: SCNNode) {
        if root.childNode(withName: "htGLDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
