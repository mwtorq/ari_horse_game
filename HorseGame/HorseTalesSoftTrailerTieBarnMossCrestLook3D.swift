import SceneKit
import UIKit

/// Soft HT SoftTrailerTieBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerTieBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRDBlooms(on: root)
        addFRDStems(on: root)
        addFRDLeaves(on: root)
        addFRDBees(on: root)
        addFRDDew(on: root)
        addFRDGrass(on: root)
        addFRDButterfly(on: root)
        addFRDStone(on: root)
        addFRDSoil(on: root)
        addFRDCloth(on: root)
        addFRDBase(on: root)
        addFRDShadow(on: root)
        polishSoftTrailerTieBarnMossCrestMaterials(on: root)
    }

    private static func addFRDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerTieBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRDStems(on root: SCNNode) {
        if root.childNode(withName: "htFRDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerTieBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerTieBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRDBees(on root: SCNNode) {
        if root.childNode(withName: "htFRDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerTieBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRDDew(on root: SCNNode) {
        if root.childNode(withName: "htFRDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerTieBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerTieBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerTieBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRDStone(on root: SCNNode) {
        if root.childNode(withName: "htFRDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerTieBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerTieBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerTieBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRDBase(on root: SCNNode) {
        if root.childNode(withName: "htFRDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerTieBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerTieBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerTieBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
