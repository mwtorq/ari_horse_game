import SceneKit
import UIKit

/// Soft HT SoftGroomKitLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLDBlooms(on: root)
        addHLDStems(on: root)
        addHLDLeaves(on: root)
        addHLDBees(on: root)
        addHLDDew(on: root)
        addHLDGrass(on: root)
        addHLDButterfly(on: root)
        addHLDStone(on: root)
        addHLDSoil(on: root)
        addHLDCloth(on: root)
        addHLDBase(on: root)
        addHLDShadow(on: root)
        polishSoftGroomKitLightMossCrestMaterials(on: root)
    }

    private static func addHLDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLDStems(on root: SCNNode) {
        if root.childNode(withName: "htHLDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLDBees(on root: SCNNode) {
        if root.childNode(withName: "htHLDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLDDew(on root: SCNNode) {
        if root.childNode(withName: "htHLDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLDStone(on root: SCNNode) {
        if root.childNode(withName: "htHLDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLDBase(on root: SCNNode) {
        if root.childNode(withName: "htHLDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGroomKitLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
