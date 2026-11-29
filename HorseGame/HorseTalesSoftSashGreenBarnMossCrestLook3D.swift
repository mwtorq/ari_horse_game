import SceneKit
import UIKit

/// Soft HT SoftSashGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISRBlooms(on: root)
        addISRStems(on: root)
        addISRLeaves(on: root)
        addISRBees(on: root)
        addISRDew(on: root)
        addISRGrass(on: root)
        addISRButterfly(on: root)
        addISRStone(on: root)
        addISRSoil(on: root)
        addISRCloth(on: root)
        addISRBase(on: root)
        addISRShadow(on: root)
        polishSoftSashGreenBarnMossCrestMaterials(on: root)
    }

    private static func addISRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISRStems(on root: SCNNode) {
        if root.childNode(withName: "htISRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISRBees(on root: SCNNode) {
        if root.childNode(withName: "htISRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISRDew(on root: SCNNode) {
        if root.childNode(withName: "htISRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISRGrass(on root: SCNNode) {
        if root.childNode(withName: "htISRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISRStone(on root: SCNNode) {
        if root.childNode(withName: "htISRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISRSoil(on root: SCNNode) {
        if root.childNode(withName: "htISRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISRCloth(on root: SCNNode) {
        if root.childNode(withName: "htISRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISRBase(on root: SCNNode) {
        if root.childNode(withName: "htISRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISRShadow(on root: SCNNode) {
        if root.childNode(withName: "htISRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSashGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
