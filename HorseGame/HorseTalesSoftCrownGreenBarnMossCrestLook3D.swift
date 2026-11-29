import SceneKit
import UIKit

/// Soft HT SoftCrownGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGFBlooms(on: root)
        addJGFStems(on: root)
        addJGFLeaves(on: root)
        addJGFBees(on: root)
        addJGFDew(on: root)
        addJGFGrass(on: root)
        addJGFButterfly(on: root)
        addJGFStone(on: root)
        addJGFSoil(on: root)
        addJGFCloth(on: root)
        addJGFBase(on: root)
        addJGFShadow(on: root)
        polishSoftCrownGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGFStems(on root: SCNNode) {
        if root.childNode(withName: "htJGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGFBees(on root: SCNNode) {
        if root.childNode(withName: "htJGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGFDew(on root: SCNNode) {
        if root.childNode(withName: "htJGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGFStone(on root: SCNNode) {
        if root.childNode(withName: "htJGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGFBase(on root: SCNNode) {
        if root.childNode(withName: "htJGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
