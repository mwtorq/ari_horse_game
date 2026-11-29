import SceneKit
import UIKit

/// Soft HT SoftShieldShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPFBlooms(on: root)
        addJPFStems(on: root)
        addJPFLeaves(on: root)
        addJPFBees(on: root)
        addJPFDew(on: root)
        addJPFGrass(on: root)
        addJPFButterfly(on: root)
        addJPFStone(on: root)
        addJPFSoil(on: root)
        addJPFCloth(on: root)
        addJPFBase(on: root)
        addJPFShadow(on: root)
        polishSoftShieldShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPFStems(on root: SCNNode) {
        if root.childNode(withName: "htJPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPFBees(on root: SCNNode) {
        if root.childNode(withName: "htJPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPFDew(on root: SCNNode) {
        if root.childNode(withName: "htJPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPFStone(on root: SCNNode) {
        if root.childNode(withName: "htJPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPFBase(on root: SCNNode) {
        if root.childNode(withName: "htJPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShieldShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
