import SceneKit
import UIKit

/// Soft HT SoftHayloftAlarmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftAlarmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTRBlooms(on: root)
        addGTRStems(on: root)
        addGTRLeaves(on: root)
        addGTRBees(on: root)
        addGTRDew(on: root)
        addGTRGrass(on: root)
        addGTRButterfly(on: root)
        addGTRStone(on: root)
        addGTRSoil(on: root)
        addGTRCloth(on: root)
        addGTRBase(on: root)
        addGTRShadow(on: root)
        polishSoftHayloftAlarmMossCrestMaterials(on: root)
    }

    private static func addGTRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftAlarmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTRStems(on root: SCNNode) {
        if root.childNode(withName: "htGTRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftAlarmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftAlarmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTRBees(on root: SCNNode) {
        if root.childNode(withName: "htGTRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftAlarmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTRDew(on root: SCNNode) {
        if root.childNode(withName: "htGTRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftAlarmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftAlarmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftAlarmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTRStone(on root: SCNNode) {
        if root.childNode(withName: "htGTRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftAlarmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftAlarmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftAlarmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTRBase(on root: SCNNode) {
        if root.childNode(withName: "htGTRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftAlarmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftAlarmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftAlarmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
