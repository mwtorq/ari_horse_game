import SceneKit
import UIKit

/// Soft HT SoftTubeSealBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeSealBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSBBlooms(on: root)
        addJSBStems(on: root)
        addJSBLeaves(on: root)
        addJSBBees(on: root)
        addJSBDew(on: root)
        addJSBGrass(on: root)
        addJSBButterfly(on: root)
        addJSBStone(on: root)
        addJSBSoil(on: root)
        addJSBCloth(on: root)
        addJSBBase(on: root)
        addJSBShadow(on: root)
        polishSoftTubeSealBarnMossCrestMaterials(on: root)
    }

    private static func addJSBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeSealBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSBStems(on root: SCNNode) {
        if root.childNode(withName: "htJSBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeSealBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeSealBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSBBees(on root: SCNNode) {
        if root.childNode(withName: "htJSBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeSealBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSBDew(on root: SCNNode) {
        if root.childNode(withName: "htJSBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeSealBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeSealBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeSealBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSBStone(on root: SCNNode) {
        if root.childNode(withName: "htJSBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeSealBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeSealBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeSealBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSBBase(on root: SCNNode) {
        if root.childNode(withName: "htJSBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeSealBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTubeSealBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeSealBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
