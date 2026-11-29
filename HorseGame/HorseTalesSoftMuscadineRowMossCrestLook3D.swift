import SceneKit
import UIKit

/// Soft HT SoftMuscadineRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMuscadineRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMEBlooms(on: root)
        addAMEStems(on: root)
        addAMELeaves(on: root)
        addAMEBees(on: root)
        addAMEDew(on: root)
        addAMEGrass(on: root)
        addAMEButterfly(on: root)
        addAMEStone(on: root)
        addAMESoil(on: root)
        addAMECloth(on: root)
        addAMEBase(on: root)
        addAMEShadow(on: root)
        polishSoftMuscadineRowMossCrestMaterials(on: root)
    }

    private static func addAMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMuscadineRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMEStems(on root: SCNNode) {
        if root.childNode(withName: "htAMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMuscadineRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMuscadineRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMEBees(on root: SCNNode) {
        if root.childNode(withName: "htAMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMuscadineRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMEDew(on root: SCNNode) {
        if root.childNode(withName: "htAMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMuscadineRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMuscadineRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMuscadineRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMEStone(on root: SCNNode) {
        if root.childNode(withName: "htAMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMuscadineRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMESoil(on root: SCNNode) {
        if root.childNode(withName: "htAMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMuscadineRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMECloth(on root: SCNNode) {
        if root.childNode(withName: "htAMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMuscadineRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMEBase(on root: SCNNode) {
        if root.childNode(withName: "htAMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMuscadineRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMuscadineRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMuscadineRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
