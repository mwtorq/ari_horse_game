import SceneKit
import UIKit

/// Soft HT SoftFirstAidPouchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirstAidPouchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTDBlooms(on: root)
        addDTDStems(on: root)
        addDTDLeaves(on: root)
        addDTDBees(on: root)
        addDTDDew(on: root)
        addDTDGrass(on: root)
        addDTDButterfly(on: root)
        addDTDStone(on: root)
        addDTDSoil(on: root)
        addDTDCloth(on: root)
        addDTDBase(on: root)
        addDTDShadow(on: root)
        polishSoftFirstAidPouchMossCrestMaterials(on: root)
    }

    private static func addDTDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirstAidPouchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTDStems(on root: SCNNode) {
        if root.childNode(withName: "htDTDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirstAidPouchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirstAidPouchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTDBees(on root: SCNNode) {
        if root.childNode(withName: "htDTDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirstAidPouchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTDDew(on root: SCNNode) {
        if root.childNode(withName: "htDTDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirstAidPouchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirstAidPouchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirstAidPouchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTDStone(on root: SCNNode) {
        if root.childNode(withName: "htDTDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirstAidPouchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirstAidPouchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirstAidPouchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTDBase(on root: SCNNode) {
        if root.childNode(withName: "htDTDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirstAidPouchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirstAidPouchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirstAidPouchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
