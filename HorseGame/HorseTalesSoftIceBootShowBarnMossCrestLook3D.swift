import SceneKit
import UIKit

/// Soft HT SoftIceBootShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceBootShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGADBlooms(on: root)
        addGADStems(on: root)
        addGADLeaves(on: root)
        addGADBees(on: root)
        addGADDew(on: root)
        addGADGrass(on: root)
        addGADButterfly(on: root)
        addGADStone(on: root)
        addGADSoil(on: root)
        addGADCloth(on: root)
        addGADBase(on: root)
        addGADShadow(on: root)
        polishSoftIceBootShowBarnMossCrestMaterials(on: root)
    }

    private static func addGADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceBootShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGADStems(on root: SCNNode) {
        if root.childNode(withName: "htGADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceBootShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceBootShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGADBees(on root: SCNNode) {
        if root.childNode(withName: "htGADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceBootShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGADDew(on root: SCNNode) {
        if root.childNode(withName: "htGADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceBootShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGADGrass(on root: SCNNode) {
        if root.childNode(withName: "htGADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceBootShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceBootShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGADStone(on root: SCNNode) {
        if root.childNode(withName: "htGADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceBootShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGADSoil(on root: SCNNode) {
        if root.childNode(withName: "htGADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIceBootShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGADCloth(on root: SCNNode) {
        if root.childNode(withName: "htGADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIceBootShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGADBase(on root: SCNNode) {
        if root.childNode(withName: "htGADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIceBootShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGADShadow(on root: SCNNode) {
        if root.childNode(withName: "htGADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGADShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIceBootShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceBootShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
