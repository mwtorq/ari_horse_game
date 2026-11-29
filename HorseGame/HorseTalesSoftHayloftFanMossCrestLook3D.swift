import SceneKit
import UIKit

/// Soft HT SoftHayloftFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTDBlooms(on: root)
        addGTDStems(on: root)
        addGTDLeaves(on: root)
        addGTDBees(on: root)
        addGTDDew(on: root)
        addGTDGrass(on: root)
        addGTDButterfly(on: root)
        addGTDStone(on: root)
        addGTDSoil(on: root)
        addGTDCloth(on: root)
        addGTDBase(on: root)
        addGTDShadow(on: root)
        polishSoftHayloftFanMossCrestMaterials(on: root)
    }

    private static func addGTDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTDStems(on root: SCNNode) {
        if root.childNode(withName: "htGTDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTDBees(on root: SCNNode) {
        if root.childNode(withName: "htGTDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTDDew(on root: SCNNode) {
        if root.childNode(withName: "htGTDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTDStone(on root: SCNNode) {
        if root.childNode(withName: "htGTDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTDBase(on root: SCNNode) {
        if root.childNode(withName: "htGTDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
