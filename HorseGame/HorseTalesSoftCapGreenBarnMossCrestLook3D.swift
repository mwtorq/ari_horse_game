import SceneKit
import UIKit

/// Soft HT SoftCapGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWFBlooms(on: root)
        addJWFStems(on: root)
        addJWFLeaves(on: root)
        addJWFBees(on: root)
        addJWFDew(on: root)
        addJWFGrass(on: root)
        addJWFButterfly(on: root)
        addJWFStone(on: root)
        addJWFSoil(on: root)
        addJWFCloth(on: root)
        addJWFBase(on: root)
        addJWFShadow(on: root)
        polishSoftCapGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWFStems(on root: SCNNode) {
        if root.childNode(withName: "htJWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWFBees(on root: SCNNode) {
        if root.childNode(withName: "htJWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWFDew(on root: SCNNode) {
        if root.childNode(withName: "htJWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWFStone(on root: SCNNode) {
        if root.childNode(withName: "htJWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWFBase(on root: SCNNode) {
        if root.childNode(withName: "htJWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
