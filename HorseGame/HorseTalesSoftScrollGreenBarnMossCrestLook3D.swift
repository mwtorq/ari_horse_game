import SceneKit
import UIKit

/// Soft HT SoftScrollGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIRBlooms(on: root)
        addJIRStems(on: root)
        addJIRLeaves(on: root)
        addJIRBees(on: root)
        addJIRDew(on: root)
        addJIRGrass(on: root)
        addJIRButterfly(on: root)
        addJIRStone(on: root)
        addJIRSoil(on: root)
        addJIRCloth(on: root)
        addJIRBase(on: root)
        addJIRShadow(on: root)
        polishSoftScrollGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIRStems(on root: SCNNode) {
        if root.childNode(withName: "htJIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIRBees(on root: SCNNode) {
        if root.childNode(withName: "htJIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIRDew(on root: SCNNode) {
        if root.childNode(withName: "htJIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIRStone(on root: SCNNode) {
        if root.childNode(withName: "htJIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIRBase(on root: SCNNode) {
        if root.childNode(withName: "htJIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
