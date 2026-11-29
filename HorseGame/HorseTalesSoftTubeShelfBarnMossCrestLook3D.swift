import SceneKit
import UIKit

/// Soft HT SoftTubeShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRRBlooms(on: root)
        addJRRStems(on: root)
        addJRRLeaves(on: root)
        addJRRBees(on: root)
        addJRRDew(on: root)
        addJRRGrass(on: root)
        addJRRButterfly(on: root)
        addJRRStone(on: root)
        addJRRSoil(on: root)
        addJRRCloth(on: root)
        addJRRBase(on: root)
        addJRRShadow(on: root)
        polishSoftTubeShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJRRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRRStems(on root: SCNNode) {
        if root.childNode(withName: "htJRRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRRBees(on root: SCNNode) {
        if root.childNode(withName: "htJRRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRRDew(on root: SCNNode) {
        if root.childNode(withName: "htJRRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRRStone(on root: SCNNode) {
        if root.childNode(withName: "htJRRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRRBase(on root: SCNNode) {
        if root.childNode(withName: "htJRRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
