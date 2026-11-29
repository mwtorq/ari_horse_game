import SceneKit
import UIKit

/// Soft HT SoftWaterFilterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterFilterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWRBlooms(on: root)
        addGWRStems(on: root)
        addGWRLeaves(on: root)
        addGWRBees(on: root)
        addGWRDew(on: root)
        addGWRGrass(on: root)
        addGWRButterfly(on: root)
        addGWRStone(on: root)
        addGWRSoil(on: root)
        addGWRCloth(on: root)
        addGWRBase(on: root)
        addGWRShadow(on: root)
        polishSoftWaterFilterBarnMossCrestMaterials(on: root)
    }

    private static func addGWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterFilterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWRStems(on root: SCNNode) {
        if root.childNode(withName: "htGWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterFilterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterFilterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWRBees(on root: SCNNode) {
        if root.childNode(withName: "htGWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterFilterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWRDew(on root: SCNNode) {
        if root.childNode(withName: "htGWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterFilterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterFilterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterFilterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWRStone(on root: SCNNode) {
        if root.childNode(withName: "htGWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterFilterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterFilterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterFilterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWRBase(on root: SCNNode) {
        if root.childNode(withName: "htGWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterFilterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterFilterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterFilterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
