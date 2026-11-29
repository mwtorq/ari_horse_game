import SceneKit
import UIKit

/// Soft HT SoftAirFilterBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirFilterBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECDBlooms(on: root)
        addECDStems(on: root)
        addECDLeaves(on: root)
        addECDBees(on: root)
        addECDDew(on: root)
        addECDGrass(on: root)
        addECDButterfly(on: root)
        addECDStone(on: root)
        addECDSoil(on: root)
        addECDCloth(on: root)
        addECDBase(on: root)
        addECDShadow(on: root)
        polishSoftAirFilterBoxMossCrestMaterials(on: root)
    }

    private static func addECDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirFilterBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECDStems(on root: SCNNode) {
        if root.childNode(withName: "htECDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirFilterBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirFilterBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECDBees(on root: SCNNode) {
        if root.childNode(withName: "htECDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirFilterBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECDDew(on root: SCNNode) {
        if root.childNode(withName: "htECDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirFilterBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECDGrass(on root: SCNNode) {
        if root.childNode(withName: "htECDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirFilterBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirFilterBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECDStone(on root: SCNNode) {
        if root.childNode(withName: "htECDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirFilterBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECDSoil(on root: SCNNode) {
        if root.childNode(withName: "htECDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAirFilterBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECDCloth(on root: SCNNode) {
        if root.childNode(withName: "htECDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAirFilterBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECDBase(on root: SCNNode) {
        if root.childNode(withName: "htECDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAirFilterBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECDShadow(on root: SCNNode) {
        if root.childNode(withName: "htECDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAirFilterBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirFilterBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
