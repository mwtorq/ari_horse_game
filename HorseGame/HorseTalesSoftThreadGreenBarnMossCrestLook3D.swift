import SceneKit
import UIKit

/// Soft HT SoftThreadGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYRBlooms(on: root)
        addJYRStems(on: root)
        addJYRLeaves(on: root)
        addJYRBees(on: root)
        addJYRDew(on: root)
        addJYRGrass(on: root)
        addJYRButterfly(on: root)
        addJYRStone(on: root)
        addJYRSoil(on: root)
        addJYRCloth(on: root)
        addJYRBase(on: root)
        addJYRShadow(on: root)
        polishSoftThreadGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJYRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYRStems(on root: SCNNode) {
        if root.childNode(withName: "htJYRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYRBees(on root: SCNNode) {
        if root.childNode(withName: "htJYRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYRDew(on root: SCNNode) {
        if root.childNode(withName: "htJYRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYRStone(on root: SCNNode) {
        if root.childNode(withName: "htJYRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYRBase(on root: SCNNode) {
        if root.childNode(withName: "htJYRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
