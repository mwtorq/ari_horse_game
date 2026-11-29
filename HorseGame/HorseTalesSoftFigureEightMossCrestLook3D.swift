import SceneKit
import UIKit

/// Soft HT SoftFigureEightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFigureEightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWLBlooms(on: root)
        addAWLStems(on: root)
        addAWLLeaves(on: root)
        addAWLBees(on: root)
        addAWLDew(on: root)
        addAWLGrass(on: root)
        addAWLButterfly(on: root)
        addAWLStone(on: root)
        addAWLSoil(on: root)
        addAWLCloth(on: root)
        addAWLBase(on: root)
        addAWLShadow(on: root)
        polishSoftFigureEightMossCrestMaterials(on: root)
    }

    private static func addAWLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFigureEightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWLStems(on root: SCNNode) {
        if root.childNode(withName: "htAWLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFigureEightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFigureEightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWLBees(on root: SCNNode) {
        if root.childNode(withName: "htAWLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFigureEightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWLDew(on root: SCNNode) {
        if root.childNode(withName: "htAWLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFigureEightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFigureEightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFigureEightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWLStone(on root: SCNNode) {
        if root.childNode(withName: "htAWLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFigureEightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigureEightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigureEightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWLBase(on root: SCNNode) {
        if root.childNode(withName: "htAWLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigureEightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigureEightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFigureEightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
